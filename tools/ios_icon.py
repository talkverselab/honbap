"""iOS 18+ 앱 아이콘 세트(기본·다크·틴티드) 생성 — 2026-11-02, 언어앱(`~/talkverse/branding/make_icon.py`) 방식을 혼밥 아이콘에 맞춤.

기본 = design/icon/icon_a_1024.png(흰 바탕 + 주황 원 + 하얀 고양이) 그대로.
다크 = 바탕만 따뜻한 어두운 색으로 바꾸고 아래에서 올라오는 주황 빛 + 원 뒤 은은한 네온, 원과 고양이는 그대로.
틴티드 = 시스템이 밝기에 색을 입히므로 회색조: 검정 바탕 + 밝기 얼룩 2개 + 원 뒤 흰 빛, 원 안은 회색조.
세 장 다 1024 정사각·불투명 RGB, 둥근 모서리 없음(시스템이 깎음). 작은 크기는 Xcode 가 만든다. 안드로이드는 손대지 않는다.

  /usr/bin/python3 tools/ios_icon.py            # ios/Runner/Assets.xcassets/AppIcon.appiconset 덮어씀
  /usr/bin/python3 tools/ios_icon.py --preview design/icon/ios_compare.png
"""
import json
import sys
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "design/icon/icon_a_1024.png"
IOS = ROOT / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
M = 1024
CENTER, RADIUS = 511.5, 439.0  # 원 테두리 실측(72~950)


def circle_mask(shrink=1.5, blur=0.0):
    big = Image.new("L", (M * 4, M * 4), 0)
    r = (RADIUS - shrink) * 4
    c = (CENTER + 0.5) * 4
    ImageDraw.Draw(big).ellipse((c - r, c - r, c + r, c + r), fill=255)
    m = big.resize((M, M), Image.LANCZOS)
    return m.filter(ImageFilter.GaussianBlur(M * blur)) if blur else m


def blobs(base, spec, blur=0.09):
    """base 색 바탕에 (가로 반경, 세로 반경, 중심 x, 중심 y, 색, 세기) 빛 덩어리를 번지게 깐다."""
    im = Image.new("RGB", (M, M), base)
    g = ImageChops.invert(Image.radial_gradient("L"))
    for rx, ry, cx, cy, col, a in spec:
        w, h = int(M * rx * 2), int(M * ry * 2)
        mask = g.resize((w, h), Image.BICUBIC).point(lambda v, a=a: int(v * a))
        layer = Image.new("L", (M, M), 0)
        layer.paste(mask, (int(M * cx - w / 2), int(M * cy - h / 2)))
        im.paste(Image.new("RGB", (M, M), col), (0, 0), layer)
    return im.filter(ImageFilter.GaussianBlur(M * blur))


def glow(im, color, radius=0.05, strength=0.6):
    """원 뒤 은은한 빛."""
    m = circle_mask(shrink=-6).filter(ImageFilter.GaussianBlur(M * radius)).point(lambda v: int(v * strength))
    im.paste(Image.new("RGB", (M, M), color), (0, 0), m)


def base():
    return Image.open(SRC).convert("RGB").resize((M, M), Image.LANCZOS)


def dark():
    bg = blobs((30, 20, 16), [
        (0.75, 0.45, 0.50, 1.05, (232, 131, 58), 0.70),   # 아래 주황
        (0.50, 0.50, 0.08, 0.05, (120, 60, 40), 0.55),    # 왼쪽 위 갈색빛
        (0.40, 0.40, 0.95, 0.10, (255, 190, 150), 0.30),  # 오른쪽 위 복숭아
    ], blur=0.08)
    glow(bg, (255, 160, 90), radius=0.05, strength=0.75)
    bg.paste(base(), (0, 0), circle_mask())
    return bg


def tinted():
    bg = blobs((0, 0, 0), [
        (0.60, 0.60, 0.85, 0.20, (70, 70, 70), 1.0),
        (0.60, 0.55, 0.15, 0.95, (45, 45, 45), 1.0),
    ])
    glow(bg, (255, 255, 255), strength=0.30)
    bg.paste(base().convert("L").convert("RGB"), (0, 0), circle_mask())
    return bg.convert("L").convert("RGB")


def write_ios():
    for p in IOS.glob("*.png"):
        p.unlink()
    base().save(IOS / "AppIcon-1024.png")
    dark().save(IOS / "AppIcon-1024-dark.png")
    tinted().save(IOS / "AppIcon-1024-tinted.png")
    img = lambda f, v=None: {**({"appearances": [{"appearance": "luminosity", "value": v}]} if v else {}),
                             "filename": f, "idiom": "universal", "platform": "ios", "size": "1024x1024"}
    (IOS / "Contents.json").write_text(json.dumps({"images": [
        img("AppIcon-1024.png"), img("AppIcon-1024-dark.png", "dark"), img("AppIcon-1024-tinted.png", "tinted")],
        "info": {"author": "xcode", "version": 1}}, indent=2) + "\n", encoding="utf-8")
    print("wrote", IOS)


def preview(out):
    tiles = [base(), dark(), tinted()]
    s = 300
    im = Image.new("RGB", (s * 3 + 40, s + 20), (128, 128, 128))
    for i, t in enumerate(tiles):
        im.paste(t.resize((s, s), Image.LANCZOS), (10 + i * (s + 10), 10))
    im.save(out)
    print("wrote", out)


if __name__ == "__main__":
    if "--preview" in sys.argv:
        preview(sys.argv[sys.argv.index("--preview") + 1])
    else:
        write_ios()
