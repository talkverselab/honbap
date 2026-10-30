#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""지역·역 이름 검색용 지명 사전(D1 `gazetteer`) 만들기 — M4 에서.
  ~/bin/od-run python3 -I tools/gazetteer_build.py areas      # 시·도/시·군·구/행정동 중심(data/centers.json, 상가정보 평균 좌표)
  ~/bin/od-run python3 -I tools/gazetteer_build.py stations   # 지하철·전철역(카카오 카테고리 SW8, 도시철도 있는 시·도의 행정동 중심마다 1.5km)
  ~/bin/od-run python3 -I tools/gazetteer_build.py all
앱 검색창에 "부산대역"·"장전동"·"해운대구" 를 치면 Worker /geo/search 가 이 표에서 좌표를 찾아 지도를 옮긴다.
"""
import json, os, re, sys, time, urllib.parse, urllib.request
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import d1  # noqa: E402
from sdsc_sync import keys  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CENTERS = os.path.join(ROOT, 'data', 'centers.json')
METRO_SIDO = ('서울', '경기', '인천', '부산', '대구', '광주', '대전', '경상남도', '충청남도')   # 도시철도·광역전철이 닿는 시·도(김해·천안 포함)


def rows_to_sql(rows):
    cols = 'kind, name, alias, sido, sigungu, line, lat, lng'
    return [f"INSERT OR REPLACE INTO gazetteer ({cols}) VALUES ({', '.join(d1.lit(r.get(c)) for c in cols.split(', '))})" for r in rows]


def areas():
    c = json.load(open(CENTERS, encoding='utf-8'))
    out = []
    sido = {}
    for g in c['sigungu']:
        parts = g['sigungu'].split()
        alias = parts[-1] if len(parts) > 1 else None      # "안양시 동안구" → 별칭 "동안구"
        out.append(dict(kind='sigungu', name=g['sigungu'], alias=alias, sido=g['sido'], sigungu=g['sigungu'], line=None, lat=g['lat'], lng=g['lng']))
        s = sido.setdefault(g['sido'], [0.0, 0.0, 0])
        s[0] += g['lat']; s[1] += g['lng']; s[2] += 1
    for name, (la, lo, n) in sido.items():
        short = re.sub(r'(특별자치도|특별자치시|특별시|광역시|도)$', '', name)
        out.append(dict(kind='sido', name=name, alias=short if short != name else None, sido=name, sigungu=None, line=None, lat=la / n, lng=lo / n))
    for g in c['dong']:
        base = re.sub(r'\d+', '', g['dong'])                # "장전1동" → 별칭 "장전동"
        out.append(dict(kind='dong', name=g['dong'], alias=base if base != g['dong'] else None, sido=g['sido'], sigungu=g['sigungu'], line=None, lat=g['lat'], lng=g['lng']))
    d1.execute(rows_to_sql(out))
    print('areas', len(out))


def kakao_category(code, x, y, radius, key):
    out = []
    for page in (1, 2, 3):
        p = urllib.parse.urlencode(dict(category_group_code=code, x=x, y=y, radius=radius, size=15, page=page))
        req = urllib.request.Request('https://dapi.kakao.com/v2/local/search/category.json?' + p, headers={'Authorization': 'KakaoAK ' + key})
        for _ in range(3):
            try:
                d = json.load(urllib.request.urlopen(req, timeout=30)); break
            except Exception:
                time.sleep(3); d = {}
        out += d.get('documents', [])
        if d.get('meta', {}).get('is_end', True):
            break
    return out


def stations():
    key = keys()['KAKAO_REST_KEY']
    c = json.load(open(CENTERS, encoding='utf-8'))
    found = {}
    pts = [g for g in c['dong'] if g['sido'].startswith(METRO_SIDO)]
    print('행정동', len(pts), flush=True)
    for i, g in enumerate(pts):
        for doc in kakao_category('SW8', g['lng'], g['lat'], 1500, key):
            found[doc['id']] = doc
        if i % 100 == 0:
            print(f'  {i}/{len(pts)} 역 {len(found)}', flush=True)
    out = []
    for doc in found.values():
        name = doc['place_name']                      # "부산대역 1호선", "서면역 부산2호선"
        m = re.match(r'^(.+?)역\s*(.*)$', name)
        base, line = (m.group(1), m.group(2).strip() or None) if m else (name, None)
        if not line:
            cat = doc.get('category_name', '').split('>')[-1].strip()
            line = cat if cat and cat not in ('지하철,전철',) else None
        addr = doc.get('address_name') or doc.get('road_address_name') or ''
        parts = addr.split()
        out.append(dict(kind='station', name=base, alias=base + '역', sido=parts[0] if parts else None,
                        sigungu=' '.join(parts[1:2]) if len(parts) > 1 else None, line=line, lat=float(doc['y']), lng=float(doc['x'])))
    d1.execute(rows_to_sql(out))
    print('stations', len(out))


if __name__ == '__main__':
    what = sys.argv[1] if len(sys.argv) > 1 else 'all'
    if what in ('areas', 'all'):
        areas()
    if what in ('stations', 'all'):
        stations()
