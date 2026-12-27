# -*- coding: utf-8 -*-
"""클레인이 잘 못 그리는 음식(내장·지역 특산·떡/과자 모양·술병·세계 음식)만 Grok 에 3×3 시트로(2026-12-21 사용자 "그록에게 맡길건 바로 맡겨").
목록 = foods/desc/i18n/grok_hard.txt(한 줄 한 이름). 나머지 그림 없는 음식은 클레인(GB10) 몫.
/usr/bin/python3 tools/food_hard_gen.py [시트번호…]  결과 design/grok/food_hard/mNN.jpg — 자르기·올리기는 food_more 와 같음."""
import os, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import food_more_gen as g
g.OUT = os.path.join(ROOT, 'design/grok/food_hard')
_all = g.dishes
def hard():
    want = [l.strip() for l in open(os.path.join(ROOT, 'foods/desc/i18n/grok_hard.txt'), encoding='utf-8') if l.strip() and not l.startswith('#')]
    have = dict(_all())
    return [(n, have[n]) for n in want if n in have]
g.dishes = hard
if __name__ == '__main__':
    sys.exit(g.main())
