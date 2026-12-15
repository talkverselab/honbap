# -*- coding: utf-8 -*-
"""한국 음식 499종을 Grok 2D 방에 3×3 시트로 요청(2026-12-15, 로라 추가 학습용 + 앱 그림 후보).
/usr/bin/python3 tools/food_kr_gen.py [시트번호…]   결과 design/grok/food_kr/kNN.jpg + sheets.json
- 같은 음식 묶음(foods/desc/groups.jsonl 의 same)은 하나만, 음료·술·재료도 포함.
- 시험 40종(data/lora_eval/food_look/look_prompts.json)을 먼저, 나머지는 CSV 순서.
- 요청마다 GROK_GAP 초(기본 120) 쉼, 한도 문구면 멈춤(종료 3). 이미 있는 시트는 건너뜀."""
import csv, json, os, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/food_kr')
CHAT = 'b1995029-5959-4e4b-82ad-3859b7f903f8'
STYLE = ('음식 그림 시트 한 장(정사각형): 지금까지와 같은 스타일 I(거친 붓 자국·각진 색면·주황 림 라이트/청보라 그림자·거친 잉크 윤곽·흰 바탕), 음식은 따뜻한 색. '
         '흰 바탕에 3×3 같은 크기 칸, 칸 사이 흰 여백 넉넉히, 칸 선·글자·숫자·고양이·사람·숟가락·젓가락 없음. '
         '칸마다 한국 식당에서 실제로 나오는 1인분 한 그릇(음료·술은 병이나 잔 하나)을 살짝 위에서 본 각도로 가운데에, 반찬 없이. 왼쪽 위부터 차례로: ')
DONE_K01 = ['순두부찌개', '탕수육', '수제비', '닭갈비', '족발', '떡볶이', '호떡', '감자탕', '군만두']

def dishes():
    rows = list(csv.DictReader(open(os.path.join(ROOT, 'foods/foods_common_500.csv'), encoding='utf-8-sig')))
    skip = set()
    for l in open(os.path.join(ROOT, 'foods/desc/groups.jsonl'), encoding='utf-8'):
        g = json.loads(l); skip.update(g.get('same') or [])
    names = [r['대표 이름'] for r in rows if r['대표 이름'] not in skip]
    first = [p['name'] for p in json.load(open(os.path.join(ROOT, 'data/lora_eval/food_look/look_prompts.json'), encoding='utf-8'))]
    order = [n for n in first if n in names] + [n for n in names if n not in first]
    return [n for n in order if n not in DONE_K01 and n != '만두']

def main():
    os.makedirs(OUT, exist_ok=True)
    ns = dishes()
    sheets = [ns[i:i + 9] for i in range(0, len(ns), 9)]
    meta = {'k01': DONE_K01}
    for i, sh in enumerate(sheets, 2):
        meta['k%02d' % i] = sh
    json.dump(meta, open(os.path.join(OUT, 'sheets.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
    only = [int(x) for x in sys.argv[1:]]
    print(len(ns), 'dishes', len(sheets), 'sheets', flush=True)
    for i, sh in enumerate(sheets, 2):
        if only and i not in only:
            continue
        dst = os.path.join(OUT, 'k%02d.jpg' % i)
        if os.path.exists(dst):
            continue
        rq = dst[:-4] + '.md'
        open(rq, 'w', encoding='utf-8').write(STYLE + ' '.join('%s %s' % ('①②③④⑤⑥⑦⑧⑨'[k], n) for k, n in enumerate(sh)))
        time.sleep(int(os.environ.get('GROK_GAP', '120')))
        r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, '--chat', CHAT, '--wait', '180'], cwd=ROOT,
                           env=dict(os.environ, GROK_CDP_PORT='9251'), capture_output=True, text=True)
        print(i, 'exit', r.returncode, (r.stdout.strip().splitlines() or [''])[-1], flush=True)
        if r.returncode == 3:
            print('LIMIT — 멈춤'); return 3
    print('끝'); return 0

if __name__ == '__main__':
    sys.exit(main())
