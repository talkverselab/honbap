# -*- coding: utf-8 -*-
"""음식 그림 시트를 Grok 2D 방에 요청(9개씩 3×3). /usr/bin/python3 tools/food_gen.py [시트번호…]
결과 design/grok/food/sheet_NN.jpg + sheets.json(시트별 음식 이름). 캐릭터 작업(cast_gen)이 끝난 뒤에 시작, LIMIT 면 멈춤. 자르기 = tools/food_cut.py"""
import json, os, subprocess, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from foods import all_foods
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/food')
CHAT = 'b1995029-5959-4e4b-82ad-3859b7f903f8'

def others():
    r = subprocess.run("ps -eo command | grep -E '[t]ools/(grok_req|cast_gen)\\.py' | wc -l", shell=True, capture_output=True, text=True)
    return int(r.stdout.strip() or 0)

def main():
    os.makedirs(OUT, exist_ok=True)
    foods = all_foods()
    sheets = [foods[i:i + 9] for i in range(0, len(foods), 9)]
    json.dump([[{'country': c, 'name': n} for c, n in sh] for sh in sheets], open(os.path.join(OUT, 'sheets.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    only = [int(x) for x in sys.argv[1:]]
    while others():
        time.sleep(10)
    for i, sh in enumerate(sheets, 1):
        if only and i not in only:
            continue
        dst = os.path.join(OUT, 'sheet_%02d.jpg' % i)
        if os.path.exists(dst):
            continue
        names = ' '.join('%s %s[%s]' % ('①②③④⑤⑥⑦⑧⑨'[k], n, c) for k, (c, n) in enumerate(sh))
        text = ('음식 그림 시트 한 장(정사각형): 캐릭터와 같은 스타일 I(G 스타일에 아케인 느낌 한 단계 더: 거친 붓 자국 손그림 질감·칼로 자른 듯 각진 색면·한쪽 주황 림 라이트와 반대쪽 청보라 그림자·군데군데 거친 잉크 윤곽선·흰 바탕), 음식은 따뜻한 색. '
                '흰 바탕에 3×3 같은 크기 칸, 칸 사이 흰 여백 넉넉히, 칸 선·글자·숫자·고양이 없음. '
                '칸마다 음식 하나를 그릇·접시째 살짝 위에서 본 각도로 가운데에, 현지에서 나오는 실제 모습대로([ ] 안은 나라). 왼쪽 위부터 차례로: ' + names)
        rq = dst[:-4] + '.md'
        open(rq, 'w', encoding='utf-8').write(text)
        time.sleep(int(os.environ.get('GROK_GAP', '120')))  # 천천히 요청(사용자 2026-12-10)
        r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, '--chat', CHAT, '--wait', '180'], cwd=ROOT, env=dict(os.environ, GROK_CDP_PORT='9251'), capture_output=True, text=True)
        print(i, 'exit', r.returncode, (r.stdout.strip().splitlines() or [''])[-1], flush=True)
        if r.returncode == 3:
            print('LIMIT — 멈춤'); return 3
    print('끝'); return 0

if __name__ == '__main__':
    sys.exit(main())
