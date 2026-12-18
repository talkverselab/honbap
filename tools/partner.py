#!/usr/bin/python3
"""제휴 요청 확인·승인(운영자용). 사장님은 앱에서 사업자등록증 사진만 올린다 — 가게 이름·주소는 여기서 읽는다.
  /usr/bin/python3 tools/partner.py list [pending|approved|rejected|all]   요청 목록 + 등록증 판독(애플 비전) + 국세청 상태
  /usr/bin/python3 tools/partner.py show HB-261218-0001                    한 건 자세히(등록증 사진을 data/partner/ 에 저장)
  /usr/bin/python3 tools/partner.py approve HB-261218-0001 [--name 가게이름] [--store 기존가게ID]
  /usr/bin/python3 tools/partner.py reject HB-261218-0001 사유
승인 = 주소를 좌표로 바꿔(네이버 지오코딩) 60m 안에 같은 이름의 기존 가게가 있으면 그 가게를 혼밥 인증으로 올리고, 없으면 새 가게를 만든다.
자동 승인은 하지 않는다(사용자 결정 2026-12-18: 운영자가 요청 번호를 보고 직접 승인)."""
import sys, os, json, re, math
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import d1, register_worker as rw

def reqs(status='all'):
    return d1.admin('partners', {}, params='?status=' + status)

def find(no):
    r = [x for x in reqs('all') if x['no'] == no]
    if not r: sys.exit('요청 번호를 찾지 못했습니다: ' + no)
    return r[0]

def read(pr, save=False):
    if not pr.get('biz_doc_key'):   # 등록증을 아직 안 붙인 요청: 적어 준 이름·주소만
        print('  (사업자등록증 아직 없음 — 가게 이름·주소는 요청에 적힌 것)')
        return {'name': pr.get('store_name'), 'address': pr.get('address')}, {}
    img = rw.storage_get(pr['biz_doc_key'])
    if save:
        os.makedirs(os.path.join(ROOT, 'data', 'partner'), exist_ok=True)
        f = os.path.join(ROOT, 'data', 'partner', pr['no'] + '.jpg'); open(f, 'wb').write(img); print('  사진:', f)
    ex = rw.read_cert(img); st = {}
    if rw.biz_no_valid(ex.get('biz_no', '')):
        try: st = rw.nts_status(ex['biz_no'])
        except Exception as e: st = {'error': str(e)}
    return ex, st

def line(pr, ex=None, st=None):
    print('%s  %s  %s  연락처 %s %s  %s' % (pr['no'], pr['status'], pr['created_at'], pr.get('phone') or '-', pr.get('contact_name') or '', pr.get('owner_email') or ''))
    if ex is not None:
        print('  상호 %s · 대표 %s · 사업자번호 %s(%s) · 개업 %s' % (ex.get('name'), ex.get('owner'), ex.get('biz_no'), '체크섬 맞음' if rw.biz_no_valid(ex.get('biz_no', '')) else '체크섬 틀림', ex.get('open_date')))
        print('  주소 %s' % ex.get('address')); print('  업태 %s · 종목 %s' % (ex.get('biz_type'), ex.get('biz_item')))
        print('  국세청: %s' % (st.get('b_stt') or st.get('error') or '조회 못 함'))
    if pr.get('note'): print('  메모:', pr['note'])

def near(lat, lng, name):
    d = 0.0007
    rows = d1.query("SELECT id, name, tier, lat, lng FROM stores WHERE status != 'closed' AND lat BETWEEN %f AND %f AND lng BETWEEN %f AND %f" % (lat - d, lat + d, lng - d * 1.3, lng + d * 1.3))
    n = re.sub(r'\s', '', name or '')
    def m(r): return math.hypot((r['lat'] - lat) * 111000, (r['lng'] - lng) * 111000 * math.cos(math.radians(lat)))
    c = [(m(r), r) for r in rows if m(r) <= 60 and n and (n in re.sub(r'\s', '', r['name']) or re.sub(r'\s', '', r['name']) in n)]
    return min(c, key=lambda x: x[0])[1] if c else None

def main():
    a = sys.argv[1:]; cmd = a[0] if a else 'list'
    if cmd == 'list':
        rs = reqs(a[1] if len(a) > 1 else 'pending'); print(len(rs), '건')
        for pr in rs:
            ex, st = read(pr) if pr['status'] == 'pending' else (None, None); line(pr, ex, st)
    elif cmd == 'show':
        pr = find(a[1]); ex, st = read(pr, save=True); line(pr, ex, st)
    elif cmd == 'reject':
        print(d1.admin('set_partner', {'no': a[1], 'status': 'rejected', 'reason': ' '.join(a[2:])}))
    elif cmd == 'approve':
        pr = find(a[1]); ex, st = read(pr); line(pr, ex, st)
        opt = dict(zip(a[2::2], a[3::2])); name = opt.get('--name') or ex.get('name')
        if st.get('b_stt_cd') != '01': sys.exit('국세청 기준 계속사업자가 아니거나 조회하지 못했습니다 — 승인하지 않았습니다.')
        lat = lng = road = None
        if ex.get('address'): lat, lng, road = rw.geocode(ex['address'])
        row = {'no': pr['no'], 'status': 'approved', 'extracted': ex, 'name': name, 'address': road or ex.get('address'), 'lat': lat, 'lng': lng, 'biz_no': ex.get('biz_no')}
        if opt.get('--store'): row['store_id'] = opt['--store']
        elif lat is not None:
            s = near(lat, lng, name)
            if s: row['store_id'] = s['id']; print('  기존 가게에 연결:', s['name'], s['tier'])
        if lat is None and not row.get('store_id'): print('  주소를 좌표로 바꾸지 못했습니다 — 승인만 기록하고 가게는 만들지 않습니다(--store 로 연결하세요).')
        print(d1.admin('set_partner', row))
    else: print(__doc__)

if __name__ == '__main__': main()
