#!/usr/bin/python3
"""음식 사전 합치기: foods/desc/i18n/{a,b,c,d}*.jsonl(영·중·일) + more/*(번체·베트남·태국·인니·스페인·프랑스·러시아·아랍) + routing.jsonl
  /usr/bin/python3 tools/foods_dict.py            → foods/desc/dict.jsonl + 검사 결과
  /usr/bin/python3 tools/foods_dict.py --push     → D1 표 foods 에 올림(이름·묶음·그림 번호·언어별 이름과 설명)
한 줄 = 한 음식: {name, main, cat, img, unsure, names:{en,zh,zh_tw,ja,…}, sums:{ko,en,…}}"""
import glob, json, os, re, sys, unicodedata
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
I = os.path.join(ROOT, 'foods', 'desc', 'i18n')
LANGS = ['en', 'zh', 'zh_tw', 'ja', 'vi', 'th', 'id', 'es', 'fr', 'ru', 'ar', 'ms', 'fil', 'my', 'km', 'lo', 'hi', 'uz', 'kk', 'mn', 'tr', 'fa', 'pt', 'it', 'de', 'nl', 'pl', 'hu', 'el']
HANGUL = re.compile('[가-힣]')
norm = lambda s: re.sub(r'\s+', '', unicodedata.normalize('NFC', s))

def load():
    d, order = {}, []
    ko = {json.loads(l)['name']: json.loads(l).get('summary_ko') for l in open(os.path.join(ROOT, 'foods', 'desc', 'descriptions.jsonl'), encoding='utf-8')}
    for f in ['a_001_250', 'b_251_499', 'c_menu_items', 'd_common_more', 'e_drinks', 'f_world', 'g_store', 'g_hansik', 'g_fooddb']:  # f = 세계 음식(2026-12-21, 나라 = country)
        for l in open(os.path.join(I, f + '.jsonl'), encoding='utf-8'):
            j = json.loads(l); n = j['name']
            e = d[n] = {'name': n, 'main': n, 'cat': j.get('cat'), 'country': j.get('country'), 'unsure': bool(j.get('unsure')), 'gloss_en': j.get('gloss_en'),
                        'names': {'en': j['name_en'], 'zh': j['name_zh'], 'ja': j['name_ja']},
                        'sums': {'ko': j.get('summary_ko') or ko.get(n), 'en': j['summary_en'], 'zh': j['summary_zh'], 'ja': j['summary_ja']}}
            order.append(n)
    miss = []
    for f in sorted(glob.glob(os.path.join(I, 'more', '*.jsonl'))):
        for k, l in enumerate(open(f, encoding='utf-8')):
            j = json.loads(l); e = d.get(j['name'])
            if not e: miss.append((os.path.basename(f), j['name'])); continue
            for key, v in j.items():
                if key.startswith('name_'): e['names'][key[5:]] = v
                elif key.startswith('summary_'): e['sums'][key[8:]] = v
            if j.get('unsure'): e['unsure'] = True
    # local/<언어>.jsonl {name, local} = 그 문화권에서 실제로 부르는 이름(만두 → 餃子·饺子·пельмени). 위 번역 이름보다 우선한다.
    for f in sorted(glob.glob(os.path.join(I, 'local', '*.jsonl'))):
        lg = os.path.basename(f)[:-6]
        for l in open(f, encoding='utf-8'):
            if not l.strip(): continue
            j = json.loads(l); e = d.get(j['name'])
            if e and lg in LANGS and j['local'].strip(): e['names'][lg] = j['local'].strip()
            else: miss.append((os.path.basename(f), j['name']))
    return d, order, miss

def routing(d):
    """main(대표)과 alias(사전에 없는 표기 → 사전 이름). routing.jsonl 이 없으면 옛 groups.jsonl 의 same 만."""
    alias, f = {}, os.path.join(I, 'routing.jsonl')
    if os.path.exists(f):
        for l in open(f, encoding='utf-8'):
            g = json.loads(l)
            for s in g.get('same', []):
                if s in d: d[s]['main'] = g['main']
            for a in g.get('alias', []):
                if norm(a) not in {norm(x) for x in d}: alias[norm(a)] = g['main']
        # 세계 음식 중 사전에 이미 있는 음식의 다른 표기(f_world_same.jsonl: name → main) = 별칭
        fs = os.path.join(I, 'f_world_same.jsonl')
        if os.path.exists(fs):
            for l in open(fs, encoding='utf-8'):
                g = json.loads(l)
                if g['main'] in d and norm(g['name']) not in {norm(x) for x in d}: alias[norm(g['name'])] = g['main']
    else:
        for l in open(os.path.join(ROOT, 'foods', 'desc', 'groups.jsonl'), encoding='utf-8'):
            g = json.loads(l)
            for s in g.get('same', []):
                if s in d: d[s]['main'] = g['main']
                else: alias[norm(s)] = g['main']
    return alias

def images(d):
    """그림 = 서버 R2 honbap-files 의 foods/<번호>.jpg. 이름 → 번호는 foods/desc/img_index.json(R2 foods/index.json 사본)."""
    idx = json.load(open(os.path.join(ROOT, 'foods', 'desc', 'img_index.json'), encoding='utf-8'))
    have = {}
    for r in idx:
        for n in [r['name']] + r.get('same', []): have.setdefault(norm(n), str(r['no']))
    for e in d.values():
        e['img'] = have.get(norm(e['name'])) or have.get(norm(e['main']))
    return sum(1 for e in d.values() if e['img'])

def main():
    d, order, miss = load(); alias = routing(d); n_img = images(d)
    bad = []
    for e in d.values():
        for lg in LANGS:
            for kind in ('names', 'sums'):
                v = e[kind].get(lg)
                if v and HANGUL.search(v): bad.append((e['name'], lg, kind))
    with open(os.path.join(ROOT, 'foods', 'desc', 'dict.jsonl'), 'w', encoding='utf-8') as f:
        for n in order: f.write(json.dumps(d[n], ensure_ascii=False) + '\n')
    json.dump(alias, open(os.path.join(ROOT, 'foods', 'desc', 'alias.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    print('음식', len(d), '· 별칭', len(alias), '· 그림 있는 음식', n_img, '· 확신 없음', sum(e['unsure'] for e in d.values()))
    print('언어별 채움:', {lg: sum(1 for e in d.values() if e['names'].get(lg) and e['sums'].get(lg)) for lg in LANGS})
    if miss: print('사전에 없는 이름(more):', miss[:10], len(miss))
    if bad: print('한글 남음:', bad[:10], len(bad))
    if '--push' in sys.argv:
        sys.path.insert(0, os.path.join(ROOT, 'tools')); import d1
        q = lambda s: "'" + str(s).replace("'", "''") + "'" if s is not None else 'NULL'
        rows = [f"({q(e['name'])},{q(norm(e['name']))},{q(e['main'])},{q(e['img'])},{q(json.dumps({'names': e['names'], 'sums': e['sums'], 'unsure': e['unsure'], **({'gloss': e['gloss_en']} if e.get('gloss_en') else {}), **({'country': e['country']} if e.get('country') else {})}, ensure_ascii=False))})" for e in d.values()]
        rows += [f"({q('~' + a)},{q(a)},{q(m)},NULL,NULL)" for a, m in alias.items()]
        sql = ['DELETE FROM foods;'] + ['INSERT INTO foods (name, key, main, img, data) VALUES ' + ','.join(rows[i:i + 6]) + ';' for i in range(0, len(rows), 6)]
        d1.execute(sql); print('D1 foods', len(rows), '줄')
    # 워커가 가게 이름에서 음식을 찾을 때 쓰는 표(붙여 쓴 표기 → 대표 이름), 긴 것부터
    keys = {norm(e['name']): e['main'] for e in d.values()}; keys.update(alias)
    keys = {k: v for k, v in keys.items() if len(k) >= 2 and HANGUL.search(k)}
    # 술 묶음(e_drinks)의 짧은 이름은 가게 이름과 겹친다(청주해장국·마루·추사…) → 4자 미만은 가게 이름 찾기에서 뺀다(사전 검색은 그대로)
    short = {norm(json.loads(l)['name']) for l in open(os.path.join(I, 'e_drinks.jsonl'), encoding='utf-8')}
    keys = {k: v for k, v in keys.items() if not (k in short and len(k) < 4)}
    # 가게 이름에서 음식으로 잘못 잡히는 표기(route_block.txt, 한 줄에 하나, # 주석) → 대표 없음(null): 그 자리를 먼저 차지해 짧은 이름이 못 잡게
    rl = lambda f: [l.split('#')[0].strip() for l in open(os.path.join(I, f), encoding='utf-8')] if os.path.exists(os.path.join(I, f)) else []
    # route_noshop.txt: 사전 검색에는 두되 가게 이름 찾기에서는 빼는 이름(청하·파이·안심처럼 다른 낱말·상호와 겹치는 것)
    for b in rl('route_noshop.txt'):
        if b: keys.pop(norm(b), None)
    # route_map.txt: "가게 이름 속 표기<TAB>음식" — 긴 표기가 먼저 잡히므로 겹치는 자리를 맞는 음식으로 보낸다(생선국수 → 어탕국수)
    for l in rl('route_map.txt'):
        if '\t' in l:
            a, b = l.split('\t', 1); b = b.strip()
            assert b in d, ('route_map 음식 없음', b)
            keys[norm(a)] = d[b]['main']
    for b in rl('route_block.txt'):
        if b: keys[norm(b)] = None
    arr = sorted(keys.items(), key=lambda kv: (-len(kv[0]), kv[0]))
    open(os.path.join(ROOT, 'worker', 'src', 'dishes.js'), 'w', encoding='utf-8').write(
        '// tools/foods_dict.py 가 만든 파일 — 직접 고치지 말 것\nexport const DISH_KEYS = ' + json.dumps(arr, ensure_ascii=False, separators=(',', ':')) + ';\n')
    print('worker/src/dishes.js', len(arr), '개')

if __name__ == '__main__': main()
