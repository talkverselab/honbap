# 그림 없는 음식 전부를 Grok 으로(2026-12-21 사용자 "그록 한도가 엄청 많다, 필요한 게 있으면 더 돌려라"). food_more_gen 과 같고 결과만 design/grok/food_rest.
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
import food_more_gen as g
g.OUT = os.path.join(ROOT, 'design/grok/food_rest')
if __name__ == '__main__': sys.exit(g.main())
