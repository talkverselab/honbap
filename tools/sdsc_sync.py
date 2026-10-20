#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""소상공인 상가정보(data.go.kr B553077 sdsc2) → honbap_stores 자동 등록·폐업 감지.

  python3 tools/sdsc_sync.py pull            # 업종별 전체 수거 → data/sdsc/<날짜>/<코드>.json
  python3 tools/sdsc_sync.py plan            # 수거본에서 등록 대상 고르기(미리 보기, DB 안 건드림)
  python3 tools/sdsc_sync.py push            # 등록 대상 upsert + 이번에 안 보인 자동 등록 가게 closed
  python3 tools/sdsc_sync.py stats|reports   # DB 현황 / 이용자 신고 집계

규칙(사용자 2026-10-21): ① 맥도날드·버거킹처럼 1인 식사가 당연한 전국 프랜차이즈 → tier franchise, kind honbap
② 상호에 '이자카야' 가 붙은 곳 → 일단 전부 혼술(kind honsul). 인증 없이 바로 표시.
키: ~/OneDrive/APIs/_KEYS.env 의 FTC_DATA_GO_KR_KEY(활용신청한 계정) · HONBAP_ADMIN_KEY(관리 RPC).
맥에서 OneDrive 파일을 읽을 때는 `~/bin/od-run python3 tools/sdsc_sync.py …` 로.
"""
import datetime, gzip, json, os, re, sys, time, urllib.parse, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, 'data', 'sdsc')
SUPABASE = 'https://jqtwqzxozfryjlzulxzl.supabase.co'
ANON = 'sb_publishable_Cdsd5x-NehefC6aITsBFcw_y-VCXO3Q'  # 공개 키(앱에도 들어감)

# 수거할 업종(소분류 코드). 버거·주점·일식·분식·샌드위치
CODES = {
    'I21004': ('버거', 'burger_pizza'),
    'I21104': ('요리 주점', 'bar'),
    'I21103': ('생맥주 전문', 'bar'),
    'I20399': ('기타 일식', 'japanese'),
    'I20301': ('일식 회/초밥', 'japanese'),
    'I20303': ('일식 면 요리', 'japanese'),
    'I20302': ('일식 카레/돈가스/덮밥', 'japanese'),
    'I21007': ('김밥/만두/분식', 'snack'),
    'I21005': ('토스트/샌드위치/샐러드', 'western'),
}

# ① 브랜드: 상호 어디든 포함(가맹점은 "비케이알버거킹…", 직영은 "한국맥도날드…" 식으로 법인명이 앞에 붙는다).
#    값 = (표시 브랜드, 음식 분류). 상가정보에는 직영 체인(맥도날드·KFC·서브웨이)이 거의 없어 별도 출처로 보완 필요.
BRANDS = [
    (re.compile(r'맥도날드|맥도널드'), '맥도날드', ['burger_pizza']),
    (re.compile(r'버거킹'), '버거킹', ['burger_pizza']),
    (re.compile(r'롯데리아'), '롯데리아', ['burger_pizza']),
    (re.compile(r'맘스터치'), '맘스터치', ['burger_pizza', 'chicken']),
    (re.compile(r'\bKFC\b|케이에프씨', re.I), 'KFC', ['burger_pizza', 'chicken']),
    (re.compile(r'파파이스'), '파파이스', ['burger_pizza', 'chicken']),
    (re.compile(r'노브랜드\s*버거'), '노브랜드버거', ['burger_pizza']),
    (re.compile(r'프랭크\s*버거'), '프랭크버거', ['burger_pizza']),
    (re.compile(r'쉐이크쉑|쉑쉑'), '쉐이크쉑', ['burger_pizza']),
    (re.compile(r'파이브가이즈'), '파이브가이즈', ['burger_pizza']),
    (re.compile(r'서브웨이|써브웨이'), '서브웨이', ['western']),
]
# 브랜드 이름이 들어가도 매장이 아닌 것(건물·사무실·다른 가게)
NOT_STORE = re.compile(r'빌딩|타워|본사|사무실|물류|공장|치킨$')
IZAKAYA = re.compile(r'이자카야|이자까야|이지카야|居酒屋')


def keys():
    k = {}
    for line in open(os.path.expanduser('~/OneDrive/APIs/_KEYS.env'), encoding='utf-8'):
        if '=' in line and not line.startswith('#'):
            a, b = line.strip().split('=', 1); k[a.strip()] = b.strip()
    return k


def today():
    return datetime.date.today().isoformat()


def load_json(path):
    """수거본 JSON(.json 또는 .json.gz — 디스크 절약으로 gzip 보관)."""
    if os.path.exists(path):
        return json.load(open(path, encoding='utf-8'))
    if os.path.exists(path + '.gz'):
        with gzip.open(path + '.gz', 'rt', encoding='utf-8') as f:
            return json.load(f)
    return None


def latest_dir():
    ds = sorted(d for d in os.listdir(DATA) if re.fullmatch(r'\d{4}-\d{2}-\d{2}', d)) if os.path.isdir(DATA) else []
    if not ds:
        raise SystemExit('수거본 없음 — 먼저 pull')
    return os.path.join(DATA, ds[-1])


def pull():
    key = keys()['FTC_DATA_GO_KR_KEY']
    base = 'https://apis.data.go.kr/B553077/api/open/sdsc2/storeListInUpjong'
    out = os.path.join(DATA, today()); os.makedirs(out, exist_ok=True)
    for code in CODES:
        rows, page = [], 1
        while True:
            q = urllib.parse.urlencode(dict(serviceKey=key, type='json', divId='indsSclsCd', key=code, numOfRows=1000, pageNo=page))
            for _ in range(3):
                try:
                    d = json.load(urllib.request.urlopen(base + '?' + q, timeout=60)); break
                except Exception as e:
                    print(code, page, 'retry', e, flush=True); time.sleep(3)
            else:
                raise SystemExit('수거 실패 ' + code)
            b = d.get('body', {}); items = b.get('items') or []
            rows += items; total = int(b.get('totalCount') or 0)
            if len(rows) >= total or not items:
                break
            page += 1; time.sleep(0.3)
        json.dump(rows, open(os.path.join(out, code + '.json'), 'w', encoding='utf-8'), ensure_ascii=False)
        print(code, CODES[code][0], len(rows), flush=True)
    print('저장', out)


def plan(verbose=True):
    """수거본 → 등록 행. 같은 bizesId 는 한 번만."""
    d = latest_dir(); picked = {}; brand_n = {}
    for code, (cname, cuisine) in CODES.items():
        rows_ = load_json(os.path.join(d, code + '.json'))
        if rows_ is None:
            continue
        for it in rows_:
            name = (it.get('bizesNm') or '').strip()
            if not name or not it.get('lat') or not it.get('lon'):
                continue
            row = None
            if not NOT_STORE.search(name):
                for rx, brand, cuisines in BRANDS:
                    if rx.search(name):
                        row = dict(kind='honbap', brand=brand, cuisines=cuisines); break
            if row is None and IZAKAYA.search(name):
                row = dict(kind='honsul', brand=None, cuisines=sorted({cuisine, 'bar', 'japanese'}))
            if row is None:
                continue
            sid = str(it.get('bizesId'))
            if sid in picked:
                continue
            branch = (it.get('brchNm') or '').strip()
            picked[sid] = dict(
                sdsc_id=sid, name=name + (' ' + branch if branch and branch not in name else ''),
                category=it.get('indsSclsNm') or cname,
                address=it.get('rdnmAdr') or it.get('lnoAdr') or '',
                lat=float(it['lat']), lng=float(it['lon']), tier='franchise', **row)
            k = row['brand'] or '이자카야'; brand_n[k] = brand_n.get(k, 0) + 1
    if verbose:
        for k, n in sorted(brand_n.items(), key=lambda x: -x[1]):
            print(f'{k:12s} {n:6d}')
        print('합계', len(picked))
    return list(picked.values())


def rpc(action, rows):
    body = json.dumps(dict(p_key=keys()['HONBAP_ADMIN_KEY'], p_action=action, p_rows=rows)).encode()
    req = urllib.request.Request(SUPABASE + '/rest/v1/rpc/honbap_admin', data=body, method='POST',
                                 headers={'apikey': ANON, 'Authorization': 'Bearer ' + ANON, 'Content-Type': 'application/json'})
    try:
        return json.load(urllib.request.urlopen(req, timeout=120))
    except urllib.error.HTTPError as e:
        raise SystemExit('RPC %s %s %s' % (action, e.code, e.read()[:300]))


def push():
    rows = plan(verbose=False); n = 0
    for i in range(0, len(rows), 500):
        r = rpc('upsert_sdsc', rows[i:i + 500]); n += r.get('upserted', 0)
        print('upsert', i + len(rows[i:i + 500]), '/', len(rows), flush=True)
    closed = rpc('close_missing', {'before': today()})
    print('등록/갱신', n, '| 이번에 안 보여 closed:', closed)


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'plan'
    if cmd == 'pull': pull()
    elif cmd == 'plan': plan()
    elif cmd == 'push': push()
    elif cmd in ('stats', 'reports'): print(json.dumps(rpc(cmd, []), ensure_ascii=False, indent=1))
    else: raise SystemExit(__doc__)
