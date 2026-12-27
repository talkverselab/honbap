#!/usr/bin/env python3
"""서버가 내보내는 문구(추천 이유·배지·장소 종류·지역 대표 음식 한 줄)의 번역을 worker/src/srv_i18n.js 로 묶는다.
원본 foods/desc/i18n/srv/_src.json(영어·한국어), 번역 foods/desc/i18n/srv/<언어>.json. 열쇠·자리표시({n} 등)가 원본과 다르면 그 문구는 뺀다(영어로 나감)."""
import io, json, os, re, glob, sys
D = os.path.join(os.path.dirname(__file__), '..', 'foods', 'desc', 'i18n', 'srv')
src = json.load(io.open(os.path.join(D, '_src.json'), encoding='utf-8'))
ph = lambda s: set(re.findall(r'\{\w+\}', s))
out, bad = {}, 0
for f in sorted(glob.glob(os.path.join(D, '*.json'))):
    l = os.path.basename(f)[:-5]
    if l.startswith('_'): continue
    d = json.load(io.open(f, encoding='utf-8')); o = {'ui': {}, 'why': {}, 'area': {}}
    for sec in o:
        for k in src[sec]:
            v = (d.get(sec) or {}).get(k)
            ok = isinstance(v, str) and v.strip() and (sec != 'ui' or ph(v) == ph(src['ui'][k]['en']))
            if ok: o[sec][k] = v.strip()
            else: bad += 1; print('빠짐', l, sec, k[:40], file=sys.stderr)
    out[l] = o
# 추천 이유에 나오는 음식 이름: 음식 사전(dict.jsonl)의 그 언어 이름, 사전에 없는 것은 local/extra_<언어>.json
R = os.path.join(os.path.dirname(__file__), '..')
rows = {j['name']: j for j in map(json.loads, io.open(os.path.join(R, 'foods', 'desc', 'dict.jsonl'), encoding='utf-8'))}
alias = json.load(io.open(os.path.join(R, 'foods', 'desc', 'alias.json'), encoding='utf-8'))
tr = json.loads(re.search(r'TRAVELER_DISHES = (\[.*?\]);', io.open(os.path.join(R, 'worker', 'src', 'traveler.js'), encoding='utf-8').read(), re.S).group(1))
for l in list(out) + ['en']:
    f = os.path.join(R, 'foods', 'desc', 'i18n', 'local', f'extra_{l}.json')
    ex = json.load(io.open(f, encoding='utf-8')) if os.path.exists(f) else {}
    o = out.setdefault(l, {'ui': {}, 'why': {}, 'area': {}}); o['dish'] = {}
    for x in tr:
        k = x['ko'] if x['ko'] in rows else alias.get(x['ko'])   # 별칭이면 대표 음식 이름
        v = ex.get(x['ko']) or (rows[k]['names'].get(l) if k in rows else None)
        if v: o['dish'][x['ko']] = v
        else: bad += 1; print('음식 이름 없음', l, x['ko'], file=sys.stderr)
js = '// tools/srv_i18n.py 가 만든 파일 — 직접 고치지 말 것.\nexport const SRV = ' + json.dumps(out, ensure_ascii=False, separators=(',', ':')) + ';\n'
io.open(os.path.join(os.path.dirname(__file__), '..', 'worker', 'src', 'srv_i18n.js'), 'w', encoding='utf-8').write(js)
print(len(out), '개 언어,', len(js), '바이트, 빠진 문구', bad)
