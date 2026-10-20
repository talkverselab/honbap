#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""사장님 직접 등록 워커(맥미니). pending 요청 → 사업자등록증 사진을 로컬 VLM 으로 판독 → 국세청 상태조회·진위확인 → 자동 승인/거절.

  ~/bin/od-run python3 -I tools/register_worker.py            # 한 번 돌기(launchd 로 5분마다)
  ~/bin/od-run python3 -I tools/register_worker.py --dry      # 판독·조회만 하고 DB 안 바꿈

키(~/OneDrive/APIs/_KEYS.env): HONBAP_ADMIN_KEY(관리 RPC) · HONBAP_SUPABASE_SERVICE_KEY(비공개 버킷 읽기, 사용자가 대시보드에서 넣음)
 · DATA_GO_KR_KEY(국세청 odcloud) · NAVER_MAP_CLIENT_SECRET(주소→좌표, Client ID 는 config/dart_defines.json)
VLM: PC vLLM(:8001, Qwen2.5-VL-7B-AWQ) 가 있으면 먼저, 없으면 맥 Ollama qwen2.5vl:7b. 숫자(사업자번호·개업일)는 두 번 읽어 일치할 때만 믿는다.
규칙: PIPELINE_RULES §7(문서 처리 순서) — 원본 해상도, 품질 저하 금지, 코드 검산(사업자번호 체크섬).
"""
import base64, datetime, json, os, re, sys, urllib.parse, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sdsc_sync import SUPABASE, ANON, keys, rpc  # noqa: E402

DRY = '--dry' in sys.argv
K = keys()
PC_VLLM = 'http://100.127.143.37:8001/v1/chat/completions'
MAC_OLLAMA = 'http://127.0.0.1:11434/api/chat'

PROMPT = """이 이미지는 대한민국 사업자등록증입니다. 다음 항목을 JSON 으로만 답하세요(값을 모르면 null).
{"biz_no":"사업자등록번호 10자리 숫자만","name":"상호","owner":"대표자 성명","open_date":"개업연월일 YYYYMMDD","address":"사업장 소재지","biz_type":"업태","biz_item":"종목"}"""


def storage_get(path):
    svc = K.get('HONBAP_SUPABASE_SERVICE_KEY')
    if not svc:
        raise SystemExit('HONBAP_SUPABASE_SERVICE_KEY 없음 — 비공개 버킷을 읽을 수 없음')
    req = urllib.request.Request(f'{SUPABASE}/storage/v1/object/honbap-biz/{path}',
                                 headers={'apikey': svc, 'Authorization': 'Bearer ' + svc})
    return urllib.request.urlopen(req, timeout=60).read()


def storage_copy_public(src_path, dst_path):
    """승인된 메뉴판 사진을 공개 버킷 honbap-menus 로 복사해 URL 을 돌려준다."""
    svc = K['HONBAP_SUPABASE_SERVICE_KEY']
    data = storage_get(src_path)
    req = urllib.request.Request(f'{SUPABASE}/storage/v1/object/honbap-menus/{dst_path}', data=data, method='POST',
                                 headers={'apikey': svc, 'Authorization': 'Bearer ' + svc, 'Content-Type': 'image/jpeg', 'x-upsert': 'true'})
    urllib.request.urlopen(req, timeout=120).read()
    return f'{SUPABASE}/storage/v1/object/public/honbap-menus/{dst_path}'


def vlm(image_bytes, prompt):
    b64 = base64.b64encode(image_bytes).decode()
    try:  # PC vLLM(OpenAI 호환)
        body = json.dumps({'model': 'Qwen2.5-VL-7B-Instruct-AWQ', 'temperature': 0, 'max_tokens': 400, 'messages': [
            {'role': 'user', 'content': [{'type': 'text', 'text': prompt},
                                         {'type': 'image_url', 'image_url': {'url': 'data:image/jpeg;base64,' + b64}}]}]}).encode()
        r = json.load(urllib.request.urlopen(urllib.request.Request(PC_VLLM, data=body, headers={'Content-Type': 'application/json'}), timeout=120))
        return r['choices'][0]['message']['content'], 'pc-vllm'
    except Exception:
        pass
    body = json.dumps({'model': 'qwen2.5vl:7b', 'stream': False, 'options': {'temperature': 0},
                       'messages': [{'role': 'user', 'content': prompt, 'images': [b64]}]}).encode()
    r = json.load(urllib.request.urlopen(urllib.request.Request(MAC_OLLAMA, data=body, headers={'Content-Type': 'application/json'}), timeout=600))
    return r['message']['content'], 'mac-ollama'


def parse_json(text):
    m = re.search(r'\{.*\}', text, re.S)
    try:
        return json.loads(m.group(0)) if m else {}
    except Exception:
        return {}


def biz_no_valid(b):
    """사업자등록번호 체크섬(코드 검산)."""
    if not b or not re.fullmatch(r'\d{10}', b):
        return False
    w = [1, 3, 7, 1, 3, 7, 1, 3, 5]
    s = sum(int(b[i]) * w[i] for i in range(9)) + (int(b[8]) * 5) // 10
    return (10 - s % 10) % 10 == int(b[9])


def nts_status(b_no):
    url = f"https://api.odcloud.kr/api/nts-businessman/v1/status?serviceKey={urllib.parse.quote(K['DATA_GO_KR_KEY'], safe='')}"
    req = urllib.request.Request(url, data=json.dumps({'b_no': [b_no]}).encode(), headers={'Content-Type': 'application/json'})
    return json.load(urllib.request.urlopen(req, timeout=30)).get('data', [{}])[0]


def nts_validate(b_no, start_dt, p_nm, b_nm=None):
    url = f"https://api.odcloud.kr/api/nts-businessman/v1/validate?serviceKey={urllib.parse.quote(K['DATA_GO_KR_KEY'], safe='')}"
    biz = {'b_no': b_no, 'start_dt': start_dt, 'p_nm': p_nm}
    if b_nm:
        biz['b_nm'] = b_nm
    req = urllib.request.Request(url, data=json.dumps({'businesses': [biz]}).encode(), headers={'Content-Type': 'application/json'})
    return json.load(urllib.request.urlopen(req, timeout=30)).get('data', [{}])[0]


def geocode(address):
    cid = json.load(open(os.path.join(ROOT, 'config', 'dart_defines.json')))['NAVER_MAP_CLIENT_ID']
    req = urllib.request.Request('https://maps.apigw.ntruss.com/map-geocode/v2/geocode?query=' + urllib.parse.quote(address),
                                 headers={'x-ncp-apigw-api-key-id': cid, 'x-ncp-apigw-api-key': K['NAVER_MAP_CLIENT_SECRET']})
    d = json.load(urllib.request.urlopen(req, timeout=20))
    a = (d.get('addresses') or [None])[0]
    return (float(a['y']), float(a['x']), a.get('roadAddress') or a.get('jibunAddress')) if a else (None, None, None)


def finish(reg, status, **extra):
    row = {'id': reg['id'], 'status': status, **extra}
    print(' ->', status, extra.get('reject_reason', ''), flush=True)
    if not DRY:
        rpc('set_registration', row)


def process(reg):
    print(f"[{reg['id']}] {reg['name']} {reg['biz_doc_path']}", flush=True)
    img = storage_get(reg['biz_doc_path'])
    text1, engine = vlm(img, PROMPT); ex1 = parse_json(text1)
    text2, _ = vlm(img, PROMPT + '\n숫자는 한 글자씩 다시 확인하세요.'); ex2 = parse_json(text2)
    ex = dict(ex1); ex['engine'] = engine
    b1 = re.sub(r'\D', '', str(ex1.get('biz_no') or '')); b2 = re.sub(r'\D', '', str(ex2.get('biz_no') or ''))
    d1 = re.sub(r'\D', '', str(ex1.get('open_date') or '')); d2 = re.sub(r'\D', '', str(ex2.get('open_date') or ''))
    if not (b1 and b1 == b2 and biz_no_valid(b1)):
        return finish(reg, 'rejected', extracted=ex, reject_reason='사업자등록번호를 읽지 못했어요. 선명한 사진으로 다시 올려 주세요')
    if not (d1 and d1 == d2 and len(d1) == 8):
        return finish(reg, 'rejected', extracted=ex, reject_reason='개업연월일을 읽지 못했어요. 선명한 사진으로 다시 올려 주세요')
    owner = (ex1.get('owner') or '').strip()
    st = nts_status(b1)
    nts = {'status': st}
    if st.get('b_stt_cd') != '01':
        return finish(reg, 'rejected', extracted=ex, nts_result=nts, reject_reason=f"국세청 기준 계속사업자가 아니에요({st.get('b_stt') or '미등록'})")
    val = nts_validate(b1, d1, owner, (ex1.get('name') or '').strip() or None)
    nts['validate'] = val
    if val.get('valid') != '01':
        return finish(reg, 'rejected', extracted=ex, nts_result=nts, reject_reason='사업자번호·개업일·대표자가 국세청 등록과 일치하지 않아요')
    lat = lng = road = None
    if ex1.get('address'):
        try:
            lat, lng, road = geocode(ex1['address'])
        except Exception as e:
            print('  geocode 실패', e)
    menu_urls = []
    for i, p in enumerate(reg.get('menu_photo_paths') or []):
        try:
            menu_urls.append(storage_copy_public(p, f"{b1}/menu_{i}.jpg"))
        except Exception as e:
            print('  메뉴 사진 복사 실패', e)
    finish(reg, 'approved', extracted=ex, nts_result=nts, biz_no=b1, name=reg['name'],
           category=(ex1.get('biz_item') or None), address=road or ex1.get('address'), lat=lat, lng=lng, menu_photos=menu_urls)


if __name__ == '__main__':
    pend = rpc('pending_registrations', [])
    print(datetime.datetime.now().strftime('%F %T'), 'pending', len(pend), flush=True)
    for reg in pend:
        try:
            process(reg)
        except SystemExit:
            raise
        except Exception as e:
            print('  오류', e, flush=True)
            if not DRY:
                rpc('set_registration', {'id': reg['id'], 'status': 'error', 'reject_reason': str(e)[:200]})
