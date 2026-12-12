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


def count(extra='', out='naver_count.json'):
    sys.path.insert(0, os.path.join(ROOT, 'tools'))
    import sdsc_sync
    K = sdsc_sync.keys()
    H = {'X-NCP-APIGW-API-KEY-ID': K['NAVER_SEARCH_CLIENT_ID'], 'X-NCP-APIGW-API-KEY': K['NAVER_SEARCH_CLIENT_SECRET']}
    T = list(jl('terms.json')['terms'])
    C = jl(out, {})
    todo = [t for t in T if t not in C]
    print(len(T), '중 남은', len(todo), flush=True)
    for i, t in enumerate(todo):
        # 따옴표로 묶어 그 낱말이 그대로 들어간 글만 센다
        u = 'https://naverapihub.apigw.ntruss.com/search/v1/blog?display=1&query=' + urllib.parse.quote('"' + t + '"' + extra)
        for k in range(4):
            try:
                C[t] = json.load(urllib.request.urlopen(urllib.request.Request(u, headers=H), timeout=15))['total']
                break
            except Exception as e:
                code = getattr(e, 'code', 0)
                if code in (401, 403):
                    print('키 오류', code); json.dump(C, open(os.path.join(D, out), 'w', encoding='utf-8'), ensure_ascii=False); return 1
                time.sleep(2 + 3 * k)
        time.sleep(0.12)
        if i % 200 == 199:
            json.dump(C, open(os.path.join(D, out), 'w', encoding='utf-8'), ensure_ascii=False)
            print(i + 1, t, C.get(t), flush=True)
    json.dump(C, open(os.path.join(D, out), 'w', encoding='utf-8'), ensure_ascii=False)
    print('끝', len(C))


# 같은 음식의 다른 표기 → 대표 표기(표준어 우선, 표준어가 둘이면 더 많이 쓰는 쪽). 띄어쓰기 없는 꼴 기준으로 부분 치환.
SPELL = [('돈까스', '돈가스'), ('돈카츠', '돈가스'), ('돈까츠', '돈가스'), ('까스', '가스'), ('쥬스', '주스'), ('쏘세지', '소시지'), ('소세지', '소시지'),
         ('찌게', '찌개'), ('떡볶기', '떡볶이'), ('쭈꾸미', '주꾸미'), ('육계장', '육개장'), ('순대국', '순댓국'), ('자장', '짜장'), ('케익', '케이크'),
         ('오뎅', '어묵'), ('닭도리탕', '닭볶음탕'), ('곰장어', '꼼장어'), ('아구', '아귀'), ('도너츠', '도넛'), ('도나쓰', '도넛'), ('쵸콜릿', '초콜릿'), ('초콜렛', '초콜릿'),
         ('스시', '초밥'), ('사시미', '회'), ('짬뽕', '짬뽕'), ('우동', '우동'), ('꼬지', '꼬치'), ('모밀', '메밀'), ('소바', '메밀국수'), ('스파게티', '스파게티'),
         ('햄버그', '함박'), ('함바그', '함박'), ('비후까스', '비프가스'), ('생선까스', '생선가스'), ('고로케', '크로켓'), ('타코야키', '타코야끼'), ('오코노미야키', '오코노미야끼'),
         ('야키', '야끼'), ('텐동', '튀김덮밥'), ('가츠동', '돈가스덮밥'), ('카츠동', '돈가스덮밥'), ('규동', '소고기덮밥'), ('커리', '카레'), ('라떼', '라테'), ('까페', '카페'),
         ('깐풍', '깐풍'), ('샤브샤브', '샤부샤부'), ('샤브', '샤부샤부'), ('부리또', '부리토'), ('브리또', '부리토'), ('리조또', '리소토'), ('리조토', '리소토'), ('젤라또', '젤라토'),
         ('그라탕', '그라탱'), ('바베큐', '바비큐'), ('비비큐', '바비큐'), ('후라이드', '프라이드'), ('후렌치', '프렌치'), ('돈부리', '덮밥'), ('막걸리', '막걸리')]
# 대표 이름을 사람이 정해 둔 것(표준 표기 키 → 화면에 쓸 이름). 표준어보다 실제로 훨씬 많이 쓰는 이름은 그쪽을 대표로.
PREFER = {'돈가스': '돈가스', '순댓국': '순대국', '어묵': '어묵', '초밥': '초밥', '샤부샤부': '샤브샤브', '카레': '카레', '라테': '라떼', '바비큐': '바비큐',
          '리소토': '리조또', '부리토': '부리또', '젤라토': '젤라또', '그라탱': '그라탕', '크로켓': '고로케', '꼼장어': '꼼장어', '주꾸미': '쭈꾸미', '아귀찜': '아구찜'}


def key(name):
    k = name.replace(' ', '')
    for a, b in SPELL:
        k = k.replace(a, b)
    return k


def build():
    T = jl('terms.json'); C = jl('naver_count.json', {}); C2 = jl('naver_count2.json', {})
    names = list(T['terms']); par = {n: n for n in names}

    def find(x):
        while par[x] != x:
            par[x] = par[par[x]]; x = par[x]
        return x

    def union(a, b):
        ra, rb = find(a), find(b)
        if ra != rb: par[rb] = ra

    en, kind = {}, {}
    for q, g in T['groups'].items():
        ns = [n for n in g['names'] if n in par]
        for n in ns[1:]:
            union(ns[0], n)
        for n in ns:
            en.setdefault(n, g.get('en', '')); kind.setdefault(n, g['kind'])
    bykey = {}
    for n in names:
        bykey.setdefault(key(n), []).append(n)
    for ns in bykey.values():
        for n in ns[1:]:
            union(ns[0], n)
    G = {}
    for n in names:
        G.setdefault(find(n), []).append(n)
    rows = []
    for ns in G.values():
        ns.sort(key=lambda n: (-C2.get(n, 0), -C.get(n, 0)))
        rep = ns[0]
        for n in ns:  # 사람이 정한 대표 이름이 있으면 그것으로
            p = PREFER.get(key(n))
            if p and p.replace(' ', '') in [x.replace(' ', '') for x in ns]:
                rep = next(x for x in ns if x.replace(' ', '') == p.replace(' ', '')); break
        c2 = max(C2.get(n, 0) for n in ns); c = max(C.get(n, 0) for n in ns)
        st = sum(T['stores'].get(n, 0) for n in ns)
        src = sorted({x for n in ns for x in T['terms'][n]})
        note = []
        if c and c2 / c < 0.005 and 'store' not in src: note.append('일반 낱말과 겹침(확인 필요)')
        if c > 50_000_000 and 'store' not in src: note.append('언급 수 부풀려짐')
        if c2 < 100: note.append('드묾')
        rows.append({'name': rep, 'aliases': [n for n in ns if n != rep], 'en': next((en[n] for n in ns if en.get(n)), ''),
                     'kind': next((kind[n] for n in ns if n in kind), 'dish'), 'with_matjip': c2, 'blog': c, 'stores': st, 'src': src, 'note': ' / '.join(note)})
    rows.sort(key=lambda r: (-(r['stores'] > 0), -r['with_matjip']))
    rows.sort(key=lambda r: -(r['with_matjip'] + r['stores'] * 2000))
    for i, r in enumerate(rows): r['rank'] = i + 1
    json.dump(rows, open(os.path.join(D, 'foods_std.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    with open(os.path.join(D, 'foods_std.csv'), 'w', encoding='utf-8-sig', newline='') as fp:
        w = csv.writer(fp)
        w.writerow(['순위', '대표 이름', '다른 이름', '영어(위키데이터)', '종류', '맛집과 함께 언급', '블로그 언급', '이름에 넣은 가게 수', '출처', '비고'])
        for r in rows:
            w.writerow([r['rank'], r['name'], ' · '.join(r['aliases']), r['en'], {'dish': '요리', 'beverage': '음료', 'food': '식품'}[r['kind']],
                        r['with_matjip'], r['blog'], r['stores'], '+'.join(r['src']), r['note']])
    multi = sum(1 for r in rows if r['aliases'])
    print(len(names), '이름 →', len(rows), '음식 · 다른 이름이 묶인 것', multi, '· 비고 없는 것', sum(1 for r in rows if not r['note']))
    for r in rows[:40]: print(r['rank'], r['name'], '|', ' · '.join(r['aliases'][:6]), '|', r['with_matjip'], r['stores'], r['note'])


CLS = {'K': '한국에서 흔함', 'F': '외국 음식(아는 사람은 앎)', 'R': '드묾', 'I': '재료·분류', 'B': '상표·제품'}


def final():
    """build 결과 + 사람 손 대신 모델이 한 줄씩 판정한 것(data/foods/cls/out_N.tsv: 종류·떼어 낼 별칭·대표 이름) → 최종 표."""
    T = jl('terms.json'); C = jl('naver_count.json', {}); C2 = jl('naver_count2.json', {})
    rows = {r['name']: r for r in jl('foods_std.json')}
    cnt = lambda n: min(C2.get(n, 0), C.get(n, 0) or C2.get(n, 0))
    out, split = [], 0
    for i in range(4):
        names = {l.split('\t')[0]: l.split('\t')[1] for l in open(os.path.join(D, 'cls', f'in_{i}.tsv'), encoding='utf-8')}
        for l in open(os.path.join(D, 'cls', f'out_{i}.tsv'), encoding='utf-8'):
            p = l.rstrip('\n').split('\t'); r = rows[names[p[0]]]
            cl, drop, canon = p[1].strip(), [x for x in p[2].split('|') if x], p[3].strip()
            if cl.startswith('X'): continue
            al = [x for x in r['aliases'] if x not in drop]
            name = r['name']
            if canon and canon != name:
                al = [name] + [x for x in al if x != canon]; name = canon
            al = [x for x in al if x not in ('해서', '다시', '이미', '누가', '조치', '보자', '본다', '약식')]
            out.append({'name': name, 'aliases': al, 'en': r['en'], 'cls': cl[0], 'amb': '?' in cl, 'kind': r['kind'], 'note': ''})
            for d in drop:  # 떼어 낸 별칭 가운데 따로 음식인 것(가게 이름에 쓰이거나 세 글자 이상이고 맛집 글에 1,000번 넘게 나옴)은 제 줄로
                if 'store' in T['terms'].get(d, []) or (len(d.replace(' ', '')) >= 3 and cnt(d) >= 1000):
                    out.append({'name': d, 'aliases': [], 'en': '', 'cls': cl[0], 'amb': False, 'kind': r['kind'], 'note': f'‘{r["name"]}’ 묶음에서 분리'}); split += 1
    M = {}
    for r in out:  # 대표 이름이 같아진 것끼리 합침
        k = key(r['name'])
        if k in M:
            m = M[k]; m['aliases'] += [x for x in [r['name']] + r['aliases'] if x != m['name'] and x not in m['aliases']]
            m['en'] = m['en'] or r['en']; m['cls'] = min(m['cls'], r['cls'], key='KFRIB'.index); m['note'] = m['note'] and r['note']
        else: M[k] = r
    res = list(M.values())
    for r in res:
        ns = [r['name']] + r['aliases']
        r['with_matjip'] = max(cnt(n) for n in ns); r['blog'] = max(C.get(n, 0) for n in ns); r['stores'] = sum(T['stores'].get(n, 0) for n in ns)
        if r['amb']: r['note'] = (r['note'] + ' / ' if r['note'] else '') + '일반 낱말과 겹쳐 언급 수 부풀려짐'
        r['score'] = r['stores'] * 2000 + (0 if r['amb'] else r['with_matjip'])
    res.sort(key=lambda r: ('KFRIB'.index(r['cls']), -r['score']))
    for i, r in enumerate(res): r['rank'] = i + 1
    json.dump(res, open(os.path.join(D, 'foods_final.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    with open(os.path.join(D, 'foods_final.csv'), 'w', encoding='utf-8-sig', newline='') as fp:
        w = csv.writer(fp)
        w.writerow(['번호', '구분', '대표 이름', '다른 이름', '영어(위키데이터)', '종류', '맛집 글 언급', '블로그 언급', '이름에 넣은 가게 수', '비고'])
        for r in res:
            w.writerow([r['rank'], CLS[r['cls']], r['name'], ' · '.join(r['aliases']), r['en'], {'dish': '요리', 'beverage': '음료', 'food': '식품'}[r['kind']],
                        r['with_matjip'], r['blog'], r['stores'], r['note']])
    import collections
    print(len(res), '음식 ·', dict(collections.Counter(CLS[r['cls']] for r in res)), '· 분리', split, '· 다른 이름 있는 것', sum(1 for r in res if r['aliases']))
    for r in res[:60]: print(r['rank'], r['name'], '|', ' · '.join(r['aliases'][:5]), '|', r['with_matjip'], r['stores'], r['note'])


if __name__ == '__main__':
    os.makedirs(D, exist_ok=True)
    # count2 = 그 이름과 '맛집'이 함께 나온 글 수(음식 뜻으로 쓰인 정도 — '다시'·'이미' 같은 동음이의어 걸러내기)
    sys.exit({'terms': terms, 'build': build, 'final': final, 'count': count, 'count2': lambda: count(' 맛집', 'naver_count2.json')}[sys.argv[1]]() or 0)
