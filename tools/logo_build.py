# -*- coding: utf-8 -*-
"""로고 만들기(2026-12-12): 앱 아이콘의 주황 원(고양이) + 글자. /usr/bin/python3 tools/logo_build.py → design/logo/
  logo_mark.png(원만, 투명 바탕 512) · logo_ko.png / logo_en.png(가로형, 투명 바탕) · *_white.png(흰 바탕) """
import os
from PIL import Image, ImageDraw, ImageFont
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/logo'); os.makedirs(OUT, exist_ok=True)
INK, ORANGE = (31, 41, 55, 255), (244, 128, 28, 255)
SD = '/System/Library/Fonts/AppleSDGothicNeo.ttc'


def font(size, want='Bold'):
    for i in range(12):
        try:
            f = ImageFont.truetype(SD, size, index=i)
        except Exception:
            break
        if f.getname()[1] == want:
            return f
    return ImageFont.truetype(SD, size, index=0)


def mark(size=512):
    im = Image.open(os.path.join(ROOT, 'design/icon/icon_a_1024.png')).convert('RGB')
    px = im.load(); xs, ys = [], []
    for y in range(0, im.height, 2):
        for x in range(0, im.width, 2):
            r, g, b = px[x, y]
            if r > 200 and 90 < g < 170 and b < 90:
                xs.append(x); ys.append(y)
    cx, cy = (min(xs) + max(xs)) / 2, (min(ys) + max(ys)) / 2
    rad = max(max(xs) - min(xs), max(ys) - min(ys)) / 2 + 2
    box = tuple(round(v) for v in (cx - rad, cy - rad, cx + rad, cy + rad))
    c = im.crop(box).convert('RGBA')
    big = Image.new('L', (c.width * 4, c.height * 4), 0)
    ImageDraw.Draw(big).ellipse((0, 0, big.width - 1, big.height - 1), fill=255)
    c.putalpha(big.resize(c.size, Image.LANCZOS))
    return c.resize((size, size), Image.LANCZOS)


def lockup(title, sub, name):
    H = 512; m = mark(H)
    ft = font(250 if sub else 290, 'Bold'); fs = font(96, 'Bold')
    d = ImageDraw.Draw(Image.new('RGBA', (10, 10)))
    tb = d.textbbox((0, 0), title, font=ft); sb = d.textbbox((0, 0), sub, font=fs) if sub else (0, 0, 0, 0)
    tw, th = tb[2] - tb[0], tb[3] - tb[1]; sw, sh = sb[2] - sb[0], sb[3] - sb[1]
    gap, pad = 70, 40
    W = pad + H + gap + max(tw, sw) + pad
    im = Image.new('RGBA', (W, H + pad * 2), (0, 0, 0, 0)); im.alpha_composite(m, (pad, pad))
    d = ImageDraw.Draw(im); x = pad + H + gap
    block = th + (34 + sh if sub else 0); y = pad + (H - block) // 2
    d.text((x - tb[0], y - tb[1]), title, font=ft, fill=INK)
    if sub:
        d.text((x - sb[0] + 6, y + th + 34 - sb[1]), sub, font=fs, fill=ORANGE)
    im.save(os.path.join(OUT, name + '.png'))
    w = Image.new('RGBA', im.size, (255, 255, 255, 255)); w.alpha_composite(im); w.convert('RGB').save(os.path.join(OUT, name + '_white.png'))
    print(name, im.size)


mark(512).save(os.path.join(OUT, 'logo_mark.png'))
lockup('혼술혼밥', '', 'logo_ko')
lockup('Honbap', 'Table for One', 'logo_en')
