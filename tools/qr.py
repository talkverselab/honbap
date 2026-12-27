#!/usr/bin/python3
"""번호 QR 스티커: 번호 발급 + 인쇄용 PDF.
  /usr/bin/python3 tools/qr.py make <세트 수> [--tables 10] [--batch 이름]   번호를 서버에 발급하고 인쇄 파일을 만든다
  /usr/bin/python3 tools/qr.py wide <batch>                                  롤 라벨용 가로형 테이블 스티커(100×50mm) table_wide.pdf
  /usr/bin/python3 tools/qr.py sheet <batch>                                 집 프린터용 A4(한 장 = 한 세트) a4_sets.pdf
  /usr/bin/python3 tools/qr.py list                                          발급된 번호·연결 상태·조회 수
한 세트 = 문 스티커 1장(100mm) + 테이블 스티커 N장(50mm). 스티커에는 가게·테이블 번호를 찍지 않는다(사장님 앱으로 찍어 연결).
QR 주소는 대문자(HTTPS://HONBOB.APP/Q/<번호>) — 칸 수 25×25, 오류 복원 Q.
출력 design/partner/print/<batch>/: codes.csv(세트·종류·번호·주소), door.pdf·table.pdf(한 쪽 = 한 장, 사방 재단 여백 2mm, 쪽 순서 = 세트 순).
필요: segno(`pip install --target <폴더> segno` 뒤 PYTHONPATH), Google Chrome."""
import sys, os, csv, base64, subprocess, datetime, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import d1
CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
URL = 'HTTPS://HONBOB.APP/Q/'
FONT = '"Apple SD Gothic Neo","Noto Sans KR",sans-serif'

def qr_svg(code, dark='#1F2937', url=None):
    import segno, io
    b = io.BytesIO(); segno.make(url or URL + code, error='q', boost_error=False).save(b, kind='svg', border=2, dark=dark, xmldecl=False, svgns=True, nl=False, omitsize=True)
    return 'data:image/svg+xml;base64,' + base64.b64encode(b.getvalue()).decode()

def icon():
    return 'data:image/png;base64,' + base64.b64encode(open(os.path.join(ROOT, 'design', 'partner', 'icon.png'), 'rb').read()).decode()

# 치수는 mm. 판 = 스티커 + 사방 2mm 재단 여백(바탕 주황이 여백까지 이어진다).
DOOR = '''<div class="pg"><div class="s"><div class="top"><img src="{icon}"><div class="t"><b>1인 손님</b><br>환영합니다</div></div>
<div class="e">Solo Diners Welcome</div><div class="lg"><span>欢迎一人用餐</span><span>おひとり様 歓迎</span></div>
<div class="qr"><img src="{qr}"><div><div class="q1">메뉴 · 가게 정보</div><div class="q2">Menu in English · 中文 · 日本語</div><div class="q3">honbob.app</div></div></div>
<div class="y"><span>{year}</span>혼술혼밥 인증<i>{code}</i></div></div></div>'''
DOOR_CSS = '''@page{size:104mm 104mm;margin:0}body{margin:0;font-family:%s;color:#1F2937}
.pg{width:104mm;height:104mm;background:#F4801C;padding:4.6mm;box-sizing:border-box;page-break-after:always;overflow:hidden}
.s{width:94.8mm;height:94.8mm;box-sizing:border-box;background:#fff;border-radius:6mm;padding:3.4mm 4.4mm;text-align:center;position:relative}
.top{display:flex;align-items:center;justify-content:center;gap:3mm;text-align:left}.top img{width:21mm;height:21mm}
.t{font-size:9.2mm;font-weight:900;letter-spacing:-.3mm;line-height:1.08}.t b{color:#F4801C}
.e{font-size:6.2mm;font-weight:900;margin-top:1.6mm;font-family:"Avenir Next","Helvetica Neue",sans-serif}
.lg{display:flex;justify-content:center;gap:2mm;margin-top:1.4mm}.lg span{font-size:5mm;font-weight:800;color:#C25E00;border:.5mm solid #F4801C;border-radius:9mm;padding:.8mm 3.4mm 1mm;white-space:nowrap}
.qr{display:flex;align-items:center;gap:3.2mm;margin-top:2.6mm;background:#FFE8D2;border-radius:4mm;padding:2.2mm 3.6mm 2.2mm 2.2mm;text-align:left}
.qr img{width:23.6mm;height:23.6mm;border-radius:1.8mm;background:#fff}
.q1{font-size:4.6mm;font-weight:900}.q2{font-size:3.1mm;color:#6B7280;margin-top:.6mm}.q3{font-size:4mm;font-weight:800;color:#C25E00;margin-top:1mm}
.y{position:absolute;bottom:3mm;left:0;right:0;display:flex;justify-content:center;gap:1.8mm;align-items:center;font-size:4mm;font-weight:800;color:#C25E00}
.y span{background:#F4801C;color:#fff;border-radius:9mm;padding:.8mm 3mm}.y i{font-style:normal;font:2.6mm Menlo,monospace;color:#9CA3AF;letter-spacing:.3mm}''' % FONT
TABLE = '''<div class="pg"><div class="s"><div class="h"><img src="{icon}"><b><i>MENU</i> 메뉴</b></div><img class="q" src="{qr}">
<div class="l">English · 中文 · 日本語</div><div class="c">{code}</div></div></div>'''
TABLE_CSS = '''@page{size:54mm 54mm;margin:0}body{margin:0;font-family:%s;color:#1F2937}
.pg{width:54mm;height:54mm;background:#F4801C;padding:3.5mm;box-sizing:border-box;page-break-after:always;overflow:hidden}
.s{width:47mm;height:47mm;box-sizing:border-box;background:#fff;border-radius:3.6mm;padding:1.6mm 2mm;text-align:center;position:relative}
.h{display:flex;align-items:center;justify-content:center;gap:1.2mm}.h img{width:6.4mm;height:6.4mm}.h b{font-size:4.8mm;font-weight:900}.h b i{font-style:normal;color:#F4801C}
.q{width:28mm;height:28mm;display:block;margin:.6mm auto 0}.l{font-size:2.9mm;font-weight:800;color:#C25E00;white-space:nowrap}
.c{position:absolute;bottom:.9mm;left:0;right:0;font:2mm Menlo,monospace;color:#9CA3AF;letter-spacing:.3mm}''' % FONT

def pdf(html, out):
    with tempfile.TemporaryDirectory() as t:
        f = os.path.join(t, 'p.html'); open(f, 'w', encoding='utf-8').write(html)
        subprocess.run([CHROME, '--headless=new', '--disable-gpu', '--user-data-dir=' + os.path.join(t, 'u'), '--no-pdf-header-footer', '--print-to-pdf=' + out, 'file://' + f],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)

def make(sets, tables, batch):
    codes = d1.admin('qr_make', {'count': sets * (1 + tables), 'batch': batch})
    out = os.path.join(ROOT, 'design', 'partner', 'print', batch); os.makedirs(out, exist_ok=True)
    ic = icon(); year = datetime.date.today().year + (1 if datetime.date.today().month >= 11 else 0)
    rows, door, tab = [], [], []
    it = iter(codes)
    for s in range(1, sets + 1):
        c = next(it); rows.append((s, 'door', c, URL + c)); door.append(DOOR.format(icon=ic, qr=qr_svg(c), code=c, year=year))
        for _ in range(tables):
            c = next(it); rows.append((s, 'table', c, URL + c)); tab.append(TABLE.format(icon=ic, qr=qr_svg(c), code=c))
    with open(os.path.join(out, 'codes.csv'), 'w', newline='', encoding='utf-8-sig') as f:
        w = csv.writer(f); w.writerow(['set', 'kind', 'code', 'url']); w.writerows(rows)
    head = '<!doctype html><meta charset="utf-8"><style>%s</style>'
    pdf(head % DOOR_CSS + ''.join(door), os.path.join(out, 'door.pdf'))
    if tab: pdf(head % TABLE_CSS + ''.join(tab), os.path.join(out, 'table.pdf'))
    print('%d세트(문 %d장 · 테이블 %d장) → %s' % (sets, len(door), len(tab), out))

# 가로형 테이블 스티커(100mm 폭 롤 라벨용, 100×50mm — 기계 절단기가 자른 그대로 쓴다). 가장자리 1.5mm 는 비워 둔다.
# 실제 롤(2026-12-27 잼): 뒷종이 102mm, 스티커 면 100mm, 연속용지. 프린터 패널 용지 감지 = 없음.
# 드라이버(시험지 3~6 으로 확정): Media Form = Continuous Label, Label width 102, Left & Right Gap 1, Cut (at specified label) Interval 1,
#   Label length = 문 스티커 97 / 테이블 스티커 47. 크롬 시스템 인쇄 창(Ctrl+Shift+P)으로 찍는다.
# 위치: 이 설정에서 인쇄가 왼쪽으로 2.5mm쯤 가고, 프린터가 길이 방향으로 위 3·아래 2.5mm 흰 띠를 덧붙여 자른다(잘린 길이 = Label length + 5.5).
#   그래서 쪽 = 102 x (97|47), 내용 97mm 를 왼쪽 4mm 에서 시작(padding 0 1mm 0 4mm), 위아래 여백은 파일에 두지 않는다
#   → 스티커 면 기준 좌우 1.5mm쯤, 위 3·아래 2.5mm쯤. 드라이버 값을 바꾸면 다시 잴 것(시험지 = design/partner/print/position_test_*.pdf).
WIDE = '''<div class="pg"><div class="s"><img class="q" src="{qr}"><div class="r"><div class="h"><img src="{icon}"><b><i>MENU</i> 메뉴</b></div>
<div class="b">Scan for the menu</div><div class="l"><span>English</span><span>中文</span><span>日本語</span><span>Tiếng Việt</span><span>ไทย</span><span>Español</span><span>Русский</span><span>+4</span></div>
<div class="c">honbob.app · {code}</div></div></div></div>'''
WIDE_CSS = '''@page{size:102mm 47mm;margin:0}body{margin:0;font-family:%s;color:#1F2937}
.pg{width:102mm;height:47mm;padding:0 1mm 0 4mm;box-sizing:border-box;page-break-after:always;overflow:hidden}
.s{width:97mm;height:47mm;box-sizing:border-box;border:1.6mm solid #F4801C;border-radius:4.5mm;padding:1.6mm 3mm 1.6mm 1.6mm;display:flex;align-items:center;gap:2.6mm}
.q{width:40.6mm;height:40.6mm;flex:none}.r{flex:1;min-width:0}
.h{display:flex;align-items:center;gap:1.8mm}.h img{width:9.4mm;height:9.4mm}.h b{font-size:7mm;font-weight:900;letter-spacing:-.2mm;white-space:nowrap}.h b i{font-style:normal;color:#F4801C}
.b{font:800 4.3mm "Avenir Next","Helvetica Neue",sans-serif;margin-top:1.4mm}
.l{display:flex;flex-wrap:wrap;gap:1mm 1.1mm;margin-top:1.8mm}.l span{font-size:3.1mm;font-weight:800;color:#C25E00;border:.35mm solid #F4801C;border-radius:5mm;padding:.3mm 1.7mm .5mm;white-space:nowrap}
.c{font:2.3mm Menlo,monospace;color:#9CA3AF;letter-spacing:.2mm;margin-top:2mm}''' % FONT

def wide(batch):
    """이미 발급한 묶음의 테이블 번호로 가로형(100×50mm) 한 장씩 → table_wide.pdf"""
    out = os.path.join(ROOT, 'design', 'partner', 'print', batch)
    rows = [r for r in csv.DictReader(open(os.path.join(out, 'codes.csv'), encoding='utf-8-sig')) if r['kind'] == 'table']
    ic = icon()
    html = '<!doctype html><meta charset="utf-8"><style>' + WIDE_CSS + '</style>' + ''.join(WIDE.format(icon=ic, qr=qr_svg(r['code']), code=r['code']) for r in rows)
    pdf(html, os.path.join(out, 'table_wide.pdf')); print(len(rows), '장 →', os.path.join(out, 'table_wide.pdf'))

# 문 스티커(100mm 롤): ① 환영 스티커(주황, QR 없음 — 모든 가게 공통) ② 세 가지 약속 + 그 가게 QR. 가장자리 1.5mm 비움.
PROMISE = '''<div class="pg"><div class="z"><div class="s c"><div class="h"><img src="{icon}"><div><div class="t">혼술혼밥 인증</div><div class="e">Honbap: Table for One</div></div></div>
<ol><li><i>1</i><div><b>어느 자리든 앉으세요</b><span>Any seat is yours</span></div></li><li><i>2</i><div><b>1인분 주문 됩니다</b><span>Single portions served</span></div></li><li><i>3</i><div><b>눈치·재촉 없습니다</b><span>No rush, same welcome</span></div></li></ol>
<div class="qr"><img src="{qr}"><div><div class="q1">메뉴 · 가게 정보</div><div class="q2">Menu in English · 中文 · 日本語 +8</div><div class="q3">honbob.app <i>{code}</i></div></div></div></div></div></div>'''
WELCOME = '''<div class="pg"><div class="z"><div class="s w1"><img src="{icon}"><div class="t"><b>혼술혼밥</b></div>
<div class="e">Solo Diners<br>Welcome</div><div class="bt"><div class="lg"><span>欢迎一人用餐</span><span>おひとり様 歓迎</span><span>other +20</span></div></div><div class="u">honbob.app</div></div></div></div>'''
PLAIN_CSS = '''@page{size:102mm 97mm;margin:0}body{margin:0;font-family:%s}
.pg{width:102mm;height:97mm;padding:0 1mm 0 4mm;box-sizing:border-box;page-break-after:always;overflow:hidden}.z{zoom:0.3666}
.s{width:1000px;height:1000px;border-radius:90px;box-sizing:border-box;position:relative;overflow:hidden;display:flex;flex-direction:column;align-items:center;text-align:center}
.a{background:#F4801C;color:#fff;padding:70px 60px}.a img{width:400px;height:400px;border-radius:50%%;background:#fff;border:14px solid #fff}
.a .t{font-size:118px;font-weight:900;letter-spacing:-3px;margin-top:34px;line-height:1.05}.a .e{font-size:50px;font-weight:700;margin-top:14px;letter-spacing:1px}
.a .b{position:absolute;bottom:0;left:0;right:0;background:#fff;color:#C25E00;font-size:44px;font-weight:800;padding:26px 0 30px}
.w1{background:#fff;color:#1F2937;border:24px solid #F4801C;padding:22px 30px 0}.w1 img{width:190px;height:190px}
.w1 .t{font-size:132px;font-weight:900;letter-spacing:-4px;line-height:1.05;margin-top:4px}.w1 .t b{color:#F4801C}
.w1 .e{font:900 112px/1.02 "Avenir Next","Helvetica Neue",sans-serif;margin-top:10px;letter-spacing:-2px}
.w1 .u{position:absolute;left:0;right:0;bottom:26px;font:800 54px "Avenir Next","Helvetica Neue",sans-serif;color:#C25E00;letter-spacing:1px}
.w1 .bt{position:absolute;left:30px;right:30px;bottom:112px;display:flex;justify-content:center}.w1 .q{width:236px;height:236px;border-radius:0}
.w1 .lg{display:flex;flex-wrap:wrap;justify-content:center;gap:14px 16px}.w1 .lg span{font-size:52px;font-weight:800;color:#C25E00;border:5px solid #F4801C;border-radius:999px;padding:5px 30px 9px;white-space:nowrap}
.w1 .y{position:absolute;bottom:26px;left:0;right:0;display:flex;justify-content:center;gap:18px;align-items:center;font-size:40px;font-weight:800;color:#C25E00}.w1 .y span{background:#F4801C;color:#fff;border-radius:999px;padding:6px 30px}
.c{background:#fff;color:#1F2937;border:10px solid #F4801C}
.c .h{background:#F4801C;color:#fff;width:100%%;padding:30px 0 26px;display:flex;align-items:center;justify-content:center;gap:28px}
.c .h img{width:130px;height:130px;border-radius:50%%;background:#fff}.c .h div{text-align:left}.c .h .t{font-size:72px;font-weight:900;letter-spacing:-2px;line-height:1}.c .h .e{font-size:32px;font-weight:700;margin-top:10px}
.c ol{list-style:none;margin:0;padding:8px 60px 0;width:100%%;box-sizing:border-box;text-align:left}
.c li{display:flex;gap:26px;align-items:center;padding:22px 0;border-bottom:3px solid #E5E7EB}.c li:last-child{border:0}
.c li i{font-style:normal;flex:none;width:84px;height:84px;border-radius:50%%;background:#FFE8D2;color:#C25E00;font-size:48px;font-weight:900;display:flex;align-items:center;justify-content:center}
.c li b{font-size:50px;display:block;line-height:1.15}.c li span{font-size:30px;color:#6B7280}
.c .qr{position:absolute;left:44px;right:44px;bottom:36px;display:flex;align-items:center;gap:28px;background:#FFE8D2;border-radius:36px;padding:16px 30px 16px 16px;text-align:left}
.c .qr img{width:212px;height:212px;border-radius:16px;background:#fff}
.c .q1{font-size:46px;font-weight:900}.c .q2{font-size:29px;color:#6B7280;margin-top:6px}.c .q3{font-size:38px;font-weight:800;color:#C25E00;margin-top:10px}.c .q3 i{font:24px Menlo,monospace;color:#9CA3AF;letter-spacing:2px;margin-left:10px}''' % FONT

def door_roll(batch):
    """롤 라벨용 문 스티커 → door_promise.pdf(가게마다: 세 가지 약속 + QR), ../door_welcome.pdf(공통: 환영, QR 없음)"""
    out = os.path.join(ROOT, 'design', 'partner', 'print', batch)
    rows = [r for r in csv.DictReader(open(os.path.join(out, 'codes.csv'), encoding='utf-8-sig')) if r['kind'] == 'door']
    ic = icon(); head = '<!doctype html><meta charset="utf-8"><style>' + PLAIN_CSS + '</style>'
    t = datetime.date.today(); year = t.year + (1 if t.month >= 11 else 0)
    pdf(head + ''.join(PROMISE.format(icon=ic, qr=qr_svg(r['code']), code=r['code']) for r in rows), os.path.join(out, 'door_promise.pdf'))
    pdf(head + WELCOME.format(icon=ic), os.path.join(ROOT, 'design', 'partner', 'door_welcome.pdf'))
    print(len(rows), '장 →', os.path.join(out, 'door_promise.pdf'), '· 공통 환영 스티커 → design/partner/door_welcome.pdf')

def sheet(batch):
    """집 프린터용: A4 한 장 = 한 세트(문 1장 + 테이블 10장까지). 이미 발급한 묶음의 codes.csv 로 만든다. → a4_sets.pdf"""
    out = os.path.join(ROOT, 'design', 'partner', 'print', batch)
    rows = list(csv.DictReader(open(os.path.join(out, 'codes.csv'), encoding='utf-8-sig')))
    ic = icon(); year = datetime.date.today().year + (1 if datetime.date.today().month >= 11 else 0)
    sets = {}
    for r in rows: sets.setdefault(r['set'], []).append(r)
    pos = [(110, 0), (110, 56)] + [(c * 58, 112 + r * 58) for r in range(3) for c in range(3)]   # 테이블 자리(mm): 문 옆 2 + 아래 3×3
    pages = []
    for k, rs in sets.items():
        door = [r for r in rs if r['kind'] == 'door'][:1]; tabs = [r for r in rs if r['kind'] == 'table'][:len(pos)]
        h = ''.join('<div class="a" style="left:0;top:0">%s</div>' % DOOR.format(icon=ic, qr=qr_svg(r['code']), code=r['code'], year=year) for r in door)
        h += ''.join('<div class="a" style="left:%dmm;top:%dmm">%s</div>' % (x, y, TABLE.format(icon=ic, qr=qr_svg(r['code']), code=r['code'])) for r, (x, y) in zip(tabs, pos))
        pages.append('<div class="sheet"><div class="in">%s</div><div class="foot">세트 %s · 주황 테두리 안쪽 2mm 에서 자르세요</div></div>' % (h, k))
    css = DOOR_CSS.split('}', 1)[1].replace('.pg{', '.a .pg:has(.top){').replace('page-break-after:always;', '') + \
          TABLE_CSS.split('}', 1)[1].replace('.pg{', '.a .pg:not(:has(.top)){').replace('page-break-after:always;', '').replace('.s{', '.pg:not(:has(.top)) .s{').replace('.h{', '.pg:not(:has(.top)) .h{')
    css = css.replace('.s{width:94.8mm', '.pg:has(.top) .s{width:94.8mm')
    head = '<!doctype html><meta charset="utf-8"><style>@page{size:A4;margin:0}body{margin:0;font-family:%s;color:#1F2937}.sheet{width:210mm;height:297mm;position:relative;page-break-after:always;overflow:hidden}.in{position:absolute;left:14mm;top:8mm}.a{position:absolute}.foot{position:absolute;left:14mm;bottom:3mm;font-size:2.6mm;color:#9CA3AF}%s</style>' % (FONT, css)
    pdf(head + ''.join(pages), os.path.join(out, 'a4_sets.pdf')); print(len(pages), '장 →', os.path.join(out, 'a4_sets.pdf'))

def main():
    a = sys.argv[1:]
    if a[:1] == ['make']:
        o = dict(zip(a[2::2], a[3::2]))
        make(int(a[1]), int(o.get('--tables', 10)), o.get('--batch') or datetime.date.today().strftime('%y%m%d'))
    elif a[:1] == ['sheet']: sheet(a[1])
    elif a[:1] == ['wide']: wide(a[1]); door_roll(a[1])
    elif a[:1] == ['list']:
        rs = d1.admin('qrs', {}); print(len(rs), '장 · 연결', sum(1 for r in rs if r['store_id']), '장')
        for r in rs:
            if r['store_id']: print(r['code'], r['store_name'], r['label'], '조회', r['scans'])
    else: print(__doc__)

if __name__ == '__main__': main()
