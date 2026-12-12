# -*- coding: utf-8 -*-
"""혼밥 화풍 LoRA 학습 세트 만들기(2026-12-11, 사용자 "로라 학습 돌려서 비슷하게 나오는지 확인").

스타일 I 결과(design/grok/{cast,food,ux}) → 시트를 흰 여백 기준으로 한 컷씩 잘라(XY-cut)
흰 정사각 1024 로 맞추고 영어 설명문을 붙여 data/lora_set/ (metadata.jsonl, diffusers dreambooth 형식).
- 캐릭터 전신(body) 시트는 얼굴이 비어 있어 뺀다(빈 얼굴을 배우면 안 됨).
- 음식은 3×3 칸 → 이름·나라를 설명문에.
- 화면 그림은 통째로(scenes.json 의 장면).
실행: /usr/bin/python3 tools/lora_set.py [--preview]
"""
import json, os, sys
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
G = os.path.join(ROOT, 'design/grok')
OUT = os.path.join(ROOT, 'data/lora_set')
TOK = 'HONBAP8 style'
STYLE = ('painterly 2D illustration with rough visible brush strokes, angular faceted color planes, '
         'warm orange rim light and cool blue-violet shadows, sketchy ink outlines, plain white background')

CAT = {  # cast.json 의 털·차림을 영어로(설명문용)
    '01': 'a slim black-and-white tuxedo cat, a sleepy exam student in a clean grey hoodie with headphones around the neck',
    '02': 'a small orange tabby kitten, a freshman student with a big backpack and an oversized varsity jacket',
    '03': 'a slender elegant Russian Blue cat, a single office woman in her late thirties in a beige trench coat and thin scarf',
    '04': 'a slim Siamese cat with cream body and dark brown face, ears and paws, a successful professional in a navy suit and wristwatch',
    '05': 'a thin grey-brown mackerel tabby cat, a job seeker working part-time in a navy convenience-store vest over a white t-shirt',
    '06': 'a round chubby grey British Shorthair cat with glasses, a late-night developer in a navy sweatshirt and white sneakers',
    '07': 'a big fluffy brown Norwegian Forest cat, a middle-aged father in a short khaki jacket, brown trousers and a check scarf',
    '08': 'a small old white Turkish Angora cat with long fur, a grandmother in a knitted vest and flower-pattern scarf',
    '09': 'a muscular golden Bengal cat with dark spots, a traveler with a big backpack and a hat',
    '10': 'a grumpy stocky grey-brown Persian cat with a flat nose and long fur, a picky gourmet critic with a purple scarf',
    '11': 'a huge broad-shouldered brown tabby Maine Coon cat, a fitness lover in a sleeveless sports top and wristbands',
    '12': 'a slightly chubby white female cat with orange inner ears and nose, the mascot, in an orange apron or orange scarf',
}
KIND = {'face': 'head-and-shoulders portrait, {e}',
        'pose': 'full body, {e}',
        'outfit': 'full body standing, fashion outfit, {e}'}


def boxes(img, thr=238, gap=10, minpx=60):
    """흰 바탕 시트를 흰 띠 기준으로 재귀 분할(XY-cut). (x0,y0,x1,y1) 목록."""
    a = np.asarray(img.convert('L')) < thr
    res = []

    def runs(prof, lo):
        on = prof > 0
        out, s, white = [], None, 0
        for i, v in enumerate(on):
            if v:
                if s is None: s = i
                white = 0
            elif s is not None:
                white += 1
                if white >= gap:
                    out.append((lo + s, lo + i - white + 1)); s = None; white = 0
        if s is not None:
            out.append((lo + s, lo + len(on) - white))
        return out

    def cut(x0, y0, x1, y1, depth):
        sub = a[y0:y1, x0:x1]
        if sub.sum() == 0: return
        rr = runs(sub.sum(1), y0)
        cc = runs(sub.sum(0), x0)
        if depth > 6 or (len(rr) <= 1 and len(cc) <= 1):
            ys = [r for r in rr]; xs = [c for c in cc]
            bx = (xs[0][0], ys[0][0], xs[-1][1], ys[-1][1]) if xs and ys else (x0, y0, x1, y1)
            if bx[2] - bx[0] >= minpx and bx[3] - bx[1] >= minpx:
                res.append(bx)
            return
        if len(rr) > 1:
            for r0, r1 in rr: cut(x0, r0, x1, r1, depth + 1)
        else:
            for c0, c1 in cc: cut(c0, y0, c1, y1, depth + 1)

    cut(0, 0, a.shape[1], a.shape[0], 0)
    return res


def blobs(img, thr=238, sc=4, dil=3, minfrac=0.015):
    """덩어리(연결 성분) 기준 분할 — 겹쳐 선 포즈도 떨어져 있으면 나뉨. (x0,y0,x1,y1) 목록(원본 좌표)."""
    g = img.convert('L'); W, H = g.size
    a = np.asarray(g.resize((W // sc, H // sc))) < thr
    m = a.copy()
    for _ in range(dil):  # 팽창: 수염·꼬리 끊김 이어 붙이기
        n = m.copy(); n[1:] |= m[:-1]; n[:-1] |= m[1:]; n[:, 1:] |= m[:, :-1]; n[:, :-1] |= m[:, 1:]; m = n
    h, w = m.shape; lab = np.zeros((h, w), np.int32); out = []; cur = 0
    for y0 in range(h):
        for x0 in range(w):
            if m[y0, x0] and not lab[y0, x0]:
                cur += 1; st = [(y0, x0)]; lab[y0, x0] = cur; ys = []; xs = []
                while st:
                    y, x = st.pop(); ys.append(y); xs.append(x)
                    for yy, xx in ((y-1,x),(y+1,x),(y,x-1),(y,x+1)):
                        if 0 <= yy < h and 0 <= xx < w and m[yy, xx] and not lab[yy, xx]:
                            lab[yy, xx] = cur; st.append((yy, xx))
                if len(ys) > h * w * minfrac:
                    out.append((min(xs) * sc, min(ys) * sc, (max(xs) + 1) * sc, (max(ys) + 1) * sc))
    out.sort(key=lambda b: (b[1] // (H // 4), b[0]))
    return out


def square(img, box=None, size=1024, pad=0.08):
    if box: img = img.crop(box)
    w, h = img.size
    s = int(max(w, h) * (1 + 2 * pad))
    bg = Image.new('RGB', (s, s), 'white')
    bg.paste(img.convert('RGB'), ((s - w) // 2, (s - h) // 2))
    return bg.resize((size, size), Image.LANCZOS)


def main():
    os.makedirs(OUT, exist_ok=True)
    rows, skipped = [], []
    eyes = {c['id']: c for c in json.load(open(os.path.join(ROOT, 'tools/cast.json'), encoding='utf-8'))}
    # 캐릭터
    for cid, desc in CAT.items():
        for kind, tmpl in KIND.items():
            f = os.path.join(G, 'cast', f'{cid}_{kind}.jpg')
            if not os.path.exists(f):
                skipped.append(f); continue
            im = Image.open(f)
            bs = max(blobs(im), boxes(im), key=lambda L: len([b for b in L if (b[2]-b[0])*(b[3]-b[1]) > im.size[0]*im.size[1]*0.02]))
            area = im.size[0] * im.size[1]
            bs = [b for b in bs if (b[2] - b[0]) * (b[3] - b[1]) > area * 0.02]
            # 덜 잘린 띠(여러 컷이 붙은 것)는 뺀다: 얼굴은 정사각 근처, 전신은 세로로 긴 것만
            ok = (lambda r: 0.6 < r < 1.6) if kind == 'face' else (lambda r: r < 1.25)
            bs = [b for b in bs if ok((b[2] - b[0]) / max(1, b[3] - b[1]))]
            for k, b in enumerate(bs):
                name = f'c{cid}_{kind}_{k}.jpg'
                square(im, b).save(os.path.join(OUT, name), quality=95)
                rows.append({'file_name': name, 'text': f'{TOK}, {tmpl.format(e=desc)}. {STYLE}.'})
    # 음식(3×3) — 칸은 균등 분할(이름 순서와 맞추기 위해)
    sheets = json.load(open(os.path.join(G, 'food/sheets.json'), encoding='utf-8'))
    for i, items in enumerate(sheets, 1):
        f = os.path.join(G, 'food', f'sheet_{i:02d}.jpg')
        if not os.path.exists(f):
            skipped.append(f); continue
        im = Image.open(f); W, H = im.size
        for k, it in enumerate(items):
            r, c = divmod(k, 3)
            cell = (c * W // 3, r * H // 3, (c + 1) * W // 3, (r + 1) * H // 3)
            sub = im.crop(cell)
            bb = boxes(sub, gap=30)
            if bb:
                x0 = min(b[0] for b in bb); y0 = min(b[1] for b in bb)
                x1 = max(b[2] for b in bb); y1 = max(b[3] for b in bb)
                sub = sub.crop((x0, y0, x1, y1))
            name = f'f{i:02d}_{k}.jpg'
            square(sub).save(os.path.join(OUT, name), quality=95)
            rows.append({'file_name': name, 'text': f"{TOK}, a dish of {it['name']} ({it['country']} food), seen slightly from above, no cat. {STYLE}."})
    # 화면 그림
    scenes = json.load(open(os.path.join(G, 'ux/scenes.json'), encoding='utf-8'))
    for s in scenes:
        f = os.path.join(G, 'ux', s['id'] + '.jpg')
        if not os.path.exists(f):
            skipped.append(f); continue
        who = '; '.join(CAT[i] for i in s['cast'])
        name = f"u_{s['id']}.jpg"
        square(Image.open(f), pad=0.03).save(os.path.join(OUT, name), quality=95)
        rows.append({'file_name': name, 'text': f"{TOK}, app illustration: {who}. Scene: {s['scene']}. {STYLE}."})
    with open(os.path.join(OUT, 'metadata.jsonl'), 'w', encoding='utf-8') as fp:
        for r in rows: fp.write(json.dumps(r, ensure_ascii=False) + '\n')
    print(len(rows), 'images', '| skipped', len(skipped), *skipped, sep='\n' if skipped else ' ')


if __name__ == '__main__':
    main()
