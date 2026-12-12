# -*- coding: utf-8 -*-
"""위키데이터에서 한국어 이름이 있는 음식·요리·음료 항목과 다른 이름(별칭)을 받는다(2026-12-12). 질의 서비스가 분당 1회 제한이라 70초 간격.
  /usr/bin/python3 tools/food_wd.py   → data/foods/wd_<분류>.json"""
import json, os, time, urllib.parse, urllib.request
D = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data/foods')
CLS = [('dish', 'Q746549'), ('beverage', 'Q40050'), ('food', 'Q2095')]
Q = '''SELECT ?i ?ko ?en ?c (GROUP_CONCAT(DISTINCT ?a; separator="|") AS ?alias) ?site WHERE {
 ?i wdt:P31|wdt:P279 ?c . ?c wdt:P279* wd:%s .
 ?i rdfs:label ?ko . FILTER(LANG(?ko)="ko")
 OPTIONAL { ?i rdfs:label ?en . FILTER(LANG(?en)="en") }
 OPTIONAL { ?i skos:altLabel ?a . FILTER(LANG(?a)="ko") }
 OPTIONAL { ?site schema:about ?i ; schema:isPartOf <https://ko.wikipedia.org/> }
} GROUP BY ?i ?ko ?en ?c ?site'''
for name, c in CLS:
    f = os.path.join(D, f'wd_{name}.json')
    if os.path.exists(f): continue
    for k in range(4):
        time.sleep(70)
        try:
            u = 'https://query.wikidata.org/sparql?format=json&query=' + urllib.parse.quote(Q % c)
            r = urllib.request.urlopen(urllib.request.Request(u, headers={'User-Agent': 'food-name-list/1.0 (research script)'}), timeout=180)
            b = json.load(r)['results']['bindings']
            json.dump([{k2: v['value'] for k2, v in x.items()} for x in b], open(f, 'w', encoding='utf-8'), ensure_ascii=False)
            print(name, len(b), flush=True); break
        except Exception as e:
            print(name, 'ERR', str(e)[:150], flush=True)
print('끝')
