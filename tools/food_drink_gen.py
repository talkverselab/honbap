# -*- coding: utf-8 -*-
"""술 묶음(foods/desc/i18n/e_drinks.jsonl: 하이볼·전통주·사케, 2026-12-20 사용자 "하이볼 전통주 사케까지 만들어")을 Grok 2D 방에 3×3 시트로 요청.
/usr/bin/python3 tools/food_drink_gen.py [시트번호…]   결과 design/grok/food_drink/mNN.jpg + sheets.json
food_kr_gen.py 와 같은 요청문 + 술 그리는 법(상표 글자 없음). 이름마다 영어 풀이를 괄호로 붙인다. 요청 사이 GROK_GAP 초(기본 45), 한도 문구면 멈춤(종료 3).
자르기 = FOOD_DIR=design/grok/food_drink /usr/bin/python3 tools/food_kr_cut.py, 올리기 = tools/food_more_push.py"""
import json, os, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/food_drink')
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from food_kr_gen import STYLE, CHAT

NOTE = '이번 시트는 술입니다. 칸마다 그 술의 병(또는 도쿠리·주전자)과 따라 놓은 잔 하나를 그려 주세요. 하이볼·사와는 얼음이 든 긴 잔만. 병 라벨에는 글자·로고를 넣지 말고 색 띠만. '

def dishes():
    return [(j['name'], (j.get('gloss_en') or '').strip()) for j in (json.loads(l) for l in open(os.path.join(ROOT, 'foods/desc/i18n/e_drinks.jsonl'), encoding='utf-8'))]

def main():
    os.makedirs(OUT, exist_ok=True)
    mp = os.path.join(OUT, 'sheets.json')
    if os.path.exists(mp):   # 한 번 정한 시트 구성은 바꾸지 않는다(다시 돌려도 번호·이름이 그대로)
        meta = json.load(open(mp, encoding='utf-8')); gl = json.load(open(os.path.join(OUT, 'gloss.json'), encoding='utf-8'))
    else:
        ns = dishes(); gl = dict(ns)
        meta = {'m%02d' % (i // 9 + 1): [n for n, _ in ns[i:i + 9]] for i in range(0, len(ns), 9)}
        json.dump(meta, open(mp, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
        json.dump(gl, open(os.path.join(OUT, 'gloss.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    only = [int(x) for x in sys.argv[1:]]
    print(sum(len(v) for v in meta.values()), 'dishes', len(meta), 'sheets', flush=True)
    for key in sorted(meta):
        i = int(key[1:])
        if only and i not in only: continue
        dst = os.path.join(OUT, key + '.jpg')
        if os.path.exists(dst): continue
        rq = dst[:-4] + '.md'
        open(rq, 'w', encoding='utf-8').write(STYLE + NOTE + ' '.join('%s %s%s' % ('①②③④⑤⑥⑦⑧⑨'[k], n, '(%s)' % gl[n] if gl.get(n) else '') for k, n in enumerate(meta[key])))
        time.sleep(int(os.environ.get('GROK_GAP', '45')))
        r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, '--chat', CHAT, '--wait', '180'], cwd=ROOT,
                           env=dict(os.environ, GROK_CDP_PORT='9251'), capture_output=True, text=True)
        print(key, 'exit', r.returncode, (r.stdout.strip().splitlines() or [''])[-1], flush=True)
        if r.returncode == 3:
            print('LIMIT — 멈춤'); return 3
    print('끝'); return 0

if __name__ == '__main__':
    sys.exit(main())
