#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""혼밥 D1(`honbap-db`) 접근 — Supabase 관리 RPC(`honbap_admin`) 대체.
- 대량 쓰기(가게·키워드·메뉴·폐업·후보): SQL 파일을 만들어 `npx wrangler d1 execute honbap-db --remote --file` (요청당 쿼리·바인딩 한도가 없음).
- 조회: `wrangler d1 execute --command --json`.
- 등록 승인·비공개 사진 등 작은 관리 작업: Worker `honbap-api` 의 /admin/* (헤더 X-Admin-Key = _KEYS.env HONBAP_ADMIN_KEY).
"""
import json, os, subprocess, sys, tempfile, urllib.request, uuid
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

DB = 'honbap-db'
ACCOUNT = '8112cfd34ae39ba9d47725ed5409d638'   # talkverse.lab
API = os.environ.get('HONBAP_API', 'https://honbap-api.talkverse-lab.workers.dev')
CUISINES = ['korean', 'chinese', 'japanese', 'western', 'snack', 'meat', 'chicken', 'burger_pizza', 'asian', 'cafe', 'bar']
DRINKS = ['soju', 'beer', 'makgeolli', 'wine', 'whisky', 'sake', 'cocktail']


def mask(lst, names):
    m = 0
    for n in names or []:
        if n in lst:
            m |= 1 << lst.index(n)
    return m


def lit(v):
    """SQL 리터럴(문자열은 작은따옴표 이중화). 바인딩 없이 파일로 보내므로 여기서만 값을 넣는다."""
    if v is None:
        return 'NULL'
    if isinstance(v, bool):
        return '1' if v else '0'
    if isinstance(v, (int, float)):
        return repr(float(v)) if isinstance(v, float) else str(v)
    return "'" + str(v).replace("'", "''") + "'"


def _wrangler(args, timeout=1800):
    env = dict(os.environ, CLOUDFLARE_ACCOUNT_ID=ACCOUNT)
    env['PATH'] = '/opt/homebrew/bin:/usr/local/bin:' + env.get('PATH', '')   # launchd·ssh 비대화 셸엔 npx 경로가 없음
    r = subprocess.run(['npx', '--yes', 'wrangler', 'd1', 'execute', DB, '--remote', '-y'] + args,
                       capture_output=True, text=True, timeout=timeout, env=env)
    if r.returncode != 0:
        raise SystemExit('wrangler 실패: ' + (r.stderr or r.stdout)[-800:])
    return r.stdout


def execute(statements):
    """SQL 문 목록을 한 파일로 실행(1만 문장씩 나눠서)."""
    statements = [s.rstrip().rstrip(';') + ';' for s in statements if s.strip()]
    for i in range(0, len(statements), 10000):
        with tempfile.NamedTemporaryFile('w', suffix='.sql', delete=False, encoding='utf-8') as f:
            f.write('\n'.join(statements[i:i + 10000]))
            path = f.name
        try:
            _wrangler(['--file', path])
        finally:
            os.unlink(path)
        print(f'  d1 실행 {min(i + 10000, len(statements))}/{len(statements)}', flush=True)


def query(sql):
    out = _wrangler(['--command', sql, '--json'])
    data = json.loads(out[out.index('['):])
    return data[0]['results'] if data else []


def admin(action, payload=None, keys=None, method='POST', params=''):
    from sdsc_sync import keys as _keys
    k = (keys or _keys())['HONBAP_ADMIN_KEY']
    req = urllib.request.Request(f'{API}/admin/{action}{params}', method=method,
                                 data=None if method == 'GET' else json.dumps(payload or {}).encode(),
                                 headers={'x-admin-key': k, 'content-type': 'application/json', 'user-agent': 'honbap-tools/1.0'})
    r = urllib.request.urlopen(req, timeout=120)
    return r.read() if action == 'biz' else json.load(r)


# 개고기 가게는 앱에 내보내지 않는다(사용자 2026-12-21 "그냥 없애버려 … 가게도 안나오게 해"). status = 'banned'.
import re as _re
DOG = _re.compile(r'보신탕|영양탕|사철탕|개고기|개장국|멍멍|보양탕|개수육|개소주')
GOAT_OK = _re.compile(r'염소|오리|장어|닭|자라')
def is_dog(name):
    n = name or ''
    if _re.search(r'개장국', n) and _re.search(r'육개장국', n): n = n.replace('육개장국', '')
    return bool(DOG.search(n)) and not GOAT_OK.search(n)


# ---------- Supabase 관리 액션과 같은 이름의 대량 작업 ----------
def upsert_stores(rows, insert_only=False):
    """rows: sdsc_id, name, category, address, lat, lng, tier, kind, cuisines, drinks?, brand?, source_url?"""
    today = query("SELECT date('now', '+9 hours') AS d")[0]['d']
    cols = 'id, sdsc_id, name, category, address, lat, lng, tier, kind, cuisines, cuisine_mask, drinks, drink_mask, brand, source_url, status, sdsc_seen_at'
    tail = (' ON CONFLICT (sdsc_id) DO NOTHING' if insert_only else
            " ON CONFLICT (sdsc_id) DO UPDATE SET name = excluded.name, category = excluded.category, address = excluded.address,"
            " lat = excluded.lat, lng = excluded.lng, brand = excluded.brand, kind = excluded.kind, cuisines = excluded.cuisines,"
            " cuisine_mask = excluded.cuisine_mask, drinks = excluded.drinks, drink_mask = excluded.drink_mask,"
            " source_url = coalesce(excluded.source_url, stores.source_url), sdsc_seen_at = excluded.sdsc_seen_at,"
            " status = CASE WHEN excluded.status = 'banned' THEN 'banned' WHEN stores.status = 'closed' THEN 'published' ELSE stores.status END,"
            " closed_at = CASE WHEN stores.status = 'closed' THEN NULL ELSE stores.closed_at END, updated_at = datetime('now')")
    stmts = []
    for r in rows:
        cu, dr = r.get('cuisines') or [], r.get('drinks') or []
        vals = [str(uuid.uuid4()), r['sdsc_id'], r['name'], r.get('category'), r.get('address'), r.get('lat'), r.get('lng'),
                r.get('tier', 'franchise'), r.get('kind', 'honbap'), json.dumps(cu, ensure_ascii=False), mask(CUISINES, cu),
                json.dumps(dr, ensure_ascii=False), mask(DRINKS, dr), r.get('brand'), r.get('source_url'), 'banned' if is_dog(r['name']) else 'published', today]
        stmts.append(f'INSERT INTO stores ({cols}) VALUES ({", ".join(lit(v) for v in vals)}){tail}')
    execute(stmts)
    return {'upserted': len(stmts)}


def close_missing(prefix=None):
    cond = "sdsc_id NOT LIKE '%:%'" if prefix is None else f"sdsc_id LIKE {lit(prefix + '%')}"
    before = query(f"SELECT count(*) AS c FROM stores WHERE tier = 'franchise' AND status = 'published' AND {cond}")[0]['c']
    execute([f"UPDATE stores SET status = 'closed', closed_at = date('now', '+9 hours'), updated_at = datetime('now') "
             f"WHERE tier = 'franchise' AND status = 'published' AND {cond} AND sdsc_seen_at < "
             f"(SELECT max(sdsc_seen_at) FROM stores WHERE tier = 'franchise' AND {cond})"])
    after = query(f"SELECT count(*) AS c FROM stores WHERE tier = 'franchise' AND status = 'published' AND {cond}")[0]['c']
    return {'closed': before - after}


def upsert_menus(groups):
    """groups: [{brand|store_id, menus:[{name, price, solo, side, source, photo_url}]}] — 그 브랜드/가게 메뉴를 통째로 교체 후 solo_price 재계산."""
    import statistics
    stmts = []
    for g in groups:
        if g.get('store_id'):
            stmts.append(f"DELETE FROM menus WHERE store_id = {lit(g['store_id'])}")
        else:
            stmts.append(f"DELETE FROM menus WHERE store_id IS NULL AND brand = {lit(g['brand'])}")
        for m in g['menus']:
            stmts.append('INSERT INTO menus (store_id, brand, name, price, is_solo_main, is_side, source, photo_url) VALUES (' +
                         ', '.join(lit(v) for v in [g.get('store_id'), None if g.get('store_id') else g.get('brand'), m['name'], int(m['price']),
                                                   bool(m.get('solo')), bool(m.get('side')), m.get('source', 'claude'), m.get('photo_url')]) + ')')
        solo = [int(m['price']) for m in g['menus'] if m.get('solo') and not m.get('side')]
        med = int(statistics.median(solo)) if solo else None
        if g.get('store_id'):
            stmts.append(f"UPDATE stores SET solo_price = {lit(med)} WHERE id = {lit(g['store_id'])}")
        else:
            stmts.append(f"UPDATE stores SET solo_price = {lit(med)} WHERE brand = {lit(g['brand'])} AND NOT EXISTS "
                         f"(SELECT 1 FROM menus x WHERE x.store_id = stores.id AND x.is_solo_main = 1)")
    execute(stmts)
    return {'groups': len(groups)}


def upsert_keywords(rows):
    stmts = []
    for r in rows:
        vals = [r['keyword'], r['source'], r.get('source_id'), r['name'], r.get('category'), r.get('address'), r.get('road_address') or '',
                r.get('phone'), r.get('lat'), r.get('lng'), r.get('url'), r.get('query'), r.get('sido'), r.get('sigungu'), r.get('dong')]
        stmts.append('INSERT INTO place_keywords (keyword, source, source_id, name, category, address, road_address, phone, lat, lng, url, query, '
                     "sido, sigungu, dong, first_seen, last_seen) VALUES (" + ', '.join(lit(v) for v in vals) +
                     ", date('now', '+9 hours'), date('now', '+9 hours')) ON CONFLICT (keyword, source, name, road_address) DO UPDATE SET "
                     "category = excluded.category, phone = excluded.phone, lat = excluded.lat, lng = excluded.lng, url = excluded.url, "
                     "last_seen = excluded.last_seen")
    execute(stmts)
    return {'upserted': len(stmts)}


def dedupe_kakao():
    before = query("SELECT count(*) AS c FROM stores WHERE sdsc_id LIKE 'kakao:%' AND status = 'published'")[0]['c']
    execute(["UPDATE stores SET status = 'draft' WHERE sdsc_id LIKE 'kakao:%' AND status = 'published' AND EXISTS ("
             "SELECT 1 FROM stores s WHERE s.sdsc_id NOT LIKE 'kakao:%' AND s.status = 'published' AND s.brand = stores.brand "
             "AND abs(s.lat - stores.lat) < 0.0006 AND abs(s.lng - stores.lng) < 0.0007)"])
    after = query("SELECT count(*) AS c FROM stores WHERE sdsc_id LIKE 'kakao:%' AND status = 'published'")[0]['c']
    return {'hidden': before - after}


def dedupe_candidates():
    """후보 가게(tier candidate)가 같은 이름으로 60m 안의 자동 등록 가게(franchise 등)와 겹치면 draft 로 숨기고,
    그 가게의 source_url(네이버/카카오 플레이스)을 넘겨 준다. 자동 등록 규칙이 늘어날 때(2026-10-31 국밥) 생기는 중복 정리."""
    cond = ("tier = 'candidate' AND status = 'published' AND EXISTS (SELECT 1 FROM stores f WHERE f.tier != 'candidate' "
            "AND f.status = 'published' AND f.name = stores.name AND abs(f.lat - stores.lat) < 0.0006 AND abs(f.lng - stores.lng) < 0.0007)")
    before = query(f"SELECT count(*) AS c FROM stores WHERE {cond}")[0]['c']
    execute(["UPDATE stores SET source_url = (SELECT c.source_url FROM stores c WHERE c.tier = 'candidate' AND c.status = 'published' "
             "AND c.name = stores.name AND abs(c.lat - stores.lat) < 0.0006 AND abs(c.lng - stores.lng) < 0.0007 AND c.source_url IS NOT NULL LIMIT 1) "
             "WHERE tier != 'candidate' AND status = 'published' AND source_url IS NULL AND EXISTS (SELECT 1 FROM stores c WHERE c.tier = 'candidate' "
             "AND c.status = 'published' AND c.name = stores.name AND abs(c.lat - stores.lat) < 0.0006 AND abs(c.lng - stores.lng) < 0.0007)",
             f"UPDATE stores SET status = 'draft', updated_at = datetime('now') WHERE {cond}"])
    return {'hidden': before}


def import_candidates():
    """키워드(혼밥·혼술) 장소 → 후보 가게(tier candidate). 60m 안에 이름이 겹치는 기존 가게가 있으면 건너뜀."""
    import re
    kws = query("SELECT keyword, source, source_id, name, category, address, road_address, lat, lng, url FROM place_keywords "
                "WHERE keyword IN ('혼밥', '혼술') AND lat IS NOT NULL AND source_id IS NOT NULL")
    stores = query("SELECT name, lat, lng FROM stores WHERE status = 'published'")
    grid = {}
    for s in stores:
        grid.setdefault((round(s['lat'] * 500), round(s['lng'] * 500)), []).append(s)
    groups = {}
    for k in kws:
        g = groups.setdefault((k['source'], k['source_id']), {**k, 'kw': set()})
        g['kw'].add(k['keyword'])

    def cuis(cat):
        for pat, c in [('일식|초밥|돈가스|라멘|우동', 'japanese'), ('중식|중국', 'chinese'), ('양식|파스타|스테이크|이탈리', 'western'),
                       ('분식|김밥', 'snack'), ('고기|구이|갈비|삼겹', 'meat'), ('치킨', 'chicken'), ('버거|피자', 'burger_pizza'),
                       ('베트남|태국|아시아|인도', 'asian'), ('카페|디저트|커피', 'cafe'), ('술집|주점|바\\(|호프|포차|이자카야', 'bar'),
                       ('한식|국밥|백반|찌개|국수', 'korean')]:
            if re.search(pat, cat or ''):
                return [c]
        return []
    rows = []
    for (src, sid), k in groups.items():
        cell = (round(k['lat'] * 500), round(k['lng'] * 500))
        first = re.sub(r'\s', '', (k['name'] or '').split(' ')[0])
        dup = any(abs(s['lat'] - k['lat']) < 0.0006 and abs(s['lng'] - k['lng']) < 0.0007 and
                  (s['name'] == k['name'] or first in re.sub(r'\s', '', s['name']))
                  for dx in (-1, 0, 1) for dy in (-1, 0, 1) for s in grid.get((cell[0] + dx, cell[1] + dy), []))
        if dup:
            continue
        cat = k['category'] or ''
        kind = 'both' if {'혼밥', '혼술'} <= k['kw'] else ('honsul' if '혼술' in k['kw'] else 'honbap')
        drinks = ['sake', 'beer', 'soju'] if re.search('이자카야|일식', cat) else (['soju', 'beer'] if re.search('술집|주점|호프|포차', cat) else [])
        rows.append(dict(sdsc_id=f'{src}:{sid}', name=k['name'], category=cat.split('>')[-1].strip(), address=k['road_address'] or k['address'],
                         lat=k['lat'], lng=k['lng'], tier='candidate', kind=kind, cuisines=cuis(cat), drinks=drinks, source_url=k['url']))
    if rows:
        upsert_stores(rows, insert_only=True)
    return {'candidates_added': len(rows)}


def stats():
    return admin('stats')


# Supabase 시절 rpc(action, rows) 호출을 그대로 받는다
def rpc(action, rows):
    if action == 'upsert_sdsc':
        return upsert_stores(rows)
    if action == 'close_missing':
        return close_missing((rows or {}).get('prefix') if isinstance(rows, dict) else None)
    if action == 'upsert_menus':
        return upsert_menus(rows)
    if action == 'upsert_keywords':
        return upsert_keywords(rows)
    if action == 'dedupe_kakao':
        return dedupe_kakao()
    if action == 'dedupe_candidates':
        return dedupe_candidates()
    if action == 'import_candidates':
        return import_candidates()
    if action in ('stats', 'reports', 'pending_registrations'):
        return admin(action)
    if action == 'set_registration':
        return admin(action, rows)
    if action in ('upsert_leads', 'next_leads', 'update_lead', 'lead_stats'):
        from leads_db import rpc as leads_rpc
        return leads_rpc(action, rows)
    raise SystemExit('unknown action ' + action)


if __name__ == '__main__':
    # python3 -I tools/d1.py stats | dedupe_kakao | dedupe_candidates | import_candidates | query "<SQL>"
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'stats'
    if cmd == 'query':
        print(json.dumps(query(sys.argv[2]), ensure_ascii=False, indent=1))
    else:
        print(json.dumps(rpc(cmd, []), ensure_ascii=False))
