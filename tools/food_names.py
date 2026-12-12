# -*- coding: utf-8 -*-
"""음식 이름 표준 목록(2026-12-12, 사용자 "포털에서 언급되는 모든 음식을 모으고, 같은 음식의 다른 이름을 표준화해 리스트업").
화면 긁기 없이 공개 자료·공식 API 만 쓴다.
  후보: ① 위키데이터 요리·음료·음식 항목의 한국어 이름과 별칭(tools/food_wd.py → data/foods/wd_*.json)
        ② 전국 음식점 상호 48만 곳에서 뽑은 음식 이름(tools/food_cand.py → store_cand.json → 분류 store_dishes.json)
        ③ 손으로 넣은 보충 목록(data/foods/extra.txt, 한 줄에 하나, 있으면)
  언급 수: 네이버 검색 API(블로그) total — NAVER API Hub 키(Doppler NAVER_SEARCH_CLIENT_ID/SECRET)
  /usr/bin/python3 tools/food_names.py terms   # 후보 이름 모으기 → data/foods/terms.json
  /usr/bin/python3 tools/food_names.py count   # 네이버 블로그 언급 수 → data/foods/naver_count.json (이어받기)
  /usr/bin/python3 tools/food_names.py build   # 표준화 → data/foods/foods_std.csv · foods_std.json"""
import csv, json, os, re, sys, time, urllib.parse, urllib.request
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
D = os.path.join(ROOT, 'data/foods')
HAN = re.compile(r'^[가-힣0-9 ]+$')


def jl(name, default=None):
    f = os.path.join(D, name)
    return json.load(open(f, encoding='utf-8')) if os.path.exists(f) else default


def clean(s):
    s = re.sub(r'\s*\(.*?\)\s*', '', s).strip()
    return s if HAN.match(s) and 1 < len(s.replace(' ', '')) <= 14 else None


def terms():
    """이름 → 출처 목록. 위키데이터 항목은 qid 로 묶어 별칭 관계를 남긴다."""
    T, groups = {}, {}
    for kind in ('dish', 'beverage', 'food'):
        for x in jl(f'wd_{kind}.json', []):
            q = x['i'].rsplit('/', 1)[1]
            names = [x.get('ko', '')] + [a for a in x.get('alias', '').split('|') if a]
            names = [n for n in (clean(n) for n in names) if n]
            if not names:
                continue
            g = groups.setdefault(q, {'names': [], 'en': x.get('en', ''), 'kind': kind, 'kowiki': bool(x.get('site'))})
            for n in names:
                if n not in g['names']:
                    g['names'].append(n)
                T.setdefault(n, set()).add('wd')
    sd, sc = jl('store_dishes.json', {}), jl('store_cand.json', {})
    stores = {}
    for frag, dishes in sd.items():
        for d in dishes:
            d = clean(d)
            if d:
                stores[d] = stores.get(d, 0) + sc.get(frag, 0)
                T.setdefault(d, set()).add('store')
    f = os.path.join(D, 'extra.txt')
    if os.path.exists(f):
        for line in open(f, encoding='utf-8'):
            d = clean(line.strip())
            if d:
                T.setdefault(d, set()).add('extra')
    json.dump({'terms': {k: sorted(v) for k, v in T.items()}, 'groups': groups, 'stores': stores},
              open(os.path.join(D, 'terms.json'), 'w', encoding='utf-8'), ensure_ascii=False)
    print(len(T), '이름,', len(groups), '위키데이터 항목,', len(stores), '상호 유래')


def count():
    sys.path.insert(0, os.path.join(ROOT, 'tools'))
    import sdsc_sync
    K = sdsc_sync.keys()
    H = {'X-NCP-APIGW-API-KEY-ID': K['NAVER_SEARCH_CLIENT_ID'], 'X-NCP-APIGW-API-KEY': K['NAVER_SEARCH_CLIENT_SECRET']}
    T = list(jl('terms.json')['terms'])
    C = jl('naver_count.json', {})
    todo = [t for t in T if t not in C]
    print(len(T), '중 남은', len(todo), flush=True)
    for i, t in enumerate(todo):
        # 따옴표로 묶어 그 낱말이 그대로 들어간 글만 센다
        u = 'https://naverapihub.apigw.ntruss.com/search/v1/blog?display=1&query=' + urllib.parse.quote('"' + t + '"')
        for k in range(4):
            try:
                C[t] = json.load(urllib.request.urlopen(urllib.request.Request(u, headers=H), timeout=15))['total']
                break
            except Exception as e:
                code = getattr(e, 'code', 0)
                if code in (401, 403):
                    print('키 오류', code); json.dump(C, open(os.path.join(D, 'naver_count.json'), 'w', encoding='utf-8'), ensure_ascii=False); return 1
                time.sleep(2 + 3 * k)
        time.sleep(0.12)
        if i % 200 == 199:
            json.dump(C, open(os.path.join(D, 'naver_count.json'), 'w', encoding='utf-8'), ensure_ascii=False)
            print(i + 1, t, C.get(t), flush=True)
    json.dump(C, open(os.path.join(D, 'naver_count.json'), 'w', encoding='utf-8'), ensure_ascii=False)
    print('끝', len(C))


if __name__ == '__main__':
    os.makedirs(D, exist_ok=True)
    sys.exit({'terms': terms, 'count': count}[sys.argv[1]]() or 0)
