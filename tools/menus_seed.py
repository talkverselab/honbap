#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""브랜드 공용 메뉴 → honbap_menus. 1인 대표 메뉴(solo=True)는 사이드를 뺀 '혼자 가면 보통 시키는 것'.
가격은 **추정값(source=estimate)** — 사장님·본사 확인 후 owner 로 바꿀 것. 실행:
  ~/bin/od-run python3 -I tools/menus_seed.py
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sdsc_sync import rpc

E = 'estimate'
BRAND_MENUS = {
    '맘스터치': [
        dict(name='싸이버거 세트', price=7600, solo=True, source=E),
        dict(name='싸이버거 단품', price=5100, source=E),
        dict(name='불고기버거 세트', price=7000, solo=True, source=E),
        dict(name='케이준양념감자', price=2500, side=True, source=E),
    ],
    '롯데리아': [
        dict(name='불고기버거 세트', price=7500, solo=True, source=E),
        dict(name='새우버거 세트', price=7500, solo=True, source=E),
        dict(name='불고기버거 단품', price=4900, source=E),
        dict(name='포테이토', price=2300, side=True, source=E),
    ],
    '버거킹': [
        dict(name='와퍼 세트', price=9800, solo=True, source=E),
        dict(name='와퍼주니어 세트', price=7900, solo=True, source=E),
        dict(name='와퍼 단품', price=7100, source=E),
        dict(name='프렌치프라이', price=2500, side=True, source=E),
    ],
    '맥도날드': [
        dict(name='빅맥 세트', price=7700, solo=True, source=E),
        dict(name='불고기버거 세트', price=6300, solo=True, source=E),
        dict(name='빅맥 단품', price=5500, source=E),
        dict(name='후렌치후라이', price=2300, side=True, source=E),
    ],
    '노브랜드버거': [
        dict(name='NBB 시그니처 세트', price=7400, solo=True, source=E),
        dict(name='NBB 오리지널 세트', price=6500, solo=True, source=E),
        dict(name='감자튀김', price=2000, side=True, source=E),
    ],
    '프랭크버거': [
        dict(name='프랭크버거 세트', price=8900, solo=True, source=E),
        dict(name='치즈버거 세트', price=8400, solo=True, source=E),
        dict(name='감자튀김', price=2500, side=True, source=E),
    ],
    '서브웨이': [
        dict(name='에그마요 15cm 세트', price=8500, solo=True, source=E),
        dict(name='이탈리안 비엠티 15cm 세트', price=9800, solo=True, source=E),
        dict(name='쿠키', price=1200, side=True, source=E),
    ],
    'KFC': [
        dict(name='징거버거 세트', price=8600, solo=True, source=E),
        dict(name='핫크리스피치킨 2조각 박스', price=8900, solo=True, source=E),
        dict(name='비스켓', price=1500, side=True, source=E),
    ],
}

rows = [dict(brand=b, menus=m) for b, m in BRAND_MENUS.items()]
print(rpc('upsert_menus', rows))
print(json.dumps(rpc('stats', []), ensure_ascii=False))
