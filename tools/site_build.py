# -*- coding: utf-8 -*-
"""honbob.app(옛 honbob.talkverse.uk 도 같이) 홈페이지 생성(2026-12-10). /usr/bin/python3 tools/site_build.py → site/public/ , 배포 cd site && npx wrangler deploy
캐릭터 = tools/cast.json + design/grok/cast/<id>_{body,face,pose}.jpg(있는 것만, 없으면 '그리는 중')."""
import html, json, os
from PIL import Image
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PUB = os.path.join(ROOT, 'site/public'); IMG = os.path.join(PUB, 'img')
os.makedirs(IMG, exist_ok=True)

def put(src, name, w=1100, q=80):
    if not os.path.exists(src):
        return None
    dst = os.path.join(IMG, name)
    if not os.path.exists(dst) or os.path.getmtime(dst) < os.path.getmtime(src):
        im = Image.open(src).convert('RGB')
        if im.width > w:
            im = im.resize((w, round(im.height * w / im.width)), Image.LANCZOS)
        im.save(dst, quality=q, optimize=True)
    return '/img/' + name

e = html.escape
cast = json.load(open(os.path.join(ROOT, 'tools/cast.json'), encoding='utf-8'))
icon = put(os.path.join(ROOT, 'design/icon/icon_a_1024.png'), 'icon.jpg', 512, 88)
hero = put(os.path.join(ROOT, 'design/grok/ux/u01.jpg'), 'hero.jpg', 1400)
KIND = [('body', '전신', '얼굴은 비워 둔 몸 그림'), ('face', '얼굴', '여러 표정'), ('pose', '포즈', '이 친구의 하루'), ('outfit', '옷', '옷 여섯 벌')]

cards, nav = [], []
for c in cast:
    figs = []
    for k, label, alt in KIND:
        p = put(os.path.join(ROOT, f"design/grok/cast/{c['id']}_{k}.jpg"), f"{c['id']}_{k}.jpg")
        if p:
            figs.append(f'<figure><a href="{p}"><img loading="lazy" src="{p}" alt="{e(c["name"])} {label} — {alt}"></a><figcaption>{label}</figcaption></figure>')
        else:
            figs.append(f'<figure class="wait"><div>그리는 중</div><figcaption>{label}</figcaption></figure>')
    nav.append(f'<a href="#c{c["id"]}">{e(c["name"])}</a>')
    cards.append(f'''<article class="char" id="c{c["id"]}">
  <header><span class="no">{c["id"]}</span><div><h3>{e(c["name"])}</h3><p class="role">{e(c["role"])}</p></div></header>
  <blockquote>“{e(c["line"])}”</blockquote>
  <dl><dt>어떤 고양이</dt><dd>{e(c["cat"])}</dd><dt>눈</dt><dd>{e(c["eyes"])}</dd><dt>차림</dt><dd>{e(c["wear"])}</dd><dt>혼밥·혼술 취향</dt><dd>{e(c["taste"])}</dd></dl>
  <div class="figs">{"".join(figs)}</div>
</article>''')

page = f'''<!doctype html>
<html lang="ko"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>혼술혼밥 — 혼자여도 똑같은 손님</title>
<meta name="description" content="1인 손님이 편하게 갈 수 있는 가게를 지도에서 찾는 앱, 혼술혼밥. 열두 마리 고양이가 안내합니다.">
<meta property="og:title" content="혼술혼밥 — 혼자여도 똑같은 손님"><meta property="og:image" content="https://honbob.app{icon}">
<link rel="icon" href="{icon}">
<style>
:root{{--bg:#F5F6F8;--card:#fff;--ink:#1F2937;--sub:#6B7280;--line:#E5E7EB;--pt:#F4801C;--pt-d:#C96208}}
*{{box-sizing:border-box}}html{{scroll-behavior:smooth}}
body{{margin:0;background:var(--bg);color:var(--ink);font:16px/1.65 -apple-system,BlinkMacSystemFont,"Apple SD Gothic Neo","Pretendard","Noto Sans KR","Malgun Gothic",sans-serif;word-break:keep-all}}
a{{color:inherit}}img{{max-width:100%;display:block}}
.wrap{{max-width:1080px;margin:0 auto;padding:0 20px}}
.top{{position:sticky;top:0;z-index:5;background:rgba(245,246,248,.92);backdrop-filter:blur(8px);border-bottom:1px solid var(--line)}}
.top .wrap{{display:flex;align-items:center;gap:12px;height:56px}}
.top img{{width:32px;height:32px;border-radius:8px}}.top b{{font-size:17px}}
.top nav{{margin-left:auto;display:flex;gap:18px;font-size:14px;color:var(--sub)}}.top nav a{{text-decoration:none}}.top nav a:hover{{color:var(--pt-d)}}
.hero{{padding:56px 0 40px}}.hero .wrap{{display:grid;grid-template-columns:1fr 1fr;gap:36px;align-items:center}}
.hero h1{{font-size:clamp(30px,5vw,46px);line-height:1.25;margin:0 0 14px;letter-spacing:-.02em}}.hero h1 em{{font-style:normal;color:var(--pt)}}
.hero p{{color:var(--sub);font-size:17px;margin:0 0 22px}}
.badge{{display:inline-block;background:#fff;border:1px solid var(--line);border-radius:999px;padding:8px 16px;font-size:14px;color:var(--sub)}}
.badge b{{color:var(--pt-d)}}
.hero img{{border-radius:20px;background:#fff;border:1px solid var(--line)}}
section{{padding:44px 0}}h2{{font-size:26px;margin:0 0 6px;letter-spacing:-.01em}}.lead{{color:var(--sub);margin:0 0 24px}}
.grid3{{display:grid;grid-template-columns:repeat(3,1fr);gap:14px}}
.box{{background:var(--card);border:1px solid var(--line);border-radius:16px;padding:20px}}
.box .n{{display:inline-grid;place-items:center;width:28px;height:28px;border-radius:50%;background:var(--pt);color:#fff;font-weight:700;font-size:14px;margin-bottom:10px}}
.box h3{{margin:0 0 6px;font-size:17px}}.box p{{margin:0;color:var(--sub);font-size:15px}}
.thumbs{{display:grid;grid-template-columns:repeat(4,1fr);gap:10px}}
.thumbs div{{background:#fff;border:1px solid var(--line);border-radius:14px;padding:14px;text-align:center}}
.thumbs b{{display:block;font-size:22px}}.thumbs span{{font-size:13px;color:var(--sub)}}
.chips{{display:flex;flex-wrap:wrap;gap:8px;margin-bottom:22px}}
.chips a{{background:#fff;border:1px solid var(--line);border-radius:999px;padding:6px 14px;font-size:14px;text-decoration:none}}.chips a:hover{{border-color:var(--pt);color:var(--pt-d)}}
.char{{background:var(--card);border:1px solid var(--line);border-radius:20px;padding:24px;margin-bottom:18px;scroll-margin-top:72px}}
.char header{{display:flex;align-items:center;gap:14px}}
.no{{display:grid;place-items:center;width:44px;height:44px;border-radius:12px;background:#FDF1E7;color:var(--pt-d);font-weight:800}}
.char h3{{margin:0;font-size:22px}}.role{{margin:0;color:var(--sub);font-size:14px}}
blockquote{{margin:16px 0;padding:12px 16px;background:#FDF1E7;border-radius:12px;font-weight:600}}
dl{{display:grid;grid-template-columns:110px 1fr;gap:6px 14px;margin:0 0 18px;font-size:15px}}dt{{color:var(--sub)}}dd{{margin:0}}
.figs{{display:grid;grid-template-columns:repeat(4,1fr);gap:12px}}
figure{{margin:0}}figure img,figure.wait div{{width:100%;aspect-ratio:1;object-fit:cover;border-radius:14px;border:1px solid var(--line);background:#fff}}
figure.wait div{{display:grid;place-items:center;color:#9CA3AF;font-size:14px;background:repeating-linear-gradient(45deg,#fff,#fff 10px,#FAFAFB 10px,#FAFAFB 20px)}}
figcaption{{font-size:13px;color:var(--sub);text-align:center;margin-top:6px}}
footer{{border-top:1px solid var(--line);padding:28px 0 48px;color:var(--sub);font-size:13px}}
@media(max-width:760px){{.hero .wrap{{grid-template-columns:1fr}}.grid3{{grid-template-columns:1fr}}.thumbs{{grid-template-columns:repeat(2,1fr)}}.figs{{grid-template-columns:1fr}}.top nav{{display:none}}dl{{grid-template-columns:90px 1fr}}}}
</style></head><body>
<div class="top"><div class="wrap"><img src="{icon}" alt=""><b>혼술혼밥</b><nav><a href="/#promises">원칙</a><a href="/#app">앱</a><a href="/cast/">고양이들</a><a href="/#owners">사장님</a><a href="/en/">English</a></nav></div></div>

<div class="hero"><div class="wrap">
<div><h1>혼자여도<br><em>똑같은 손님</em>이니까.</h1>
<p>혼술혼밥은 1인 손님이 눈치 보지 않고 갈 수 있는 가게를 지도에서 찾아 주는 앱입니다. 한 명도 반기는 가게만 모았습니다.</p>
<span class="badge">안드로이드 · iOS <b>출시 준비 중</b></span></div>
<img src="{hero}" alt="혼자 밥 먹는 하얀 고양이">
</div></div>

<section id="about"><div class="wrap"><h2>인증 가게의 약속 세 가지</h2><p class="lead">1인 손님도 똑같은 손님, 다른 점은 미리 알립니다.</p>
<div class="grid3">
<div class="box"><span class="n">1</span><h3>자리</h3><p>어느 자리든 앉을 수 있습니다. 합석을 부탁할 수 있는 가게는 앱에 미리 적어 둡니다.</p></div>
<div class="box"><span class="n">2</span><h3>상차림</h3><p>1인분 주문이 됩니다. 반찬이 줄어드는 것처럼 달라지는 점은 미리 알립니다.</p></div>
<div class="box"><span class="n">3</span><h3>응대</h3><p>눈치도 재촉도 없습니다. 여럿이 온 손님과 똑같이 대합니다.</p></div>
</div></div></section>

<section id="app"><div class="wrap"><h2>앱에서 하는 일</h2><p class="lead">찾고, 추천받고, 기록합니다.</p>
<div class="grid3">
<div class="box"><h3>지도에서 찾기</h3><p>혼밥·혼술, 음식과 술 종류로 골라 내 주변 가게를 봅니다. 지역·역 이름, 메뉴 이름으로도 찾습니다.</p></div>
<div class="box"><h3>뭐 먹을지 모르겠어요</h3><p>거리와 평가, 내가 다닌 가게의 가격대를 보고 오늘 갈 곳을 골라 드립니다.</p></div>
<div class="box"><h3>내 혼밥 기록장</h3><p>평가는 네 단계뿐. 👍👍 또는 👍 준 가게는 내 단골 지도에 쌓입니다.</p></div>
</div>
<div class="thumbs" style="margin-top:14px">
<div><b>👎👎</b><span>안 갈 거야</span></div><div><b>👎</b><span>대안 없으면</span></div><div><b>👍</b><span>단골이 될 거야</span></div><div><b>👍👍</b><span>친구를 데려올 거야</span></div>
</div></div></section>

<section id="cast"><div class="wrap"><h2>혼자 먹는 열두 마리</h2><p class="lead">혼자 먹는 이유도 사람도 가지가지라, 고양이도 열둘입니다. 한 마리마다 전신·얼굴·포즈·옷을 그렸습니다.</p>
<div class="chips">{"".join(nav)}</div>
{"".join(cards)}
</div></section>

<section id="owner"><div class="wrap"><h2>사장님께</h2><p class="lead">가게 등록은 무료입니다.</p>
<div class="grid3">
<div class="box"><h3>직접 등록</h3><p>앱에서 사업자등록증 사진을 올리면 확인 뒤 지도에 올라갑니다.</p></div>
<div class="box"><h3>혼밥 인증</h3><p>위 세 가지 약속을 지키는 가게에 인증 표시를 붙입니다.</p></div>
<div class="box"><h3>스폰서</h3><p>원하면 위쪽 노출을 살 수 있습니다. 광고는 항상 "스폰서"로 표시하고 손님 평가 순위와 섞지 않습니다.</p></div>
</div></div></section>

<footer><div class="wrap">혼술혼밥 · Table for One — 그림은 시안이며 바뀔 수 있습니다.<br><a href="/privacy/">개인정보 처리방침</a> · <a href="/terms/">이용약관</a> · <a href="/support/">문의</a></div></footer>
</body></html>'''


def split(doc, teaser, cast_dir, other_lang):
    """캐릭터는 다른 페이지로(2026-12-12 사용자 "캐릭터는 다른 페이지로 빼줘"): 첫 화면에는 소개 한 칸과 링크만, 캐릭터 전부는 <cast_dir>/index.html."""
    a = doc.index('<section id="cast">'); b = doc.index('<section id="owner">')
    head = doc[:doc.index('<div class="hero">')]; foot = doc[doc.index('<footer>'):]
    home = doc[:a] + teaser + doc[b:]
    cast_page = head + doc[a:b] + foot
    home = home.replace('href="/en/">English', 'href="/en/">English') if other_lang is None else home
    if other_lang:  # 캐릭터 페이지의 언어 링크는 상대편 캐릭터 페이지로
        cast_page = cast_page.replace(other_lang[0], other_lang[1])
    os.makedirs(os.path.join(PUB, cast_dir), exist_ok=True)
    open(os.path.join(PUB, cast_dir, 'index.html'), 'w', encoding='utf-8').write(cast_page)
    return home


faces = ''.join(f'<a href="/cast/#c{c["id"]}"><img loading="lazy" src="/img/{c["id"]}_face.jpg" alt="{e(c["name"])}"></a>' for c in cast if os.path.exists(os.path.join(IMG, f'{c["id"]}_face.jpg')))
TEASER = f'''<section id="cast"><div class="wrap"><h2>혼자 먹는 열두 마리</h2><p class="lead">혼자 먹는 이유도 사람도 가지가지라, 고양이도 열둘입니다.</p>
<div class="faces">{faces}</div>
<p style="margin-top:18px"><a class="more" href="/cast/">고양이들 만나러 가기 →</a></p></div></section>

'''
CSS_MORE = '.faces{{display:grid;grid-template-columns:repeat(6,1fr);gap:10px}}.faces img{{width:100%;aspect-ratio:1;object-fit:cover;border-radius:14px;border:1px solid var(--line);background:#fff}}@media(max-width:640px){{.faces{{grid-template-columns:repeat(4,1fr)}}}}.more{{display:inline-block;background:var(--pt);color:#fff;text-decoration:none;font-weight:700;padding:10px 18px;border-radius:999px}}\n</style>'.replace('{{', '{').replace('}}', '}')
page = page.replace('</style>', CSS_MORE, 1)
home = split(page, TEASER, 'cast', ('href="/en/">English', 'href="/en/cast/">English'))
open(os.path.join(PUB, 'index.html'), 'w', encoding='utf-8').write(home)
print('index.html', len(home), '자 · cast/index.html · 그림', len(os.listdir(IMG)))


# ── 영어 페이지(/en/, 2026-12-12 사용자 "영어페이지도 바로 만들어줘") — 한국어 페이지의 문구를 바꿔 끼운다. 캐릭터 영어 설정 = tools/cast_en.json
EN = json.load(open(os.path.join(ROOT, 'tools/cast_en.json'), encoding='utf-8'))
KIND_EN = {'전신': 'Body', '얼굴': 'Face', '포즈': 'Poses', '옷': 'Outfits'}
cards_en, nav_en = [], []
for c in cast:
    x = EN[c['id']]
    figs = []
    for k, label, alt in KIND:
        p = f"/img/{c['id']}_{k}.jpg"
        if os.path.exists(PUB + p):
            figs.append(f'<figure><a href="{p}"><img loading="lazy" src="{p}" alt="{e(x["name"])} {KIND_EN[label]}"></a><figcaption>{KIND_EN[label]}</figcaption></figure>')
        else:
            figs.append(f'<figure class="wait"><div>Coming soon</div><figcaption>{KIND_EN[label]}</figcaption></figure>')
    nav_en.append(f'<a href="#c{c["id"]}">{e(x["name"])}</a>')
    cards_en.append(f"""<article class="char" id="c{c["id"]}">
  <header><span class="no">{c["id"]}</span><div><h3>{e(x["name"])}</h3><p class="role">{e(x["role"])}</p></div></header>
  <blockquote>“{e(x["line"])}”</blockquote>
  <dl><dt>The cat</dt><dd>{e(x["cat"])}</dd><dt>Eyes</dt><dd>{e(x["eyes"])}</dd><dt>Outfit</dt><dd>{e(x["wear"])}</dd><dt>Eating alone</dt><dd>{e(x["taste"])}</dd></dl>
  <div class="figs">{"".join(figs)}</div>
</article>""")
en = page.replace("".join(cards), "".join(cards_en)).replace("".join(nav), "".join(nav_en))
PAIRS = [
 ('<html lang="ko">', '<html lang="en">'),
 ('<title>혼술혼밥 — 혼자여도 똑같은 손님</title>', '<title>Honbap: Table for One</title>'),
 ('1인 손님이 편하게 갈 수 있는 가게를 지도에서 찾는 앱, 혼술혼밥. 열두 마리 고양이가 안내합니다.', 'Honbap: Table for One — a map app for finding restaurants and bars in Korea that welcome solo diners. Twelve cats show you around.'),
 ('content="혼술혼밥 — 혼자여도 똑같은 손님"', 'content="Honbap: Table for One"'),
 ('<b>혼술혼밥</b>', '<b>Honbap</b>'),
 ('<a href="/#promises">원칙</a><a href="/#app">앱</a><a href="/cast/">고양이들</a><a href="/#owners">사장님</a><a href="/en/">English</a>', '<a href="/en/#promises">Promises</a><a href="/en/#app">App</a><a href="/en/cast/">The cats</a><a href="/en/#owners">Owners</a><a href="/">한국어</a>'),
 ('<h1>혼자여도<br><em>똑같은 손님</em>이니까.</h1>', '<h1>A table for one.<br><em>The same welcome</em>.</h1>'),
 ('혼술혼밥은 1인 손님이 눈치 보지 않고 갈 수 있는 가게를 지도에서 찾아 주는 앱입니다. 한 명도 반기는 가게만 모았습니다.', 'Honbap (혼밥, “eating alone”) is a map app for finding places in Korea where a solo guest can walk in without a second thought. Only places that welcome a party of one.'),
 ('안드로이드 · iOS <b>출시 준비 중</b>', 'Android · iOS <b>coming soon</b>'),
 ('alt="혼자 밥 먹는 하얀 고양이"', 'alt="A white cat welcoming a solo guest"'),
 ('<h2>인증 가게의 약속 세 가지</h2><p class="lead">1인 손님도 똑같은 손님, 다른 점은 미리 알립니다.</p>', '<h2>Three promises from certified places</h2><p class="lead">A solo guest is a guest like any other. Anything that differs is stated up front.</p>'),
 ('<h3>자리</h3><p>어느 자리든 앉을 수 있습니다. 합석을 부탁할 수 있는 가게는 앱에 미리 적어 둡니다.</p>', '<h3>Seating</h3><p>You can sit at any table. If a place may ask you to share a table, the app says so in advance.</p>'),
 ('<h3>상차림</h3><p>1인분 주문이 됩니다. 반찬이 줄어드는 것처럼 달라지는 점은 미리 알립니다.</p>', '<h3>The meal</h3><p>You can order a single portion. Any difference, such as fewer side dishes, is stated in advance.</p>'),
 ('<h3>응대</h3><p>눈치도 재촉도 없습니다. 여럿이 온 손님과 똑같이 대합니다.</p>', '<h3>Service</h3><p>No side-eye and no rushing. You are treated the same as a group.</p>'),
 ('<h2>앱에서 하는 일</h2><p class="lead">찾고, 추천받고, 기록합니다.</p>', '<h2>What the app does</h2><p class="lead">Find, get a suggestion, keep a record.</p>'),
 ('<h3>지도에서 찾기</h3><p>혼밥·혼술, 음식과 술 종류로 골라 내 주변 가게를 봅니다. 지역·역 이름, 메뉴 이름으로도 찾습니다.</p>', '<h3>Find on the map</h3><p>Filter by eating or drinking alone and by cuisine or drink, and see places around you. Search by area, station or dish name too.</p>'),
 ('<h3>뭐 먹을지 모르겠어요</h3><p>거리와 평가, 내가 다닌 가게의 가격대를 보고 오늘 갈 곳을 골라 드립니다.</p>', '<h3>“I can’t decide”</h3><p>The app picks a place for today from distance, ratings and the price range of places you have been to.</p>'),
 ('<h3>내 혼밥 기록장</h3><p>평가는 네 단계뿐. 👍👍 또는 👍 준 가게는 내 단골 지도에 쌓입니다.</p>', '<h3>My solo-dining log</h3><p>Ratings have just four steps. Places you give 👍👍 or 👍 are collected on your own map of regulars.</p>'),
 ('<span>안 갈 거야</span>', '<span>Never again</span>'), ('<span>대안 없으면</span>', '<span>Only if nothing else</span>'),
 ('<span>단골이 될 거야</span>', '<span>I’ll be a regular</span>'), ('<span>친구를 데려올 거야</span>', '<span>I’ll bring a friend</span>'),
 ('<h2>혼자 먹는 열두 마리</h2><p class="lead">혼자 먹는 이유도 사람도 가지가지라, 고양이도 열둘입니다. 한 마리마다 전신·얼굴·포즈·옷을 그렸습니다.</p>', '<h2>Twelve cats who eat alone</h2><p class="lead">People eat alone for all sorts of reasons, so there are twelve cats. Each one has a body sheet, faces, poses and outfits.</p>'),
 ('<h2>사장님께</h2><p class="lead">가게 등록은 무료입니다.</p>', '<h2>For owners</h2><p class="lead">Listing your place is free.</p>'),
 ('<h3>직접 등록</h3><p>앱에서 사업자등록증 사진을 올리면 확인 뒤 지도에 올라갑니다.</p>', '<h3>Register yourself</h3><p>Upload a photo of your business registration in the app. After it is checked, your place appears on the map.</p>'),
 ('<h3>혼밥 인증</h3><p>위 세 가지 약속을 지키는 가게에 인증 표시를 붙입니다.</p>', '<h3>Certification</h3><p>Places that keep the three promises above get a certified mark.</p>'),
 ('<h3>스폰서</h3><p>원하면 위쪽 노출을 살 수 있습니다. 광고는 항상 "스폰서"로 표시하고 손님 평가 순위와 섞지 않습니다.</p>', '<h3>Sponsored</h3><p>You can pay to appear higher. Ads are always marked “Sponsored” and are never mixed into the guest-rating ranking.</p>'),
 ('혼술혼밥 · Table for One — 그림은 시안이며 바뀔 수 있습니다.', 'Honbap: Table for One — artwork is a draft and may change.'),
 ('<a href="/privacy/">개인정보 처리방침</a> · <a href="/terms/">이용약관</a> · <a href="/support/">문의</a>', '<a href="/en/privacy/">Privacy</a> · <a href="/en/terms/">Terms</a> · <a href="/en/support/">Support</a>'),
]
for a, b in PAIRS:
    assert a in en, a[:40]
    en = en.replace(a, b)
import re
left = sorted(set(re.findall(r'[가-힣]{2,}', en)) - {'한국어', '혼밥'})
os.makedirs(os.path.join(PUB, 'en'), exist_ok=True)
TEASER_EN = TEASER.replace('/cast/', '/en/cast/').replace('혼자 먹는 열두 마리', 'Twelve cats who eat alone').replace('혼자 먹는 이유도 사람도 가지가지라, 고양이도 열둘입니다.', 'People eat alone for all sorts of reasons, so there are twelve cats.').replace('고양이들 만나러 가기 →', 'Meet the cats →')
for c in cast:
    TEASER_EN = TEASER_EN.replace(f'alt="{e(c["name"])}"', f'alt="{e(EN[c["id"]]["name"])}"')
en = split(en, TEASER_EN, 'en/cast', ('<a href="/">한국어</a>', '<a href="/cast/">한국어</a>'))
left = sorted(set(re.findall(r'[가-힣]{2,}', en)) - {'한국어', '혼밥'})
open(os.path.join(PUB, 'en/index.html'), 'w', encoding='utf-8').write(en)
print('en/index.html', len(en), '자 · 남은 한글', left)

# ── 첫 화면 = 30개 언어 새 디자인(2026-12-13) — 위에서 만든 index.html·en/index.html 을 덮어쓴다. 캐릭터 페이지(/cast/, /en/cast/)는 위 코드 그대로.
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import site_home
site_home.build(cast, EN)
