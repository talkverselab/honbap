# -*- coding: utf-8 -*-
"""Grok 3×3 음식 시트를 음식별 정사각 그림으로 자른다(2026-12-15).
/usr/bin/python3 tools/food_kr_cut.py [kNN …]  →  design/grok/food_kr/cut/<이름>.jpg (흰 바탕, 1024)
칸 경계는 흰 여백 줄(가로·세로 밝기)로 찾고, 못 찾으면 3등분."""
import json, os, sys
from PIL import Image, ImageOps
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
D = os.path.join(ROOT, os.environ.get('FOOD_DIR', 'design/grok/food_kr'))

def gutters(prof, n, size):
    # prof: 줄마다 흰 비율. 1/3, 2/3 근처(±15%)에서 "가장 흰" 줄들이 이어진 가장 긴 구간의 가운데
    cuts = []
    for k in (1, 2):
        c = size * k // 3; w = size * 15 // 100
        lo, hi = c - w, c + w
        top = max(prof[lo:hi])
        thr = top - 0.01
        best, i = None, lo
        while i < hi:
            if prof[i] >= thr:
                j = i
                while j < hi and prof[j] >= thr: j += 1
                run = (j - i, -abs((i + j) // 2 - c), (i + j) // 2)
                if best is None or run > best: best = run
                i = j
            else:
                i += 1
        cuts.append(best[2])
    return [0] + cuts + [size]

def profile(g, axis):
    W, H = g.size; px = g.load()
    if axis == 0:
        return [sum(px[x, y] > 235 for y in range(0, H, 2)) / (H / 2) for x in range(W)]
    return [sum(px[x, y] > 235 for x in range(0, W, 2)) / (W / 2) for y in range(H)]

def cut(sheet, names):
    im = Image.open(os.path.join(D, sheet + '.jpg')).convert('RGB')
    g = im.convert('L'); W, H = im.size
    xs = gutters(profile(g, 0), 3, W); ys = gutters(profile(g, 1), 3, H)
    os.makedirs(os.path.join(D, 'cut'), exist_ok=True)
    for r in range(3):
        for c in range(3):
            k = r * 3 + c
            if k >= len(names): return
            cell = im.crop((xs[c], ys[r], xs[c + 1], ys[r + 1]))
            m = ImageOps.invert(cell.convert('L')).point(lambda v: 255 if v > 22 else 0)
            bb = m.getbbox() or (0, 0) + cell.size
            obj = cell.crop(bb); s = int(max(obj.size) * 1.12)
            out = Image.new('RGB', (s, s), 'white'); out.paste(obj, ((s - obj.width) // 2, (s - obj.height) // 2))
            out.resize((1024, 1024), Image.LANCZOS).save(os.path.join(D, 'cut', names[k] + '.jpg'), quality=92)

if __name__ == '__main__':
    meta = json.load(open(os.path.join(D, 'sheets.json'), encoding='utf-8'))
    for s in sys.argv[1:] or sorted(meta):
        if os.path.exists(os.path.join(D, s + '.jpg')):
            cut(s, meta[s]); print(s, 'ok')
