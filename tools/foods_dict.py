#!/usr/bin/python3
"""음식 사전 합치기: foods/desc/i18n/{a,b,c,d}*.jsonl(영·중·일) + more/*(번체·베트남·태국·인니·스페인·프랑스·러시아·아랍) + routing.jsonl
  /usr/bin/python3 tools/foods_dict.py            → foods/desc/dict.jsonl + 검사 결과
  /usr/bin/python3 tools/foods_dict.py --push     → D1 표 foods 에 올림(이름·묶음·그림 번호·언어별 이름과 설명)
한 줄 = 한 음식: {name, main, cat, img, unsure, names:{en,zh,zh_tw,ja,…}, sums:{ko,en,…}}"""
import glob, json, os, re, sys, unicodedata
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
I = os.path.join(ROOT, 'foods', 'desc', 'i18n')
LANGS = ['en', 'zh', 'zh_tw', 'ja', 'vi', 'th', 'id', 'es', 'fr', 'ru', 'ar']
HANGUL = re.compile('[가-힣]')
norm = lambda s: re.sub(r'\s+', '', unicodedata.normalize('NFC', s))

def load():
    d, order = {}, []
    ko = {json.loads(l)['name']: json.loads(l).get('summary_ko') for l in open(os.path.join(ROOT, 'foods', 'desc', 'descriptions.jsonl'), encoding='utf-8')}
    for f in ['a_001_250', 'b_251_499', 'c_menu_items', 'd_common_more']:
        for l in open(os.path.join(I, f + '.jsonl'), encoding='utf-8'):
            j = json.loads(l); n = j['name']
            e = d[n] = {'name': n, 'main': n, 'cat': j.get('cat'), 'unsure': bool(j.get('unsure')), 'gloss_en': j.get('gloss_en'),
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
        rows = [f"({q(e['name'])},{q(norm(e['name']))},{q(e['main'])},{q(e['img'])},{q(json.dumps({'names': e['names'], 'sums': e['sums'], 'unsure': e['unsure']}, ensure_ascii=False))})" for e in d.values()]
        rows += [f"({q('~' + a)},{q(a)},{q(m)},NULL,NULL)" for a, m in alias.items()]
        sql = ['DELETE FROM foods;'] + ['INSERT INTO foods (name, key, main, img, data) VALUES ' + ','.join(rows[i:i + 40]) + ';' for i in range(0, len(rows), 40)]
        d1.execute(sql); print('D1 foods', len(rows), '줄')
    # 워커가 가게 이름에서 음식을 찾을 때 쓰는 표(붙여 쓴 표기 → 대표 이름), 긴 것부터
    keys = {norm(e['name']): e['main'] for e in d.values()}; keys.update(alias)
    keys = {k: v for k, v in keys.items() if len(k) >= 2 and HANGUL.search(k)}
    arr = sorted(keys.items(), key=lambda kv: (-len(kv[0]), kv[0]))
    open(os.path.join(ROOT, 'worker', 'src', 'dishes.js'), 'w', encoding='utf-8').write(
        '// tools/foods_dict.py 가 만든 파일 — 직접 고치지 말 것\nexport const DISH_KEYS = ' + json.dumps(arr, ensure_ascii=False, separators=(',', ':')) + ';\n')
    print('worker/src/dishes.js', len(arr), '개')

if __name__ == '__main__': main()
