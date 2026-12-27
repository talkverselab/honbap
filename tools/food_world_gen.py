# -*- coding: utf-8 -*-
"""세계 음식(tools/food_world.py, 35개 나라 315종)을 나라별로 Grok 2D 방에 3×3 시트로 요청(2026-12-20, 사용자 "최소한 로라학습은 만들어놓아야 하는데 나라별로").
/usr/bin/python3 tools/food_world_gen.py [시트번호…]   결과 design/grok/food_world/wNN.jpg + sheets.json(시트 → 음식 이름) + country.json(시트 → 나라)
한 시트에는 한 나라 음식만(나라별 로라 학습 세트로 바로 나눌 수 있게). 요청 사이 GROK_GAP 초(기본 45), 한도 문구면 멈춤(종료 3).
자르기 = FOOD_DIR=design/grok/food_world /usr/bin/python3 tools/food_kr_cut.py"""
import json, os, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/food_world')
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from food_kr_gen import STYLE, CHAT
from food_world import world_foods
A = '칸마다 한국 식당에서 실제로 나오는 1인분 한 그릇'
assert A in STYLE

def main():
    os.makedirs(OUT, exist_ok=True)
    mp = os.path.join(OUT, 'sheets.json'); cp = os.path.join(OUT, 'country.json')
    if os.path.exists(mp):
        meta = json.load(open(mp, encoding='utf-8')); ctry = json.load(open(cp, encoding='utf-8'))
    else:
        by = {}
        for c, n in world_foods(): by.setdefault(c, []).append(n)
        meta, ctry, k = {}, {}, 0
        for c, ns in by.items():
            for i in range(0, len(ns), 9):
                k += 1; meta['w%02d' % k] = ns[i:i + 9]; ctry['w%02d' % k] = c
        json.dump(meta, open(mp, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
        json.dump(ctry, open(cp, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    only = [int(x) for x in sys.argv[1:]]
    print(sum(len(v) for v in meta.values()), 'dishes', len(meta), 'sheets', flush=True)
    for key in sorted(meta):
        if only and int(key[1:]) not in only: continue
        dst = os.path.join(OUT, key + '.jpg')
        if os.path.exists(dst): continue
        rq = dst[:-4] + '.md'
        st = STYLE.replace(A, '칸마다 %s 현지 식당·노점에서 실제로 나오는 모습 그대로의 %s 음식 1인분 하나' % (ctry[key], ctry[key]))
        open(rq, 'w', encoding='utf-8').write(st + ' '.join('%s %s' % ('①②③④⑤⑥⑦⑧⑨'[k], n) for k, n in enumerate(meta[key])))
        time.sleep(int(os.environ.get('GROK_GAP', '45')))
        r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, '--chat', CHAT, '--wait', '180'], cwd=ROOT,
                           env=dict(os.environ, GROK_CDP_PORT='9251'), capture_output=True, text=True)
        print(key, 'exit', r.returncode, (r.stdout.strip().splitlines() or [''])[-1], flush=True)
        if r.returncode == 3:
            print('LIMIT — 멈춤'); return 3
    print('끝'); return 0

if __name__ == '__main__':
    sys.exit(main())
