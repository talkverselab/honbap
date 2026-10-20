#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""동네별 "혼밥·혼술 관심도" = 네이버 블로그 검색 결과 수("<동> 혼밥", "<동> 혼술"). 콜드스타트 페이지 보강.
  ~/bin/od-run python3 -I tools/coldstart_blog.py   # design/coldstart.json 의 동 목록 → design/coldstart_blog.json
"""
import json, os, re, sys, time, urllib.parse, urllib.request
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from place_search import K, http  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
d = json.load(open(os.path.join(ROOT, 'design', 'coldstart.json'), encoding='utf-8'))
out_path = os.path.join(ROOT, 'design', 'coldstart_blog.json')
cache = json.load(open(out_path, encoding='utf-8')) if os.path.exists(out_path) else {}


def blog_total(q):
    r = http('https://naverapihub.apigw.ntruss.com/search/v1/blog?' + urllib.parse.urlencode(dict(query=q, display=1, format='json')),
             {'X-NCP-APIGW-API-KEY-ID': K['NAVER_SEARCH_CLIENT_ID'], 'X-NCP-APIGW-API-KEY': K['NAVER_SEARCH_CLIENT_SECRET']})
    return int(r.get('total') or 0)


def base_name(dong):
    # "장전2동" → "장전동", "종로1.2.3.4가동" → "종로", "용현1.4동" → "용현동"
    s = re.sub(r'[\d.]+동$', '동', dong)
    s = re.sub(r'[\d.]+가동$', '', s)
    return s


targets = {(x['sigungu'], x['dong']) for x in d['busan_dong']} | {(x['sigungu'], x['dong']) for x in d['univ']} | {(x['sigungu'], x['dong']) for x in d['dong_national']}
for sgg, dong in sorted(targets):
    key = f'{sgg}|{dong}'
    if key in cache:
        continue
    b = base_name(dong)
    try:
        cache[key] = {'honbap': blog_total(f'{sgg} {b} 혼밥'), 'honsul': blog_total(f'{sgg} {b} 혼술'), 'q': f'{sgg} {b}'}
    except SystemExit as e:
        print('오류', key, e); break
    time.sleep(0.1)
json.dump(cache, open(out_path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('동', len(cache))
for k, v in sorted(cache.items(), key=lambda x: -x[1]['honbap'])[:10]:
    print(k, v)
