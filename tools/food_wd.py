# -*- coding: utf-8 -*-
"""위키데이터에서 한국어 이름이 있는 음식·요리·음료 항목과 다른 이름(별칭)을 받는다(2026-12-12). 질의 서비스가 분당 1회 제한이라 70초 간격.
  /usr/bin/python3 tools/food_wd.py   → data/foods/wd_<분류>.json"""
import json, os, time, urllib.parse, urllib.request
D = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data/foods')
CLS = [('dish', 'Q746549'), ('beverage', 'Q40050'), ('food', 'Q2095')]
# 한 번에 묶으면 서버 오류(500)가 나서 이름·별칭을 따로 받는다
QL = '''SELECT DISTINCT ?i ?ko ?en WHERE { ?i wdt:P31|wdt:P279 ?c . ?c wdt:P279* wd:%s .
 ?i rdfs:label ?ko . FILTER(LANG(?ko)="ko") OPTIONAL { ?i rdfs:label ?en . FILTER(LANG(?en)="en") } }'''
QA = '''SELECT DISTINCT ?i ?a WHERE { ?i wdt:P31|wdt:P279 ?c . ?c wdt:P279* wd:%s .
 ?i skos:altLabel ?a . FILTER(LANG(?a)="ko") }'''


def run(q):
    u = 'https://query.wikidata.org/sparql?format=json&query=' + urllib.parse.quote(q)
    r = urllib.request.urlopen(urllib.request.Request(u, headers={'User-Agent': 'food-name-list/1.0 (research script)'}), timeout=180)
    return [{k2: v['value'] for k2, v in x.items()} for x in json.load(r)['results']['bindings']]


for name, c in CLS:
    f = os.path.join(D, f'wd_{name}.json')
    if os.path.exists(f): continue
    for k in range(4):
        try:
            time.sleep(70); L = run(QL % c)
            time.sleep(70); A = run(QA % c)
            al = {}
            for x in A:
                al.setdefault(x['i'], []).append(x['a'])
            for x in L:
                x['alias'] = '|'.join(al.get(x['i'], []))
            json.dump(L, open(f, 'w', encoding='utf-8'), ensure_ascii=False)
            print(name, len(L), len(A), flush=True); break
        except Exception as e:
            print(name, 'ERR', str(e)[:150], flush=True)
print('끝')
