#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""공식 장소 검색 API 로 ① 직영 체인 매장(상가정보에 없는 맥도날드·KFC 등) ② 키워드 장소(혼밥·혼술·외국인 메뉴·할랄, 다른 앱 공용) 수집.

  ~/bin/od-run python3 -I tools/place_search.py brands            # 카카오: 브랜드 × 시군구 중심 20km → honbap_stores(sdsc_id 'kakao:<id>')
  ~/bin/od-run python3 -I tools/place_search.py keywords [--naver] # 카카오(시군구) + 네이버(행정동) → place_keywords
  ~/bin/od-run python3 -I tools/place_search.py centers           # 시군구·행정동 중심 좌표 캐시 만들기(data/centers.json)

키: KAKAO_REST_KEY · NAVER_SEARCH_CLIENT_ID/SECRET (~/OneDrive/APIs/_KEYS.env). 한도: 카카오 100,000/일, 네이버 25,000/일.
"""
import collections, json, os, re, sys, time, urllib.parse, urllib.request
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sdsc_sync import DATA, keys, latest_dir, load_json, rpc  # noqa: E402

K = keys()
CENTERS = os.path.join(DATA, '..', 'centers.json')

# 직영 비중이 높아 상가정보에 안 잡히는 브랜드(카카오 질의어 → 브랜드, 음식 분류)
BRANDS = [('맥도날드', '맥도날드', ['burger_pizza']), ('KFC', 'KFC', ['burger_pizza', 'chicken']), ('파파이스', '파파이스', ['burger_pizza', 'chicken']),
          ('쉐이크쉑', '쉐이크쉑', ['burger_pizza']), ('파이브가이즈', '파이브가이즈', ['burger_pizza']), ('버거킹', '버거킹', ['burger_pizza']),
          ('서브웨이', '서브웨이', ['western']), ('노브랜드버거', '노브랜드버거', ['burger_pizza'])]
KEYWORDS = ['혼밥', '혼술', '할랄', '외국인 메뉴', '영어 메뉴', '비건']


def http(url, headers):
    for i in range(3):
        try:
            return json.load(urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=30))
        except urllib.error.HTTPError as e:
            if e.code == 429:
                time.sleep(5); continue
            raise SystemExit(f'{e.code} {e.read()[:200]}')
        except Exception as e:
            time.sleep(2)
    return {}


def kakao(query, x=None, y=None, radius=None, page=1):
    p = dict(query=query, size=15, page=page)
    if x is not None:
        p.update(x=x, y=y, radius=radius)
    return http('https://dapi.kakao.com/v2/local/search/keyword.json?' + urllib.parse.urlencode(p), {'Authorization': 'KakaoAK ' + K['KAKAO_REST_KEY']})


def naver_local(query):
    """developers.naver.com 키(ID 20자·Secret 10자) → openapi.naver.com. 앱의 '사용 API' 에 검색이 없으면 'Scopes are Empty'.
    네이버 클라우드 API Hub 키(ID 10자)로 바꾸면 호스트 naverapihub.apigw.ntruss.com/search/v1/local + 헤더 X-NCP-APIGW-API-KEY-ID/KEY."""
    p = urllib.parse.urlencode(dict(query=query, display=5, sort='comment'))
    if len(K['NAVER_SEARCH_CLIENT_ID']) <= 12:
        return http('https://naverapihub.apigw.ntruss.com/search/v1/local?' + p + '&format=json',
                    {'X-NCP-APIGW-API-KEY-ID': K['NAVER_SEARCH_CLIENT_ID'], 'X-NCP-APIGW-API-KEY': K['NAVER_SEARCH_CLIENT_SECRET']})
    return http('https://openapi.naver.com/v1/search/local.json?' + p,
                {'X-Naver-Client-Id': K['NAVER_SEARCH_CLIENT_ID'], 'X-Naver-Client-Secret': K['NAVER_SEARCH_CLIENT_SECRET']})


def centers():
    """상가정보 수거본에서 시군구·행정동 중심(평균 좌표)."""
    if os.path.exists(CENTERS):
        return json.load(open(CENTERS, encoding='utf-8'))
    sgg = collections.defaultdict(lambda: [0.0, 0.0, 0]); dong = collections.defaultdict(lambda: [0.0, 0.0, 0])
    d = latest_dir()
    for f in os.listdir(d):
        for it in load_json(os.path.join(d, f.replace('.gz', ''))) or []:
            try:
                la, lo = float(it['lat']), float(it['lon'])
            except Exception:
                continue
            s, g, a = it.get('ctprvnNm') or '', it.get('signguNm') or '', it.get('adongNm') or ''
            for key, acc in (((s, g), sgg), ((s, g, a), dong)):
                acc[key][0] += la; acc[key][1] += lo; acc[key][2] += 1
    out = {'sigungu': [{'sido': k[0], 'sigungu': k[1], 'lat': v[0] / v[2], 'lng': v[1] / v[2], 'n': v[2]} for k, v in sgg.items() if v[2] >= 20],
           'dong': [{'sido': k[0], 'sigungu': k[1], 'dong': k[2], 'lat': v[0] / v[2], 'lng': v[1] / v[2], 'n': v[2]} for k, v in dong.items() if v[2] >= 10]}
    json.dump(out, open(CENTERS, 'w', encoding='utf-8'), ensure_ascii=False)
    print('centers', len(out['sigungu']), '시군구', len(out['dong']), '행정동')
    return out


def brands():
    c = centers()['sigungu']; found = {}; calls = 0
    for q, brand, cuisines in BRANDS:
        before = len(found)
        for ctr in c:
            for page in (1, 2, 3):
                d = kakao(q, ctr['lng'], ctr['lat'], 20000, page); calls += 1
                for p in d.get('documents', []):
                    if not re.search(re.escape(q).replace('KFC', 'KFC|케이에프씨'), p['place_name'], re.I):
                        continue
                    if not p['category_name'].startswith('음식점'):
                        continue
                    found[p['id']] = dict(sdsc_id='kakao:' + p['id'], name=p['place_name'], category=p['category_name'].split('>')[-1].strip(),
                                          address=p.get('road_address_name') or p.get('address_name'), lat=float(p['y']), lng=float(p['x']),
                                          tier='franchise', kind='honbap', brand=brand, cuisines=cuisines)
                if d.get('meta', {}).get('is_end', True):
                    break
                time.sleep(0.05)
        print(brand, len(found) - before, '| 호출', calls, flush=True)
    rows = list(found.values())
    n = 0
    for i in range(0, len(rows), 5000):
        n += rpc('upsert_sdsc', rows[i:i + 5000]).get('upserted', 0)
    print('upsert', n, '| 카카오 호출', calls)


FOOD = re.compile(r'^(음식점|카페|술집)')


def push_rows(rows):
    """500건씩 upsert. 한 묶음이 실패해도 다음 묶음은 계속(원인은 로그로)."""
    n = 0
    for i in range(0, len(rows), 5000):
        try:
            n += rpc('upsert_keywords', rows[i:i + 5000]).get('upserted', 0)
        except SystemExit as e:
            print('  upsert 실패', e, flush=True)
    return n


def keywords(use_naver=False, naver_only=False):
    c = centers(); calls = 0; total = 0
    for kw in KEYWORDS:
        rows = []; seen = set()
        for ctr in ([] if naver_only else c['sigungu']):
            for page in (1, 2, 3):
                d = kakao(kw, ctr['lng'], ctr['lat'], 20000, page); calls += 1
                for p in d.get('documents', []):
                    if p['id'] in seen or not FOOD.search(p.get('category_name') or ''):
                        continue
                    seen.add(p['id'])
                    rows.append(dict(keyword=kw, source='kakao', source_id=p['id'], name=p['place_name'], category=p['category_name'],
                                     address=p.get('address_name'), road_address=p.get('road_address_name'), phone=p.get('phone'),
                                     lat=float(p['y']), lng=float(p['x']), url=p.get('place_url'), query=f"{kw} @{ctr['sigungu']}",
                                     sido=ctr['sido'], sigungu=ctr['sigungu']))
                if d.get('meta', {}).get('is_end', True):
                    break
        if not naver_only:
            print('kakao', kw, len(seen), '| 호출', calls, flush=True)
        if use_naver or naver_only:
            nseen = set()
            for di, ctr in enumerate(c['dong']):
                if di % 500 == 0:
                    print(f'  naver {kw} {di}/{len(c["dong"])} 동', flush=True)
                q = f"{kw} {ctr['dong']}"
                try:
                    d = naver_local(q); calls += 1
                except SystemExit as e:
                    print('  naver 오류', e, flush=True); time.sleep(10); continue
                for it in d.get('items', []):
                    name = re.sub(r'</?b>', '', it['title'])
                    key = (name, it.get('roadAddress'))
                    if key in nseen or not FOOD.search(it.get('category') or ''):
                        continue
                    nseen.add(key)
                    rows.append(dict(keyword=kw, source='naver', source_id=it.get('link'), name=name, category=it.get('category'),
                                     address=it.get('address'), road_address=it.get('roadAddress'), phone=it.get('telephone'),
                                     lat=int(it['mapy']) / 1e7, lng=int(it['mapx']) / 1e7, url=it.get('link'), query=q,
                                     sido=ctr['sido'], sigungu=ctr['sigungu'], dong=ctr['dong']))
                time.sleep(0.05)
            print('naver', kw, len(nseen), flush=True)
        total += push_rows(rows)
        print('  upsert 누계', total, '| 호출', calls, flush=True)
    print('완료 upsert', total, '| 호출', calls)


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'centers'
    if cmd == 'centers': centers()
    elif cmd == 'brands': brands()
    elif cmd == 'keywords': keywords('--naver' in sys.argv, '--naver-only' in sys.argv)
    else: raise SystemExit(__doc__)
