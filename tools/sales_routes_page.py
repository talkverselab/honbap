#!/usr/bin/env python3
"""영업 동선표 화면: data/routes/sales_<도시>.json → data/routes/sales_<도시>.html (git 제외)
  python3 tools/sales_routes.py && python3 tools/sales_routes_page.py
"""
import html, json, os, urllib.parse
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'data/routes')
E_ = html.escape

CSS = """
:root{ /* 혼밥 앱 테마: 쿨 오프화이트 바탕 + 아이콘 주황. 날짜별 구역을 세로로 쌓고 위쪽 띠로 건너뛴다 */
 --bg:#F5F6F8; --card:#FFFFFF; --ink:#1F2937; --sub:#6B7280; --line:#E5E7EB; --accent:#F4801C; --soft:#FFF1E2; --done:#15803D;
 --body:"IBM Plex Sans KR","Apple SD Gothic Neo","Malgun Gothic",sans-serif;
 --num:"IBM Plex Mono",ui-monospace,monospace;
}
@media (prefers-color-scheme: dark){ :root:not([data-theme="light"]){
 --bg:#14171C; --card:#1D2128; --ink:#E8EAEE; --sub:#9AA3B2; --line:#2E343E; --accent:#FF9A3D; --soft:#3A2A18; --done:#4ADE80; color-scheme:dark } }
:root[data-theme="dark"]{
 --bg:#14171C; --card:#1D2128; --ink:#E8EAEE; --sub:#9AA3B2; --line:#2E343E; --accent:#FF9A3D; --soft:#3A2A18; --done:#4ADE80; color-scheme:dark }
*{box-sizing:border-box}
html{scroll-behavior:smooth;scroll-padding-top:64px}
body{margin:0;background:var(--bg);color:var(--ink);font-family:var(--body);font-size:15px;line-height:1.55}
main{max-width:860px;margin:0 auto;padding:20px 16px 60px;display:flex;flex-direction:column;gap:20px}
h1{font-size:26px;margin:0;letter-spacing:-.02em;text-wrap:balance}
h2{font-size:19px;margin:0;letter-spacing:-.01em;text-wrap:balance}
p{margin:0}
.lead{color:var(--sub);max-width:62ch}
.facts{display:flex;flex-wrap:wrap;gap:6px 18px;font-variant-numeric:tabular-nums}
.facts b{font-family:var(--num);font-weight:600}
nav{position:sticky;top:0;z-index:5;background:var(--bg);border-bottom:1px solid var(--line);margin:0 -16px;padding:8px 16px;display:flex;gap:6px;overflow-x:auto}
nav a{flex:none;text-decoration:none;color:var(--ink);background:var(--card);border:1px solid var(--line);border-radius:999px;padding:5px 12px;font-size:13px;white-space:nowrap}
nav a:hover,nav a:focus-visible{border-color:var(--accent);outline:none}
nav a b{color:var(--accent);font-family:var(--num);margin-right:4px}
.rules{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:14px 16px;display:flex;flex-direction:column;gap:6px}
.rules li{margin-left:18px}
.rules ul{margin:0;padding:0;display:flex;flex-direction:column;gap:3px}
section.day{background:var(--card);border:1px solid var(--line);border-radius:10px;overflow:hidden}
.dh{padding:16px;display:flex;flex-direction:column;gap:8px;border-bottom:1px solid var(--line);border-top:4px solid var(--accent)}
.eyebrow{font-family:var(--num);font-size:12px;color:var(--accent);font-weight:600;letter-spacing:.04em}
.why{color:var(--sub)}
nav a.hold{color:var(--sub);border-style:dashed}nav a.hold b{color:var(--sub)}
section.day.hold .dh{border-top-color:var(--line)}section.day.hold .eyebrow{color:var(--sub)}section.day.hold .map,section.day.hold ol{opacity:.55}
.map{display:block;width:100%;height:auto;background:var(--bg);border-bottom:1px solid var(--line)}
.map .path{fill:none;stroke:var(--accent);stroke-width:1.6;stroke-linejoin:round;opacity:.75}
.map circle{fill:var(--card);stroke:var(--accent);stroke-width:1.2}
.map text{font:600 7px var(--num);fill:var(--ink);text-anchor:middle}
.map .st{fill:var(--ink);stroke:none}
ol{list-style:none;margin:0;padding:0}
li.s{display:grid;grid-template-columns:34px 1fr auto;gap:10px;align-items:start;padding:10px 16px;border-bottom:1px solid var(--line)}
li.s:last-child{border-bottom:0}
li.s>div{min-width:0;overflow-wrap:anywhere}
main>*{min-width:0}
.n{font-family:var(--num);font-weight:600;color:var(--accent);font-size:14px;padding-top:1px}
.nm{font-weight:600;color:var(--ink);text-decoration:none;border-bottom:1px solid var(--line)}
.nm:hover,.nm:focus-visible{border-color:var(--accent);outline:none}
.meta{font-size:13px;color:var(--sub);display:flex;flex-wrap:wrap;gap:0 10px}
li.s.p{background:var(--soft)}
.pub{color:var(--accent);font-weight:600}
.gap{font-family:var(--num);font-variant-numeric:tabular-nums}
.chk{appearance:none;width:26px;height:26px;border:1.5px solid var(--line);border-radius:6px;background:var(--card);cursor:pointer;display:grid;place-content:center;margin:0}
.chk:checked{background:var(--done);border-color:var(--done)}
.chk:checked::after{content:"";width:11px;height:6px;border-left:2.5px solid #fff;border-bottom:2.5px solid #fff;transform:rotate(-45deg) translateY(-1px)}
.chk:focus-visible{outline:2px solid var(--accent);outline-offset:2px}
li.s.v .nm,li.s.v .meta{opacity:.5}
footer{color:var(--sub);font-size:13px;max-width:70ch}
@media print{ nav,.chk{display:none} body{background:#fff;font-size:11px} main{max-width:none;padding:0;gap:8px}
 section.day{break-before:page;border:0} li.s{padding:4px 0;grid-template-columns:26px 1fr 90px} li.s::after{content:"○ △ ×";color:#999} .map{max-height:60mm} }
"""

JS = """
const K='honbap-sales-'+document.body.dataset.city;
let seen={};try{seen=JSON.parse(localStorage.getItem(K)||'{}')}catch(e){}
document.querySelectorAll('.chk').forEach(c=>{
  if(seen[c.id]){c.checked=true;c.closest('li').classList.add('v')}
  c.addEventListener('change',()=>{c.closest('li').classList.toggle('v',c.checked);
    if(c.checked)seen[c.id]=1;else delete seen[c.id];
    try{localStorage.setItem(K,JSON.stringify(seen))}catch(e){}})});
"""

def sketch(day):
    pts = [(day['lng'], day['lat'])] + [(s['lng'], s['lat']) for s in day['stops']]
    import math
    k = math.cos(math.radians(day['lat']))
    xs = [p[0] * k for p in pts]; ys = [p[1] for p in pts]
    x0, x1, y0, y1 = min(xs), max(xs), min(ys), max(ys)
    W, H, pad = 400, 190, 14
    sc = min((W - 2 * pad) / max(x1 - x0, 1e-6), (H - 2 * pad) / max(y1 - y0, 1e-6))
    ox = (W - (x1 - x0) * sc) / 2; oy = (H - (y1 - y0) * sc) / 2
    P = [(ox + (x - x0) * sc, H - oy - (y - y0) * sc) for x, y in zip(xs, ys)]
    o = [f'<svg class="map" viewBox="0 0 {W} {H}" role="img" aria-label="{E_(day["area"])} 걷는 순서 그림">']
    o.append('<polyline class="path" points="' + ' '.join(f'{x:.1f},{y:.1f}' for x, y in P) + '"/>')
    o.append(f'<rect class="st" x="{P[0][0]-4:.1f}" y="{P[0][1]-4:.1f}" width="8" height="8" rx="1.5"/>')
    for i, (x, y) in enumerate(P[1:], 1):
        if i == 1 or i % 5 == 0 or i == len(P) - 1:
            o.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="6.5"/><text x="{x:.1f}" y="{y+2.5:.1f}">{i}</text>')
        else:
            o.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="2.2"/>')
    o.append('</svg>')
    return ''.join(o)

def page(key):
    d = json.load(open(os.path.join(OUT, f'sales_{key}.json'), encoding='utf-8'))
    city, days = d['city'], d['days']
    total = sum(len(x['stops']) for x in days)
    go = [x for x in days if x.get('go', True)]
    part = len(go) < len(days)
    gofact = (f'<span>이번에 도는 날 <b>{", ".join(str(x["day"]) for x in go)}</b>일차 · 가게 <b>{sum(len(x["stops"]) for x in go)}</b>곳</span>' if part else '')
    title = f'{city} 영업 동선'
    desc = (f'{city}에서 가게를 찾아가 제휴를 권하는 영업 동선표. 상권별 하루치({days[0]["area"]} 등 {len(days)}일)마다 '
            f'출발 지점과 가게 이름이 걷는 순서대로 적혀 있고, 가게를 누르면 지도가 열리며 다녀온 곳을 체크한다. 방문 순서표, 루트 시트.')
    o = ['<!DOCTYPE html><html lang="ko"><head><meta charset="utf-8">',
         '<meta name="viewport" content="width=device-width,initial-scale=1">',
         f'<title>{title}</title><meta name="claude:search" content="{E_(desc)}">',
         '<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=IBM+Plex+Mono:wght@500;600&family=IBM+Plex+Sans+KR:wght@400;600;700&display=swap">',
         f'<style>{CSS}</style></head><body data-city="{key}"><main>',
         f'<header style="display:flex;flex-direction:column;gap:8px"><h1>{title}</h1>',
         f'<p class="lead">하루 3~4시간씩 걸어서 도는 순서입니다. 우선순위가 높은 상권부터 1일차로 잡았고, 하루 안에서는 출발 지점에서 가까운 가게부터 이어집니다.</p>',
         f'<p class="facts"><span><b>{len(days)}</b>일</span><span>가게 <b>{total}</b>곳</span><span>하루 평균 <b>{round(sum(x["mins"] for x in days)/len(days)/60,1)}</b>시간</span>{gofact}</p></header>',
         '<nav aria-label="날짜">']
    for x in days:
        o.append(f'<a href="#day-{x["day"]}"{"" if x.get("go", True) else ' class="hold"'}><b>{x["day"]}</b>{E_(x["area"])}{"" if x.get("go", True) or not part else " · 보류"}</a>')
    o.append('</nav>')
    o.append('<div class="rules"><h2>도는 방법</h2><ul>'
             '<li>가게당 5분으로 잡았습니다. 사장님이 관심을 보이면 더 머물고, 남은 가게는 다음 날 이어서 돕니다.</li>'
             '<li>점심 손님이 빠진 <b>오후 2시~5시 반</b>이 이야기하기 좋습니다. 밥집을 먼저 돌고, <b>술집</b>은 문 여는 저녁에 맞춰 그날 순서의 뒤쪽에 모았습니다.</li>'
             '<li>가게 이름을 누르면 네이버 지도 검색이 열립니다. 오른쪽 네모는 다녀온 표시이고 이 기기에만 저장됩니다.</li>'
             '<li>본사가 결정하는 체인점과 치킨·피자 배달점은 뺐습니다. 술집은 등록 업종이 한식으로 되어 있어도 이름으로 가려 표시했습니다. 공공 상가 자료의 등록 상호라서 간판과 이름이 다르거나 이미 문 닫은 곳이 섞여 있을 수 있습니다.</li>'
             '</ul></div>')
    for x in days:
        o.append(f'<section class="day{"" if x.get("go", True) else " hold"}" id="day-{x["day"]}"><div class="dh"><span class="eyebrow">{x["day"]}일차{(" · 이번에 도는 날" if x.get("go", True) else " · 보류(이번에는 돌지 않음)") if part else ""}</span><h2>{E_(x["area"])}</h2>'
                 f'<p class="why">{E_(x["why"])}</p>'
                 f'<p class="facts"><span>출발 <b style="font-family:inherit">{E_(x["start"])}</b></span><span>가게 <b>{len(x["stops"])}</b>곳(술집 <b>{sum(1 for z in x["stops"] if z.get("pub"))}</b>)</span>'
                 f'<span>걷기 약 <b>{x["walk_km"]}</b>km</span><span>약 <b>{x["mins"]//60}</b>시간 <b>{x["mins"]%60}</b>분</span></p></div>')
        o.append(sketch(x)); o.append('<ol>')
        for i, s in enumerate(x['stops'], 1):
            q = urllib.parse.quote(f'{s["name"]} {s["addr"]}')
            gap = '출발지에서' if i == 1 else '앞 가게에서'
            pubtag = '<span class="pub">술집 · 저녁</span>' if s.get('pub') else ''
            o.append(f'<li class="s{" p" if s.get("pub") else ""}"><span class="n">{i}</span><div><a class="nm" href="https://map.naver.com/p/search/{q}">{E_(s["name"])}</a>'
                     f'<div class="meta">{pubtag}<span>{E_(s["cat"])}</span><span>{E_(s["addr"])}</span><span class="gap">{gap} {s["m"]}m</span></div></div>'
                     f'<input class="chk" type="checkbox" id="d{x["day"]}-{i}" aria-label="{E_(s["name"])} 다녀옴"></li>')
        o.append('</ol></section>')
    o.append('<footer>자료: 소상공인시장진흥공단 상가(상권)정보의 음식점 가운데 혼자 먹기 좋은 업종을 골라 우선순위를 매긴 영업 리스트. 거리는 직선거리, 걷는 시간은 직선의 1.3배를 시속 4km로 계산했습니다.</footer>')
    o.append(f'</main><script>{JS}</script></body></html>')
    p = os.path.join(OUT, f'sales_{key}.html')
    open(p, 'w', encoding='utf-8').write(''.join(o)); print(p, os.path.getsize(p))

if __name__ == '__main__':
    for k in ('daegu', 'busan', 'seoul'):
        page(k)
