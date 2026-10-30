#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""사장님 직접 등록 워커(M4). pending 요청 → 사업자등록증 사진을 **애플 비전(Vision OCR)** 으로 판독 → 국세청 상태조회·진위확인 → 자동 승인/거절.

  ~/bin/od-run python3 -I tools/register_worker.py            # 한 번 돌기(launchd 로 5분마다)
  ~/bin/od-run python3 -I tools/register_worker.py --dry      # 판독·조회만 하고 DB 안 바꿈
  ~/bin/od-run python3 -I tools/register_worker.py --test <이미지>   # 사진 한 장만 판독해 보기

키(~/OneDrive/APIs/_KEYS.env): HONBAP_ADMIN_KEY(Worker 관리 경로 — 비공개 사진 읽기·등록 승인)
 · DATA_GO_KR_KEY(국세청 odcloud) · NAVER_MAP_CLIENT_SECRET(주소→좌표, Client ID 는 config/dart_defines.json)
판독(사용자 지시 2026-10-30 "애플 비전으로"): `bin/vision-ocr`(tools/vision_ocr.swift, VNRecognizeTextRequest 정확 모드, 한국어+영어) 가 1차.
  VLM(PC vLLM → 맥 Ollama)은 **있을 때만** 2차 교차 확인 — 두 판독의 사업자번호가 다르면 거절(선명한 사진 요청).
규칙: PIPELINE_RULES §7(문서 처리 순서) — 원본 해상도, 품질 저하 금지, 코드 검산(사업자번호 체크섬) + 국세청 진위확인.
"""
import base64, datetime, json, os, re, subprocess, sys, tempfile, urllib.parse, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sdsc_sync import keys, rpc  # noqa: E402
import d1  # noqa: E402

DRY = '--dry' in sys.argv
K = keys()
VISION_BIN = os.path.join(ROOT, 'bin', 'vision-ocr')
PC_VLLM = 'http://100.127.143.37:8001/v1/chat/completions'
MAC_OLLAMA = 'http://127.0.0.1:11434/api/chat'

PROMPT = """이 이미지는 대한민국 사업자등록증입니다. 다음 항목을 JSON 으로만 답하세요(값을 모르면 null).
{"biz_no":"사업자등록번호 10자리 숫자만","name":"상호","owner":"대표자 성명","open_date":"개업연월일 YYYYMMDD","address":"사업장 소재지","biz_type":"업태","biz_item":"종목"}"""


def storage_get(path):
    """비공개 R2 honbap-biz 의 사진(Worker /admin/biz 경유, 2026-10-26 Supabase Storage 대체)."""
    return d1.admin('biz', method='GET', params='?key=' + urllib.parse.quote(path))


def storage_copy_public(src_path, dst_path):
    """승인된 메뉴판 사진을 공개 R2 honbap-files 로 복사해 URL 을 돌려준다."""
    return d1.admin('publish_menu', {'src': src_path, 'dst': dst_path})['url']


# ---------- 애플 비전 ----------
def apple_vision(image_bytes):
    """bin/vision-ocr → 줄 목록(위→아래). 같은 높이의 조각은 한 줄로 합친다."""
    if not os.path.exists(VISION_BIN):
        raise RuntimeError('bin/vision-ocr 없음 — swiftc -O -framework Vision -framework AppKit tools/vision_ocr.swift -o bin/vision-ocr')
    with tempfile.NamedTemporaryFile(suffix='.jpg', delete=False) as f:
        f.write(image_bytes); path = f.name
    try:
        r = subprocess.run([VISION_BIN, path], capture_output=True, text=True, timeout=180)
    finally:
        os.unlink(path)
    if r.returncode != 0:
        raise RuntimeError('vision-ocr 실패: ' + r.stderr[-300:])
    lines = json.loads(r.stdout)['lines']
    rows, cur = [], []
    for l in lines:
        if cur and abs(l['y'] - cur[-1]['y']) > 0.012:
            rows.append(cur); cur = []
        cur.append(l)
    if cur:
        rows.append(cur)
    return [' '.join(x['text'] for x in sorted(row, key=lambda x: x['x'])) for row in rows]


LABELS = {
    'name': r'상\s*호', 'owner': r'(대\s*표\s*자|성\s*명)', 'open_date': r'개\s*업\s*연?\s*월\s*일',
    'address': r'(사\s*업\s*장\s*)?소\s*재\s*지', 'biz_type': r'업\s*태', 'biz_item': r'종\s*목',
}
LABEL_ANY = re.compile(r'(상\s*호|대\s*표\s*자|성\s*명|개\s*업|소\s*재\s*지|업\s*태|종\s*목|등\s*록\s*번\s*호|법\s*인\s*등\s*록|생\s*년\s*월\s*일|사\s*업\s*자\s*등\s*록)')


def parse_cert(rows):
    """비전 줄 목록 → 사업자등록증 항목. 라벨 뒤 값이 비어 있으면 다음 줄(라벨 없는 줄)을 값으로 본다."""
    text = '\n'.join(rows)
    ex = {}
    m = re.search(r'(\d{3})\s*-\s*(\d{2})\s*-\s*(\d{5})', text) or re.search(r'등\s*록\s*번\s*호\s*[:：]?\s*(\d{10})', text)
    if m:
        ex['biz_no'] = ''.join(m.groups()) if m.lastindex == 3 else m.group(1)

    def value_after(i, pat):
        row = rows[i]
        mm = re.search(pat + r'\s*[:：]?\s*(.*)$', row)
        v = (mm.group(mm.lastindex) if mm else '').strip(' :：')   # 라벨 안의 괄호 그룹을 건너뛰고 값만
        if not v or LABEL_ANY.fullmatch(v.replace(' ', '')):
            # 값이 다음 줄에
            for j in range(i + 1, min(i + 3, len(rows))):
                if not LABEL_ANY.search(rows[j]):
                    return rows[j].strip()
            return ''
        return v

    for key, pat in LABELS.items():
        for i, row in enumerate(rows):
            if re.search(pat, row) and key not in ex:
                v = value_after(i, pat)
                if key == 'address':
                    # 주소가 두 줄이면 다음 라벨 없는 줄까지
                    for j in range(i + 1, min(i + 3, len(rows))):
                        if v and rows[j].strip() and not LABEL_ANY.search(rows[j]) and rows[j].strip() not in v and not re.search(r'\d{4}\s*년', rows[j]):
                            v += ' ' + rows[j].strip()
                            break
                if v:
                    ex[key] = v
                break
    if ex.get('open_date'):
        d = re.search(r'(\d{4})\s*[년.\-/]\s*(\d{1,2})\s*[월.\-/]\s*(\d{1,2})', ex['open_date'])
        ex['open_date'] = f'{d.group(1)}{int(d.group(2)):02d}{int(d.group(3)):02d}' if d else re.sub(r'\D', '', ex['open_date'])
    if ex.get('owner'):
        ex['owner'] = re.sub(r'\(.*?\)|\s', '', ex['owner'])[:20]   # "홍길동 (생년월일 …)" → 홍길동
    if ex.get('name'):
        ex['name'] = re.sub(r'\s{2,}', ' ', ex['name'])[:60]
    return ex


# ---------- VLM(선택, 교차 확인) ----------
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
    try:
        body = json.dumps({'model': 'qwen2.5vl:7b', 'stream': False, 'options': {'temperature': 0},
                           'messages': [{'role': 'user', 'content': prompt, 'images': [b64]}]}).encode()
        r = json.load(urllib.request.urlopen(urllib.request.Request(MAC_OLLAMA, data=body, headers={'Content-Type': 'application/json'}), timeout=600))
        return r['message']['content'], 'mac-ollama'
    except Exception:
        return None, None


def parse_json(text):
    m = re.search(r'\{.*\}', text or '', re.S)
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


def read_cert(img):
    """애플 비전 1차 + (있으면) VLM 2차. 돌려주는 ex 에 engine·vision_rows·vlm 이 들어간다."""
    rows = apple_vision(img)
    ex = parse_cert(rows)
    ex['engine'] = 'apple-vision'
    ex['vision_rows'] = rows[:40]
    text, eng = vlm(img, PROMPT)
    if eng:
        v = parse_json(text)
        v['engine'] = eng
        ex['vlm'] = v
        vb = re.sub(r'\D', '', str(v.get('biz_no') or ''))
        if vb and biz_no_valid(vb):
            if not biz_no_valid(ex.get('biz_no', '')):
                ex['biz_no'] = vb          # 비전이 못 읽었으면 VLM 값
            elif vb != ex['biz_no']:
                ex['conflict'] = 'biz_no'  # 둘 다 검산은 맞는데 서로 다름 → 거절
        for k in ('name', 'owner', 'open_date', 'address', 'biz_item', 'biz_type'):
            if not ex.get(k) and v.get(k):
                ex[k] = str(v[k])
    return ex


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
    ex = read_cert(img)
    b = ex.get('biz_no', '')
    if ex.get('conflict'):
        return finish(reg, 'rejected', extracted=ex, reject_reason='사업자등록번호가 두 판독에서 다르게 읽혔어요. 선명한 사진으로 다시 올려 주세요')
    if not biz_no_valid(b):
        return finish(reg, 'rejected', extracted=ex, reject_reason='사업자등록번호를 읽지 못했어요. 선명한 사진으로 다시 올려 주세요')
    d = re.sub(r'\D', '', str(ex.get('open_date') or ''))
    if len(d) != 8:
        return finish(reg, 'rejected', extracted=ex, reject_reason='개업연월일을 읽지 못했어요. 선명한 사진으로 다시 올려 주세요')
    owner = (ex.get('owner') or '').strip()
    st = nts_status(b)
    nts = {'status': st}
    if st.get('b_stt_cd') != '01':
        return finish(reg, 'rejected', extracted=ex, nts_result=nts, reject_reason=f"국세청 기준 계속사업자가 아니에요({st.get('b_stt') or '미등록'})")
    val = nts_validate(b, d, owner, (ex.get('name') or '').strip() or None)
    nts['validate'] = val
    if val.get('valid') != '01':
        return finish(reg, 'rejected', extracted=ex, nts_result=nts, reject_reason='사업자번호·개업일·대표자가 국세청 등록과 일치하지 않아요')
    lat = lng = road = None
    if ex.get('address'):
        try:
            lat, lng, road = geocode(ex['address'])
        except Exception as e:
            print('  geocode 실패', e)
    menu_urls = []
    for i, p in enumerate(reg.get('menu_photo_paths') or []):
        try:
            menu_urls.append(storage_copy_public(p, f"{b}/menu_{i}.jpg"))
        except Exception as e:
            print('  메뉴 사진 복사 실패', e)
    finish(reg, 'approved', extracted=ex, nts_result=nts, biz_no=b, name=reg['name'],
           category=(ex.get('biz_item') or None), address=road or ex.get('address'), lat=lat, lng=lng, menu_photos=menu_urls)


if __name__ == '__main__':
    if '--test' in sys.argv:
        img = open(sys.argv[sys.argv.index('--test') + 1], 'rb').read()
        ex = read_cert(img)
        print(json.dumps({k: v for k, v in ex.items() if k != 'vision_rows'}, ensure_ascii=False, indent=1))
        print('checksum', biz_no_valid(ex.get('biz_no', '')))
        sys.exit(0)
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
