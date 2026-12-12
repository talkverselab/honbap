# -*- coding: utf-8 -*-
"""혼술혼밥 12 캐릭터 시트를 Grok 2D 방에 차례로 요청(2026-12-10). 캐릭터당 4장: body(전신, 얼굴 비움) · face(얼굴 6종) · pose(포즈 5) · outfit(옷 6벌).
  /usr/bin/python3 tools/cast_gen.py            # 없는 것만 이어서. 한도(LIMIT)면 멈춤.
결과 design/grok/cast/<id>_<kind>.jpg"""
import json, os, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/cast')
CHAT = 'b1995029-5959-4e4b-82ad-3859b7f903f8'
BASE = '스타일 I(G 스타일에 아케인 느낌 한 단계 더: 거친 붓 자국 손그림 질감·칼로 자른 듯 각진 색면·한쪽 주황 림 라이트와 반대쪽 청보라 그림자·군데군데 거친 잉크 윤곽선·흰 바탕), 글자 없음, 특정 작품 캐릭터 따라 하지 말 것. 음식점 앱 캐릭터라 털·옷은 모두 깨끗하고 단정하게(얼룩·해진 곳·지저분함 없음).'

def req(c, kind):
    who = f"캐릭터 {c['id']} {c['role']}: {c['cat']}. 차림 {c['wear']}."
    if kind == 'body':
        return (f"{who}\n전신 시트 한 장: 정면 / 반측면 / 뒷모습 3자세로 서 있는 전신. "
                f"얼굴은 비워 둘 것 — 눈·코·입을 그리지 않고 털 색만 칠한 빈 얼굴(나중에 얼굴을 따로 붙임). 귀·수염·몸·옷은 그대로. {BASE}")
    if kind == 'face':
        return (f"{who} 눈 {c['eyes']}.\n얼굴 시트 한 장: 얼굴·어깨 위주 6칸 — 기본 / 맛있어서 행복 / 놀람 / 시무룩 / 술 한잔해서 볼 빨갛게 / 이 캐릭터다운 대표 표정. "
                f"성격이 눈에서 드러나게. {BASE}")
    if kind == 'outfit':
        return (f"캐릭터 {c['id']} {c['role']}: {c['cat']}. 눈 {c['eyes']}.\n옷 시트 한 장: 같은 캐릭터가 옷만 바꿔 입고 서 있는 전신 6벌 — "
                f"평소 차림({c['wear']}) / 외출·출근 차림 / 여름옷 / 겨울 외투와 목도리 / 집에서 입는 편한 옷 / 특별한 날 차려입은 옷. 이 캐릭터의 직업·성격에 어울리게. {BASE}")
    return (f"{who} 눈 {c['eyes']}. 소품 {c['props']}.\n포즈 시트 한 장: 전신 5포즈 — {c['poses']}. {BASE}")

def busy():
    r = subprocess.run("ps -eo command | grep '[t]ools/grok_req.py' | grep -v cast_gen | wc -l", shell=True, capture_output=True, text=True)
    return int(r.stdout.strip() or 0) > 0

def main():
    os.makedirs(OUT, exist_ok=True)
    cast = json.load(open(os.path.join(ROOT, 'tools/cast.json'), encoding='utf-8'))
    only = sys.argv[1:]
    while busy():
        time.sleep(5)
    for c in cast:
        if only and c['id'] not in only:
            continue
        for kind in ('body', 'face', 'pose', 'outfit'):
            dst = os.path.join(OUT, f"{c['id']}_{kind}.jpg")
            if os.path.exists(dst):
                continue
            rq = os.path.join(OUT, f"{c['id']}_{kind}.md")
            open(rq, 'w', encoding='utf-8').write(req(c, kind))
            env = dict(os.environ, GROK_CDP_PORT='9251')
            time.sleep(int(os.environ.get('GROK_GAP', '120')))  # 천천히 요청(사용자 2026-12-10)
            r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, '/Users/talkverse/honbap/design/grok/c2d/c2d_i.jpg', '--chat', CHAT, '--wait', '180'], cwd=ROOT, env=env, capture_output=True, text=True)
            print(c['id'], kind, 'exit', r.returncode, (r.stdout.strip().splitlines() or [''])[-1], flush=True)
            extra = dst[:-4] + '_2.jpg'
            if os.path.exists(extra):
                os.remove(extra)
            if r.returncode == 3:
                print('LIMIT — 멈춤'); return 3
    print('끝'); return 0

if __name__ == '__main__':
    sys.exit(main())
