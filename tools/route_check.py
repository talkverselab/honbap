# -*- coding: utf-8 -*-
"""음식 라우팅 점검(2026-12-21, 사용자 "라우팅 잘해줘").
서버 findDishes 와 같은 규칙(공백·가운뎃점·괄호 지우고, 긴 이름부터, 잡힌 자리는 다시 안 잡음)으로
실제 가게 이름 52만 곳(data/leads.db, 상가정보 음식점)에서 사전 이름이 어떻게 잡히는지 본다.
  /usr/bin/python3 tools/route_check.py [--only 이름,이름 | --only-file 파일] [--n 8] [--out 파일]
→ 대표 이름별 잡힌 가게 수와 예(가게 이름 · 업종). 엉뚱한 가게가 잡히면 routing.jsonl 의 alias·not 를 고친다.
dishes.js 를 먼저 만들어야 함(tools/foods_dict.py)."""
import json, os, random, re, sqlite3, sys
from collections import defaultdict

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def arg(k, d=None):
    return sys.argv[sys.argv.index(k) + 1] if k in sys.argv else d

RNG = random.Random(7)

def keys():
    s = open(os.path.join(ROOT, 'worker', 'src', 'dishes.js'), encoding='utf-8').read()
    return json.loads(s[s.index('['):s.rindex(']') + 1])

def find(text, ks, mx=3):
    t, out = re.sub(r'[\s·/(),]+', '', text or ''), []
    for k, m in ks:
        if len(out) >= mx: break
        i = t.find(k)
        if i < 0: continue
        t = t[:i] + '\0' * len(k) + t[i + len(k):]
        if m and m not in [x[0] for x in out]: out.append((m, k))
    return out

def main():
    ks = keys()
    only = set(filter(None, (arg('--only') or '').split(',')))
    if arg('--only-file'): only |= {l.strip() for l in open(arg('--only-file'), encoding='utf-8') if l.strip()}
    n = int(arg('--n', 8))
    db = sqlite3.connect(os.path.join(ROOT, 'data', 'leads.db'))
    hit, ex = defaultdict(int), defaultdict(list)
    for name, cat in db.execute('SELECT name, category FROM leads'):
        for m, k in find(name, ks):
            if only and m not in only: continue
            hit[m] += 1
            e = f'{name} · {cat} [{k}]'   # 고르게 뽑기(앞쪽 강남 가게만 나오지 않게)
            if len(ex[m]) < n: ex[m].append(e)
            elif RNG.random() < n / hit[m]: ex[m][RNG.randrange(n)] = e
    lines = []
    for m in sorted(hit, key=lambda x: -hit[x]):
        lines.append(f'{m}\t{hit[m]}\t' + ' | '.join(ex[m]))
    if only:
        lines += [f'{m}\t0\t(가게 이름에서 안 잡힘)' for m in sorted(only - set(hit))]
    out = arg('--out')
    if out: open(out, 'w', encoding='utf-8').write('\n'.join(lines) + '\n'); print('저장', out, len(lines))
    else: print('\n'.join(lines[:200]))

if __name__ == '__main__':
    main()
