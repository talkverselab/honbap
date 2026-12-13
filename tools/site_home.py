# -*- coding: utf-8 -*-
"""honbob.app 첫 화면 30개 언어판(2026-12-13, 사용자 "30개 언어로 홈페이지도 수정해줘 … 너무 밋밋한데 제대로 한번 수정해봐").
문구 = tools/site_i18n/<code>.json (ko·en 이 원본, 나머지 28개는 번역 — 앱과 같은 30개 언어). site_build.py 끝에서 build() 를 부른다.
주소: ko = / , en = /en/ , 그 밖 = /<code 소문자>/ (zh-hant, zh-hans …). ar·fa 는 dir="rtl"(CSS 는 논리 속성만 씀).
개인정보·약관·문의·캐릭터 페이지는 한국어·영어만 있어 다른 언어는 영어 쪽으로 링크한다(legal_note 로 안내)."""
import html, json, os
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PUB = os.path.join(ROOT, 'site/public'); IMG = os.path.join(PUB, 'img'); I18N = os.path.join(ROOT, 'tools/site_i18n')
SITE = 'https://honbob.app'
# 앱(lib/data/app_settings.dart)과 같은 순서
LANGS = ['ko', 'en', 'ja', 'zh-Hant', 'zh-Hans', 'vi', 'th', 'id', 'ms', 'fil', 'my', 'km', 'lo', 'hi', 'uz', 'kk', 'mn',
         'es', 'pt', 'de', 'fr', 'it', 'nl', 'ru', 'tr', 'pl', 'hu', 'el', 'ar', 'fa']
RTL = {'ar', 'fa'}
# 그림 = 스타일 I 화면 그림(design/grok/ux/uNN.jpg)
PICS = {'hero': '01', 'find': '03', 'pick': '06', 'log': '07', 'seat': '25', 'meal': '10', 'service': '09',
        'travel': '24', 'reg': '18', 'cert': '21', 'ad': '28', 'cta': '19'}
e = html.escape


def put(src, name, w=900, q=80):
    if not os.path.exists(src):
        return None
    dst = os.path.join(IMG, name)
    if not os.path.exists(dst) or os.path.getmtime(dst) < os.path.getmtime(src):
        im = Image.open(src).convert('RGB')
        if im.width > w:
            im = im.resize((w, round(im.height * w / im.width)), Image.LANCZOS)
        im.save(dst, quality=q, optimize=True)
    return '/img/' + name


def path(code):
    return '/' if code == 'ko' else '/' + code.lower() + '/'


def hreflang(code):
    return code  # zh-Hant / zh-Hans 그대로 유효한 BCP 47


CSS = '''
:root{--bg:#F5F6F8;--card:#fff;--ink:#1F2937;--sub:#5B6472;--line:#E5E7EB;--pt:#F4801C;--pt-d:#C96208;--pt-l:#FDF1E7;--in:#3B3F8F;--in-d:#24275E;--in-l:#ECEDFB;--r:22px;--sh:0 18px 40px -18px rgba(31,41,55,.28)}
*{box-sizing:border-box}html{scroll-behavior:smooth}
body{margin:0;background:var(--bg);color:var(--ink);font:17px/1.7 -apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,"Pretendard","Apple SD Gothic Neo","Noto Sans","Noto Sans KR","Noto Sans JP","Noto Sans SC","Noto Sans TC","Noto Sans Thai","Noto Sans Myanmar","Noto Sans Khmer","Noto Sans Lao","Noto Sans Devanagari","Noto Sans Arabic",Tahoma,sans-serif}
:lang(ko){word-break:keep-all}
:lang(ar),:lang(fa){line-height:1.85}
a{color:inherit}img{max-width:100%;display:block}
.wrap{max-width:1140px;margin:0 auto;padding:0 22px}
.kicker{display:inline-block;font-size:14px;font-weight:700;letter-spacing:.02em;color:var(--pt-d);background:var(--pt-l);border-radius:999px;padding:5px 14px;margin-bottom:14px}
h1,h2,h3{letter-spacing:-.015em;line-height:1.25}
h2{font-size:clamp(28px,4vw,42px);margin:0 0 12px}
.lead{color:var(--sub);font-size:18px;margin:0 0 36px;max-width:680px}
section{padding:84px 0}
/* 상단 */
.top{position:sticky;top:0;z-index:20;background:rgba(255,255,255,.86);backdrop-filter:saturate(1.4) blur(12px);-webkit-backdrop-filter:saturate(1.4) blur(12px);border-bottom:1px solid var(--line)}
.top .wrap{display:flex;align-items:center;gap:12px;height:64px}
.logo{display:flex;align-items:center;gap:10px;text-decoration:none}.logo img{width:36px;height:36px;border-radius:10px}.logo b{font-size:19px}
.top nav{margin-inline-start:auto;display:flex;align-items:center;gap:22px;font-size:15px;color:var(--sub)}
.top nav>a{text-decoration:none}.top nav>a:hover{color:var(--pt-d)}
.lang{position:relative}
.lang summary{list-style:none;cursor:pointer;display:flex;align-items:center;gap:6px;border:1px solid var(--line);background:#fff;border-radius:999px;padding:6px 14px;font-size:14px;color:var(--ink)}
.lang summary::-webkit-details-marker{display:none}
.lang summary:before{content:"";width:16px;height:16px;background:no-repeat center/contain url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%235B6472' stroke-width='2'%3E%3Ccircle cx='12' cy='12' r='10'/%3E%3Cpath d='M2 12h20M12 2a15 15 0 0 1 0 20M12 2a15 15 0 0 0 0 20'/%3E%3C/svg%3E")}
.lang .menu{position:absolute;inset-inline-end:0;top:calc(100% + 8px);width:min(460px,92vw);background:#fff;border:1px solid var(--line);border-radius:18px;box-shadow:var(--sh);padding:10px;display:grid;grid-template-columns:repeat(3,1fr);gap:2px;max-height:70vh;overflow:auto}
.lang .menu a{text-decoration:none;padding:7px 10px;border-radius:10px;font-size:14px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.lang .menu a:hover{background:var(--pt-l)}.lang .menu a[aria-current]{background:var(--pt);color:#fff;font-weight:700}
/* 첫 화면 */
.hero{position:relative;overflow:hidden;padding:72px 0 96px;background:radial-gradient(900px 520px at 85% 10%,rgba(59,63,143,.18),transparent 60%),radial-gradient(800px 600px at 5% 90%,rgba(244,128,28,.20),transparent 60%),linear-gradient(180deg,#fff 0%,var(--bg) 100%)}
.hero .wrap{display:grid;grid-template-columns:1.02fr 1fr;gap:56px;align-items:center}
.hero h1{font-size:clamp(38px,6.2vw,68px);margin:0 0 20px;letter-spacing:-.03em;line-height:1.12}
.hero h1 em{font-style:normal;background:linear-gradient(90deg,var(--pt),#E2502B);-webkit-background-clip:text;background-clip:text;color:transparent}
.hero p{color:var(--sub);font-size:19px;margin:0 0 30px;max-width:560px}
.btns{display:flex;flex-wrap:wrap;gap:12px;align-items:center}
.btn{display:inline-flex;align-items:center;gap:8px;text-decoration:none;font-weight:700;border-radius:999px;padding:14px 26px;font-size:16px;transition:transform .15s,box-shadow .15s}
.btn.main{background:var(--pt);color:#fff;box-shadow:0 12px 24px -10px rgba(244,128,28,.7)}.btn.main:hover{transform:translateY(-2px)}
.btn.ghost{background:#fff;border:1px solid var(--line);color:var(--ink);font-weight:600}
.dot{width:8px;height:8px;border-radius:50%;background:#22C55E;box-shadow:0 0 0 4px rgba(34,197,94,.18)}
.shot{position:relative}
.shot .frame{border-radius:28px;overflow:hidden;background:#fff;box-shadow:var(--sh);transform:rotate(-1.5deg);border:6px solid #fff}
.shot .frame img{width:100%;aspect-ratio:16/10;object-fit:cover}
.chip{position:absolute;background:#fff;border-radius:16px;box-shadow:var(--sh);padding:10px 14px;font-weight:700;font-size:15px;display:flex;align-items:center;gap:8px;white-space:nowrap}
.chip small{font-weight:500;color:var(--sub);font-size:13px}
.chip.a{inset-inline-start:-18px;bottom:-22px}.chip.b{inset-inline-end:-12px;top:-18px}
/* 숫자 띠 */
.stats{margin-top:-48px;position:relative;z-index:2}
.stats .wrap>div{display:grid;grid-template-columns:repeat(3,1fr);background:#fff;border-radius:var(--r);box-shadow:var(--sh);overflow:hidden}
.stat{padding:26px 28px;border-inline-start:1px solid var(--line)}.stat:first-child{border-inline-start:0}
.stat b{display:block;font-size:clamp(26px,3.4vw,36px);color:var(--pt-d);line-height:1.2}.stat span{color:var(--sub);font-size:15px}
/* 카드 */
.grid3{display:grid;grid-template-columns:repeat(3,1fr);gap:22px}
.card{background:var(--card);border-radius:var(--r);overflow:hidden;border:1px solid var(--line);transition:transform .2s,box-shadow .2s;display:flex;flex-direction:column}
.card:hover{transform:translateY(-4px);box-shadow:var(--sh)}
.card img{width:100%;aspect-ratio:4/3;object-fit:cover;background:#fff}
.card .t{padding:22px 24px 26px}
.card h3{margin:0 0 8px;font-size:21px;display:flex;align-items:center;gap:10px}
.card p{margin:0;color:var(--sub);font-size:16px}
.num{flex:none;display:inline-grid;place-items:center;width:30px;height:30px;border-radius:50%;background:var(--pt);color:#fff;font-size:15px}
/* 앱: 번갈아 놓는 줄 */
.app{background:#fff}
.row{display:grid;grid-template-columns:1fr 1fr;gap:56px;align-items:center;margin-bottom:64px}
.row:last-of-type{margin-bottom:0}
.row:nth-of-type(even) .pic{order:2}
.row .pic{border-radius:28px;overflow:hidden;background:var(--bg);box-shadow:var(--sh)}
.row .pic img{width:100%;aspect-ratio:4/3;object-fit:cover}
.row h3{font-size:clamp(24px,3vw,32px);margin:0 0 12px}.row p{color:var(--sub);font-size:18px;margin:0}
.step{display:inline-grid;place-items:center;width:44px;height:44px;border-radius:14px;background:var(--in-l);color:var(--in);font-weight:800;margin-bottom:16px}
/* 평가 4단계 */
.rates{display:grid;grid-template-columns:repeat(4,1fr);gap:14px}
.rate{border-radius:20px;padding:26px 18px;text-align:center;border:1px solid var(--line);background:#fff}
.rate b{display:block;font-size:40px;line-height:1.2;margin-bottom:8px}.rate span{font-weight:700;font-size:16px}
.rate.r1{background:#F3F4F6}.rate.r2{background:#F9FAFB}.rate.r3{background:var(--pt-l);border-color:#F8D3B0}.rate.r4{background:linear-gradient(160deg,#FFE3C8,#FDF1E7);border-color:#F4B47A}
.gap{display:flex;align-items:center;justify-content:center;gap:10px;color:var(--sub);font-size:14px;margin-top:14px}
.gap:before,.gap:after{content:"";height:1px;flex:1;background:var(--line)}
/* 여행자 띠 */
.travel{background:linear-gradient(135deg,var(--in-d),var(--in) 55%,#5B4FA8);color:#fff;position:relative;overflow:hidden}
.travel:after{content:"";position:absolute;inset-inline-end:-120px;top:-120px;width:420px;height:420px;border-radius:50%;background:radial-gradient(circle,rgba(244,128,28,.45),transparent 70%)}
.travel .wrap{display:grid;grid-template-columns:1fr 1.15fr;gap:56px;align-items:center;position:relative;z-index:1}
.travel .kicker{background:rgba(255,255,255,.14);color:#FFD2A8}
.travel p{color:rgba(255,255,255,.82);font-size:18px}
.travel .pic{border-radius:28px;overflow:hidden;border:6px solid rgba(255,255,255,.14)}
.travel .pic img{width:100%;aspect-ratio:1;object-fit:cover}
.langs{display:flex;flex-wrap:wrap;gap:8px;margin-top:24px}
.langs a{text-decoration:none;font-size:14px;padding:6px 12px;border-radius:999px;background:rgba(255,255,255,.1);border:1px solid rgba(255,255,255,.18)}
.langs a:hover,.langs a[aria-current]{background:var(--pt);border-color:var(--pt)}
/* 고양이들 */
.faces{display:grid;grid-template-columns:repeat(6,1fr);gap:14px;margin-bottom:28px}
.faces a{display:block;border-radius:20px;overflow:hidden;background:#fff;border:1px solid var(--line);transition:transform .2s}
.faces a:hover{transform:translateY(-4px) rotate(-2deg)}
.faces img{width:100%;aspect-ratio:1;object-fit:cover}
/* 사장님 */
.owner{background:#fff}
/* 마지막 */
.cta .box{display:grid;grid-template-columns:1.2fr .8fr;align-items:center;gap:30px;border-radius:32px;padding:46px 52px;background:linear-gradient(120deg,#FFF4EA,#FDE7D3 50%,#ECEDFB);border:1px solid #F7D9BC}
.cta h2{margin-bottom:10px}.cta p{color:var(--sub);font-size:18px;margin:0 0 24px}
.cta img{border-radius:24px;width:100%;aspect-ratio:1;object-fit:cover;box-shadow:var(--sh)}
footer{padding:44px 0 60px;color:var(--sub);font-size:14px}
footer .wrap{display:flex;flex-wrap:wrap;gap:12px 28px;align-items:center;justify-content:space-between}
footer nav{display:flex;gap:18px;flex-wrap:wrap}
footer .note{flex-basis:100%;font-size:13px}
@media(max-width:900px){
 .hero .wrap,.travel .wrap,.row,.cta .box{grid-template-columns:1fr}
 .row:nth-of-type(even) .pic{order:0}
 .grid3{grid-template-columns:1fr}.rates{grid-template-columns:repeat(2,1fr)}.faces{grid-template-columns:repeat(4,1fr)}
 .top nav>a{display:none}.hero{padding:44px 0 84px}.chip.a{inset-inline-start:6px}.chip.b{inset-inline-end:6px}
 section{padding:60px 0}.cta .box{padding:30px 24px}.cta img{max-width:280px}
}
@media(max-width:560px){.stats .wrap>div{grid-template-columns:1fr}.stat{border-inline-start:0;border-top:1px solid var(--line)}.stat:first-child{border-top:0}.lang .menu{grid-template-columns:repeat(2,1fr)}}
@media(prefers-reduced-motion:reduce){*{transition:none!important;scroll-behavior:auto!important}}
'''


def page(code, t, names, pics, icon, faces):
    ko, en = code == 'ko', code == 'en'
    side = '/' if ko else '/en/'               # 한국어·영어만 있는 페이지
    cast = '/cast/' if ko else '/en/cast/'
    d = 'rtl' if code in RTL else 'ltr'
    T = lambda k: e(t[k])
    alts = ''.join(f'<link rel="alternate" hreflang="{hreflang(c)}" href="{SITE}{path(c)}">' for c in LANGS)
    alts += f'<link rel="alternate" hreflang="x-default" href="{SITE}/en/">'
    menu = ''.join(f'<a href="{path(c)}" hreflang="{hreflang(c)}" lang="{c}"' + (' aria-current="page"' if c == code else '') + f'>{e(names[c])}</a>' for c in LANGS)
    face_html = ''.join(f'<a href="{cast}#c{i}"><img loading="lazy" src="{src}" alt="{e(n)}"></a>' for i, src, n in faces[ko])

    def card(k, n=None):
        num = f'<span class="num">{n}</span>' if n else ''
        return f'<article class="card"><img loading="lazy" src="{pics[k]}" alt="{T(k + "_alt")}"><div class="t"><h3>{num}{T(k + "_title")}</h3><p>{T(k + "_body")}</p></div></article>'

    def row(k, n):
        return f'<div class="row"><div class="pic"><img loading="lazy" src="{pics[k]}" alt="{T(k + "_alt")}"></div><div><span class="step">{n}</span><h3>{T(k + "_title")}</h3><p>{T(k + "_body")}</p></div></div>'

    note = '' if (ko or en) else f'<span class="note">{T("legal_note")}</span>'
    return f'''<!doctype html>
<html lang="{code}" dir="{d}"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{T("title")}</title>
<meta name="description" content="{T("description")}">
<meta name="theme-color" content="#F4801C">
<link rel="canonical" href="{SITE}{path(code)}">{alts}
<meta property="og:type" content="website"><meta property="og:url" content="{SITE}{path(code)}"><meta property="og:title" content="{T("title")}"><meta property="og:description" content="{T("description")}"><meta property="og:image" content="{SITE}{pics["hero"]}">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="{icon}"><link rel="apple-touch-icon" href="{icon}">
<style>{CSS}</style></head><body>
<header class="top"><div class="wrap">
<a class="logo" href="{path(code)}"><img src="{icon}" alt=""><b>{T("brand")}</b></a>
<nav><a href="#promises">{T("nav_promises")}</a><a href="#app">{T("nav_app")}</a><a href="#cats">{T("nav_cats")}</a><a href="#owners">{T("nav_owners")}</a>
<details class="lang"><summary aria-label="{T("language")}">{e(names[code])}</summary><div class="menu">{menu}</div></details></nav>
</div></header>

<main>
<section class="hero"><div class="wrap">
<div><span class="kicker">{T("hero_kicker")}</span>
<h1>{T("hero_title_1")}<br><em>{T("hero_title_2")}</em></h1>
<p>{T("hero_body")}</p>
<div class="btns"><a class="btn main" href="#app">{T("hero_cta")}</a><span class="btn ghost"><i class="dot"></i>{T("hero_badge")}</span></div></div>
<div class="shot"><div class="frame"><img src="{pics["hero"]}" alt="{T("hero_alt")}" fetchpriority="high"></div>
<div class="chip b">👍👍 <small>{T("rate_4")}</small></div><div class="chip a">👍 <small>{T("rate_3")}</small></div></div>
</div></section>

<div class="stats"><div class="wrap"><div>
<div class="stat"><b>{T("stat_1_value")}</b><span>{T("stat_1_label")}</span></div>
<div class="stat"><b>{T("stat_2_value")}</b><span>{T("stat_2_label")}</span></div>
<div class="stat"><b>{T("stat_3_value")}</b><span>{T("stat_3_label")}</span></div>
</div></div></div>

<section id="promises"><div class="wrap">
<span class="kicker">{T("promises_kicker")}</span><h2>{T("promises_title")}</h2><p class="lead">{T("promises_lead")}</p>
<div class="grid3">{card("seat", 1)}{card("meal", 2)}{card("service", 3)}</div>
</div></section>

<section id="app" class="app"><div class="wrap">
<span class="kicker">{T("app_kicker")}</span><h2>{T("app_title")}</h2><p class="lead"></p>
{row("find", 1)}{row("pick", 2)}{row("log", 3)}
</div></section>

<section id="rating"><div class="wrap">
<h2>{T("rating_title")}</h2><p class="lead">{T("rating_lead")}</p>
<div class="rates"><div class="rate r1"><b>👎👎</b><span>{T("rate_1")}</span></div><div class="rate r2"><b>👎</b><span>{T("rate_2")}</span></div><div class="rate r3"><b>👍</b><span>{T("rate_3")}</span></div><div class="rate r4"><b>👍👍</b><span>{T("rate_4")}</span></div></div>
</div></section>

<section class="travel"><div class="wrap">
<div><span class="kicker">{T("travel_kicker")}</span><h2>{T("travel_title")}</h2><p>{T("travel_body")}</p>
<nav class="langs" aria-label="{T("language")}">{menu}</nav></div>
<div class="pic"><img loading="lazy" src="{pics["travel"]}" alt="{T("travel_alt")}"></div>
</div></section>

<section id="cats"><div class="wrap">
<span class="kicker">{T("cats_kicker")}</span><h2>{T("cats_title")}</h2><p class="lead">{T("cats_lead")}</p>
<div class="faces">{face_html}</div>
<a class="btn main" href="{cast}">{T("cats_more")}</a>
</div></section>

<section id="owners" class="owner"><div class="wrap">
<span class="kicker">{T("owner_kicker")}</span><h2>{T("owner_title")}</h2><p class="lead"></p>
<div class="grid3">{card("reg")}{card("cert")}{card("ad")}</div>
</div></section>

<section class="cta"><div class="wrap"><div class="box">
<div><h2>{T("cta_title")}</h2><p>{T("cta_body")}</p><a class="btn main" href="{side}support/">{T("cta_button")}</a></div>
<img loading="lazy" src="{pics["cta"]}" alt="{T("cta_alt")}">
</div></div></section>
</main>

<footer><div class="wrap">
<span>{T("brand")} · Table for One — {T("footer_note")}</span>
<nav><a href="{side}privacy/">{T("privacy")}</a><a href="{side}terms/">{T("terms")}</a><a href="{side}support/">{T("support")}</a></nav>
{note}
</div></footer>
</body></html>'''.replace('<p class="lead"></p>', '')


def build(cast, cast_en):
    os.makedirs(IMG, exist_ok=True)
    icon = put(os.path.join(ROOT, 'design/icon/icon_a_1024.png'), 'icon.jpg', 512, 88)
    pics = {k: put(os.path.join(ROOT, f'design/grok/ux/u{n}.jpg'), f'home_{k}.jpg', 1400 if k == 'hero' else 900) for k, n in PICS.items()}
    faces = {}
    for is_ko in (True, False):
        faces[is_ko] = [(c['id'], f'/img/{c["id"]}_face.jpg', c['name'] if is_ko else cast_en[c['id']]['name'])
                        for c in cast if os.path.exists(os.path.join(IMG, f'{c["id"]}_face.jpg'))]
    texts = {c: json.load(open(os.path.join(I18N, c + '.json'), encoding='utf-8')) for c in LANGS}
    keys = list(texts['ko'])
    names = {c: texts[c]['_lang_name'] for c in LANGS}
    for c in LANGS:
        assert list(texts[c]) == keys, c
        out = os.path.join(PUB, path(c).strip('/'), 'index.html')
        os.makedirs(os.path.dirname(out), exist_ok=True)
        doc = page(c, texts[c], names, pics, icon, faces)
        open(out, 'w', encoding='utf-8').write(doc)
    # 검색엔진용 목록
    urls = ''.join(f'<url><loc>{SITE}{path(c)}</loc></url>' for c in LANGS)
    extra = ''.join(f'<url><loc>{SITE}{p}</loc></url>' for p in ('/cast/', '/en/cast/', '/privacy/', '/terms/', '/support/', '/en/privacy/', '/en/terms/', '/en/support/'))
    open(os.path.join(PUB, 'sitemap.xml'), 'w', encoding='utf-8').write(f'<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">{urls}{extra}</urlset>\n')
    open(os.path.join(PUB, 'robots.txt'), 'w', encoding='utf-8').write(f'User-agent: *\nAllow: /\nSitemap: {SITE}/sitemap.xml\n')
    print('첫 화면', len(LANGS), '개 언어 →', ', '.join(path(c) for c in LANGS))
