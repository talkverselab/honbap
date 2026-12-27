#!/usr/bin/env python3
"""영업 동선표: 도시별 상권(역)마다 하루 3~4시간 분량의 가게 방문 순서를 만든다.
  python3 tools/sales_routes.py            → data/routes/sales_<도시>.json·html·csv (git 제외)
영업 리스트 data/leads.db 에서 역 둘레의 가게를 우선순위 순으로 뽑고, 가까운 순서(최근접 + 2-opt)로 잇는다.
"""
import csv, collections, html, json, math, os, re, sqlite3
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'data/routes')
PER_DAY = 40          # 하루 가게 수(가게당 5분 + 걷기 ≈ 3.5시간)
POOL = 80             # 역 둘레에서 가까운 순으로 이만큼 모은 뒤 우선순위 상위 PER_DAY
RMAX = 650            # 역에서 이 거리(m) 안에서만
MIN_PER_STORE = 5
# 낮 영업 방문에 안 맞는 업종(저녁에만 여는 술집) · 배달 위주
SKIP_CAT = {'치킨', '피자'}
PUB_CAT = {'요리 주점', '생맥주 전문'}
PUBS_PER_DAY = 10     # 하루 40곳 가운데 술집 몫(혼술) — 저녁에 여니 그날 동선의 뒤쪽에 둔다
DOG = re.compile(r'보신탕|영양탕|사철탕|개고기|멍멍')
def words(fn):
    return [l.strip() for l in open(os.path.join(ROOT, fn), encoding='utf-8') if l.strip() and not l.startswith('#')]
CHAIN = re.compile('|'.join(map(re.escape, words('tools/sales_chains.txt'))))
# 가게 이름이 아닌 법인·시설 이름, 자료 오류
JUNK = re.compile(r'에프앤비|에프앤씨|F&B|파트너스|시스템|코스텍|컴퍼니|스튜디오|센타|센터|매점|구내|생활관|기숙사|학교'
                  r'|자산관리|에이앤씨|컴$|실업|에프엔|산업|빌딩|호텔|교육|서비스|멀티샵|팝업|지사$|바틀|팩토리|블랑제리|티룸|디저트|식품$|파티$|클럽|이츠|컬쳐|카페|까페|커피|아이스|홀덤|레코드|브라더스|볼링|디자인|푸드주?$|주식회사|\(주\)|업소명없음|\*|월드$|상사$|유통|캠퍼스|북스|^.$')
# 저녁에 여는 술집(이름으로 판별)
PUB = re.compile(r'포차|주막|막걸리|호프|맥주|비어|파브|한잔|술|이자카야|바$|라운지|와인|노래|일맥|맥$|펍|pub|bar$', re.I)
BRANCH = re.compile(r'^(.{2,}?)\s*([가-힣A-Za-z0-9.]{1,10}점)$')

# 이번에 도는 날(사용자 지정). 없는 도시는 전부 돈다. 나머지 날은 지우지 않고 '보류'로 표시만 한다.
GO = {'daegu': {1, 2, 5}}

CITIES = {
 'daegu': ('대구', '대구광역시', [
  ('동성로 · 중앙로', '중앙로역 2번 출구', 35.8712, 128.5940, '대구에서 외국인·혼자 온 손님이 가장 많이 걷는 길. 외국어 메뉴판 첫 영업지.'),
  ('반월당 · 약령시 · 종로', '반월당역', 35.86450, 128.59334, '근대골목·약령시 관광 동선, 오래된 밥집이 많음.'),
  ('서문시장', '서문시장역', 35.86967, 128.58225, '야시장·칼국수 골목. 관광객이 꼭 들르는 시장.'),
  ('동대구역 · 신세계', '동대구역', 35.87755, 128.62791, 'KTX 로 내리는 여행자의 첫 끼, 혼자 먹는 손님 많음.'),
  ('경북대 북문', '경북대 북문', 35.8930, 128.6090, '자취생·유학생 상권. 혼밥 인증이 잘 맞는 곳.'),
 ]),
 'busan': ('부산', '부산광역시', [
  ('남포동 · BIFF 광장', '남포역', 35.09791, 129.03474, '외국인 관광객 1번지. 외국어 메뉴판 수요가 가장 큼.'),
  ('자갈치 · 국제시장', '자갈치역', 35.09720, 129.02607, '시장 밥집·국밥집, 관광객 필수 코스.'),
  ('광복로 · 국제시장', '광복로 가운데', 35.1000, 129.0305, '외국인이 가장 많이 걷는 쇼핑 거리와 국제시장 먹자골목.'),
  ('부평깡통시장', '부평깡통시장 입구', 35.1016, 129.0262, '야시장·시장 먹거리, 외국인 단체가 꼭 들르는 곳.'),
  ('중앙동', '중앙역', 35.1039, 129.0367, '남포동 북쪽 직장인 밥집, 여객터미널 가는 길.'),
  ('남포동 2차', '남포역', 35.09791, 129.03474, '1일차에서 못 돈 남포동 가게.'),
  ('자갈치 · 부평동 2차', '자갈치역', 35.09720, 129.02607, '2일차에서 못 돈 자갈치·부평동 가게.'),
  ('토성 · 충무동', '토성역', 35.10079, 129.01979, '자갈치 서쪽, 병원·시장 밥집.'),
  ('부산대 앞(장전동)', '부산대역 3번 출구', 35.22965, 129.08943, '대학가 1순위. 자취생·유학생, 1인 손님이 당연한 상권.'),
  ('경성대 · 부경대(대연동)', '경성대·부경대역', 35.1376, 129.1003, '콜드스타트 2순위 대학가.'),
  ('서면', '서면역', 35.15794, 129.05930, '부산 중심 번화가, 여행자 숙소가 몰린 곳.'),
  ('해운대', '해운대역', 35.16365, 129.15890, '해수욕장·구남로, 외국인 숙박객.'),
  ('광안리', '광안역', 35.15786, 129.11315, '광안리 해변으로 가는 길, 혼자 여행자 많음.'),
  ('부산역 · 초량', '부산역', 35.11454, 129.03934, 'KTX·여객터미널, 차이나타운·초량 밀면·국밥.'),
  ('하단(동아대)', '하단역', 35.10624, 128.96679, '콜드스타트 3순위 대학가.'),
  ('전포(전리단길)', '전포역', 35.15309, 129.06538, '서면 옆 카페·밥집 골목, 젊은 혼자 손님과 외국인.'),
  ('부전시장 · 서면 북쪽', '부전역', 35.16403, 129.05944, '부전시장 밥집·국밥집, 서면 1차에서 못 돈 곳.'),
  ('해운대 해변 · 구남로', '해운대해수욕장 구남로 끝', 35.1594, 129.1604, '해변 쪽 숙박객 상권.'),
  ('광안리 해변(민락)', '광안리 해변 가운데', 35.1535, 129.1185, '해변 앞 가게, 혼술 손님.'),
  ('온천장', '온천장역', 35.22027, 129.08644, '부산대 아래 상권, 오래된 밥집.'),
  ('동래', '동래역', 35.20562, 129.07847, '동래시장·명륜동 번화가.'),
  ('연산', '연산역', 35.18604, 129.08160, '직장인 혼밥·혼술이 많은 교차로 상권.'),
  ('부산대 앞 2차', '부산대역 3번 출구', 35.22965, 129.08943, '1일차에서 못 돈 부산대 앞 가게.'),
  ('센텀시티', '센텀시티역', 35.16895, 129.13177, '벡스코·백화점, 출장·행사 손님.'),
  ('대연(못골)', '대연역', 35.13513, 129.09212, '경성대 옆 주거·대학 상권.'),
  ('남천', '남천역', 35.14202, 129.10784, '남천동 밥집·빵집 거리.'),
  ('범일(부산진시장)', '범일역', 35.14080, 129.05935, '시장·조방 앞 낙지·국밥 골목.'),
  ('수영', '수영역', 35.16568, 129.11481, '수영 팔도시장, 환승 상권.'),
  ('중동(해리단길)', '중동역', 35.16668, 129.16876, '해운대 뒤쪽, 외국인에게 뜨는 골목.'),
  ('초량(이바구길)', '초량역', 35.12053, 129.04266, '부산역 북쪽, 초량 돼지갈비·불백 골목.'),
  ('사상', '사상역', 35.16269, 128.98441, '시외버스터미널, 혼자 먹는 손님 많음.'),
  ('덕천', '덕천역', 35.21043, 129.00518, '북구 중심 번화가.'),
  ('양정', '양정역', 35.17279, 129.07109, '서면과 연산 사이 주거·직장 상권.'),
  ('괴정', '괴정역', 35.09994, 128.99249, '사하구 골목시장.'),
  ('구서', '구서역', 35.24728, 129.09129, '금정구 주거 상권.'),
  ('화명', '화명역', 35.23579, 129.01386, '북구 신도시 상권.'),
  ('송정', '송정역', 35.18777, 129.20209, '서핑·해변 나들이 손님.'),
  ('기장', '기장역', 35.24455, 129.21886, '기장시장, 관광객 코스.'),
 ]),
 'seoul': ('서울', '서울특별시', [
  ('명동', '명동역', 37.56097, 126.98640, '외국인 관광객이 가장 많은 곳. 외국어 메뉴판 수요 1위.'),
  ('홍대(서교동)', '홍대입구역 9번 출구', 37.55687, 126.92378, '혼자 여행자·게스트하우스 밀집.'),
  ('종로3가 · 익선동', '종로3가역', 37.57042, 126.99215, '익선동·인사동 관광 동선, 오래된 국밥·백반집.'),
  ('을지로3가', '을지로3가역', 37.56629, 126.99098, '직장인 혼밥 + 외국인에게 뜨는 골목.'),
  ('신촌', '신촌역', 37.55520, 126.93698, '대학가, 유학생·1인 손님.'),
  ('건대입구(화양동)', '건대입구역', 37.54041, 127.06920, '대학가 + 중국 음식 거리.'),
  ('성수', '성수역', 37.54459, 127.05607, '외국인 방문이 빠르게 느는 동네.'),
  ('이태원', '이태원역', 37.53453, 126.99433, '외국인 거주·방문 상권.'),
  ('강남역', '강남역', 37.49809, 127.02800, '직장인 혼밥, 유동 인구 최대.'),
  ('서울대입구(샤로수길)', '서울대입구역', 37.48128, 126.95271, '1인 가구 비율이 서울에서 가장 높은 관악구.'),
  ('혜화(대학로)', '혜화역', 37.58204, 127.00195, '공연 보러 혼자 오는 손님, 대학가.'),
 ]),
}

PLACE_JU = ('전주', '진주', '경주', '제주', '원주', '공주', '청주', '나주', '광주', '소주', '안주', '양주', '충주', '상주', '여주', '파주', '영주', '성주')
def corp(n):   # '…외식산업주' 처럼 끝에 (주)가 붙은 법인 이름
    return len(n) >= 6 and n.endswith('주') and not n.endswith(PLACE_JU)

def dist(a, b):
    k = math.cos(math.radians((a[0] + b[0]) / 2))
    return math.hypot((a[0] - b[0]) * 111320, (a[1] - b[1]) * 111320 * k)

def order(start, pts):
    left = list(range(len(pts))); seq = []; cur = start
    while left:
        i = min(left, key=lambda j: dist(cur, pts[j])); seq.append(i); left.remove(i); cur = pts[i]
    def total(s):
        return dist(start, pts[s[0]]) + sum(dist(pts[s[i]], pts[s[i + 1]]) for i in range(len(s) - 1))
    best = total(seq); better = True
    while better:
        better = False
        for i in range(len(seq) - 1):
            for j in range(i + 1, len(seq)):
                t = seq[:i] + seq[i:j + 1][::-1] + seq[j + 1:]
                d = total(t)
                if d < best - 0.5:
                    seq, best, better = t, d, True
    return seq

def main():
    os.makedirs(OUT, exist_ok=True)
    db = sqlite3.connect(os.path.join(ROOT, 'data/leads.db')); db.row_factory = sqlite3.Row
    brand = collections.Counter()
    for (n,) in db.execute('select name from leads'):
        m = BRANCH.match(n)
        if m: brand[m.group(1)] += 1
    def chain(n):
        m = BRANCH.match(n)
        return bool(m and brand[m.group(1)] >= 4)
    for key, (city, sido, areas) in CITIES.items():
        rows = [dict(r) for r in db.execute("select sdsc_id,name,category,address,dong,lat,lng,priority from leads where sido=? and status='new'", (sido,))]
        cats = {r['category'] for r in rows}
        sp = os.path.join(OUT, 'sales_skip.txt')   # 눈으로 보고 뺀 가게(한 줄에 이름 하나)
        skip = set(l.strip() for l in open(sp, encoding='utf-8') if l.strip() and not l.startswith('#')) if os.path.exists(sp) else set()
        rows = [r for r in rows if r['category'] not in SKIP_CAT and r['name'] not in cats and r['name'] not in skip
                and not DOG.search(r['name']) and not chain(r['name'])
                and not corp(r['name'])
                and not CHAIN.search(r['name']) and not JUNK.search(r['name'])]
        for r in rows:
            r['pub'] = r['category'] in PUB_CAT or bool(PUB.search(r['name']))
        # 같은 자리의 같은 가게(이름이 같거나 한쪽이 다른 쪽의 앞부분)는 하나만
        rows.sort(key=lambda r: (len(r['name']), r['name']))
        keep = []; grid = collections.defaultdict(list)
        for r in rows:
            g = (round(r['lat'] * 2000), round(r['lng'] * 2000)); n = r['name'].replace(' ', '')
            dup = any(dist((k['lat'], k['lng']), (r['lat'], r['lng'])) < 30 and n.startswith(k['name'].replace(' ', ''))
                      for dx in (-1, 0, 1) for dy in (-1, 0, 1) for k in grid[(g[0] + dx, g[1] + dy)])
            if not dup:
                keep.append(r); grid[g].append(r)
        rows = keep
        used = set(); days = []
        for n, (area, start, la, ln, why) in enumerate(areas, 1):
            s = (la, ln)
            near = sorted(((dist(s, (r['lat'], r['lng'])), r) for r in rows if r['sdsc_id'] not in used and abs(r['lat'] - la) < 0.01), key=lambda x: x[0])
            near = [x for x in near if x[0] <= RMAX]
            def top(pool, n, seen):   # 우선순위 순, 같은 이름은 하루에 한 번만
                out = []
                for x in sorted(pool, key=lambda x: (-x[1]['priority'], x[0])):
                    if len(out) == n: break
                    if x[1]['name'] in seen: continue
                    seen.add(x[1]['name']); out.append(x)
                return out
            seen = set()
            pubs = top([x for x in near if x[1]['pub']][:POOL // 2], PUBS_PER_DAY, seen)
            food = top([x for x in near if not x[1]['pub']][:POOL], PER_DAY - len(pubs), seen)
            while True:           # 4시간을 넘기면 우선순위가 낮은 밥집부터 덜어 내고 순서를 다시 짠다
                stops = []; prev = s
                for leg in (food, pubs):   # 밥집을 먼저 돌고, 끝난 자리에서 술집으로 이어 간다
                    pts = [(r['lat'], r['lng']) for _, r in leg]
                    for i in (order(prev, pts) if pts else []):
                        r = leg[i][1]; d = dist(prev, pts[i]); prev = pts[i]
                        stops.append(dict(name=r['name'], cat=r['category'], addr=re.sub('^' + sido + r'\s*', '', r['address'] or ''),
                                          m=round(d), lat=r['lat'], lng=r['lng'], pri=r['priority'], pub=r['pub'], id=r['sdsc_id']))
                walk_m = sum(x['m'] for x in stops) * 1.3   # 직선 → 실제 길 어림
                mins = round(walk_m / 67 + len(stops) * MIN_PER_STORE)
                if mins <= 235 or not food: break
                food.pop()
            for x in stops: used.add(x.pop('id'))
            days.append(dict(day=n, area=area, start=start, why=why, stops=stops, walk_km=round(walk_m / 1000, 1), mins=mins, lat=la, lng=ln, go=(n in GO[key]) if key in GO else True))
            print(city, n, area, len(stops), '곳', round(walk_m / 1000, 1), 'km', mins, '분')
        json.dump(dict(city=city, days=days), open(os.path.join(OUT, f'sales_{key}.json'), 'w'), ensure_ascii=False, indent=1)
        with open(os.path.join(OUT, f'sales_{key}.csv'), 'w', newline='', encoding='utf-8-sig') as f:
            w = csv.writer(f); w.writerow(['일차', '지역', '순서', '가게', '업종', '주소', '앞 가게에서(m)', '방문 결과', '제휴 요청 번호', '기장 문의', '메모'])
            for d in days:
                for i, s in enumerate(d['stops'], 1):
                    w.writerow([d['day'], d['area'], i, s['name'], s['cat'], s['addr'], s['m'], '', '', '', ''])

if __name__ == '__main__':
    main()
