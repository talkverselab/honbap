# -*- coding: utf-8 -*-
"""LoRA 보강용 장면 그림(2026-12-12): 캐릭터 한 명이 밥·술을 먹는 한 장짜리 장면 12명 × 5 = 60장을 스타일 I 로 Grok 에 요청.
첫 LoRA(시트 조각 위주 291장)가 장면 그림에서 붓 터치가 약하게 나와, 장면 자료를 늘린다. ux_gen 의 요청 방식을 그대로 씀.
  /usr/bin/python3 tools/scene_gen.py   # 없는 것만, 결과 design/grok/scene/sNN_k.jpg + scenes.json"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ux_gen
POOL = [
 ('1:1', '1인 카운터석에 앉아 라면을 후루룩 먹는다, 행복한 얼굴'),
 ('1:1', '뚝배기 국밥을 숟가락으로 떠서 후후 분다, 김이 오른다'),
 ('16:9', '작은 술집 바 자리에서 혼자 잔을 들어 올린다, 앞에 안주 한 접시'),
 ('1:1', '편의점 창가 자리에서 삼각김밥과 컵라면을 먹는다'),
 ('1:1', '젓가락으로 초밥 한 점을 집어 들고 감탄한다, 상반신'),
 ('16:9', '분식집 탁자에서 떡볶이와 김밥을 앞에 두고 혼자 맛있게 먹는다'),
 ('1:1', '1인 화로 앞에서 집게로 고기를 굽는다, 전신'),
 ('1:1', '카페 구석 자리에서 커피와 조각 케이크를 먹으며 쉰다'),
 ('1:1', '식당 메뉴판을 들고 뭘 먹을지 고민한다, 전신(메뉴판 글자는 안 보이게)'),
 ('1:1', '다 비운 그릇 앞에서 배를 두드리며 만족해한다, 상반신'),
]
S = []
for n in range(1, 13):
    for k in range(5):
        ratio, scene = POOL[(n + 2 * k) % 10]
        S.append((f's{n:02d}_{k + 1}', ratio, '혼밥·혼술 장면', [f'{n:02d}'], scene))
ux_gen.SCENES = S
ux_gen.OUT = os.path.join(ux_gen.ROOT, 'design/grok/scene')
if __name__ == '__main__':
    sys.exit(ux_gen.main())
