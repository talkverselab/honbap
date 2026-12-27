# 틀린 그림 다시(food_rest 검수 탈락분).
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
import food_more_gen as g
g.OUT = os.path.join(ROOT, 'design/grok/food_fix')
if __name__ == '__main__': sys.exit(g.main())
