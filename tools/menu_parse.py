# -*- coding: utf-8 -*-
"""메뉴판 사진 → 메뉴 목록 → 음식 사전 연결 → 영어 메뉴(시제품 2026-12-16).
/usr/bin/python3 tools/menu_parse.py <사진> [--json]
① bin/vision-ocr(애플 비전)로 글자 줄과 위치를 읽고 ② 같은 줄(높이)·같은 단의 이름과 가격을 짝짓고
③ 괄호 줄은 바로 위 메뉴의 덧붙임, 가격 없는 줄은 구역 제목 ④ foods/desc 사전(대표 이름·같은 이름·변형)에 연결.
가격 검산: '원' 앞 숫자가 100원 단위가 아니면 의심 표시. 못 맞춘 메뉴는 match=None(사람 확인·모델 번역 대상)."""
import json, os, re, subprocess, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PRICE = re.compile(r'(\d{1,3}(?:,\d{3})+|\d{4,6})\s*원')

def ocr(img):
    r = subprocess.run([os.path.join(ROOT, 'bin/vision-ocr'), img], capture_output=True, text=True)
    return json.loads(r.stdout)['lines']

def norm(s): return re.sub(r'[\s·.\-:]+', '', s)

def load_dict():
    d = {}; desc = {}
    for l in open(os.path.join(ROOT, 'foods/desc/descriptions.jsonl'), encoding='utf-8'):
        j = json.loads(l); desc[j['name']] = j; d[norm(j['name'])] = j['name']
    for l in open(os.path.join(ROOT, 'foods/desc/groups.jsonl'), encoding='utf-8'):
        g = json.loads(l)
        if g['main'] not in desc: continue
        for s in g.get('same') or []: d.setdefault(norm(s), g['main'])
        for v in g.get('variants') or []: d.setdefault(norm(v), v if v in desc else g['main'])
    return d, desc

def match(name, d):
    n = norm(re.sub(r'\(.*?\)', '', name))
    if n in d: return d[n], 'exact'
    best = max((k for k in d if len(k) >= 2 and k in n), key=len, default=None)   # 사전 이름이 메뉴 이름 안에(왕돈까스 ⊃ 돈까스)
    if best: return d[best], 'contains'
    return None, None

def parse(lines):
    L = sorted(lines, key=lambda l: (round(l['y'], 2), l['x']))
    items, sect = [], {}
    def col(l): return 0 if l['x'] + l['w'] / 2 < 0.5 else 1
    names = []
    for l in L:
        t = l['text'].strip(); c = col(l)
        m = PRICE.search(t)
        if m and t[:m.start()].strip(' :'):                      # "삼겹살 + 항정살 : 39,000원" 한 줄
            items.append({'name': t[:m.start()].strip(' :'), 'price': int(m.group(1).replace(',', '')), 'section': sect.get('all') or sect.get(c), 'notes': [], 'y': l['y'], 'col': c}); continue
        if m:                                                    # 가격만 있는 줄 → 같은 높이·왼쪽의 이름
            cand = [n for n in names if n.get('price') is None and abs(n['y'] - l['y']) < 0.02 and n['x'] < l['x'] and n['col'] == c]
            if not cand: cand = [n for n in names if n.get('price') is None and 0 < l['y'] - n['y'] < 0.06 and n['x'] < l['x']]
            if cand:
                n = max(cand, key=lambda n: n['x']); n['price'] = int(m.group(1).replace(',', ''))
                items.append(n)
            continue
        if re.fullmatch(r'[\d①-⑨]', t): continue
        if t.startswith('('):                                    # 덧붙임(무게·원산지)
            near = [n for n in names if 0 <= l['y'] - n['y'] < 0.04 and abs(n['x'] - l['x']) < 0.25]
            if near: near[-1]['notes'].append(t)
            continue
        names.append({'name': t, 'price': None, 'section': sect.get('all') or sect.get(c), 'notes': [], 'y': l['y'], 'x': l['x'], 'col': c, 'w': l['w']})
    heads = [n for n in names if n['price'] is None]
    for h in heads:                                              # 가격 못 받은 줄 = 구역 제목
        wide = 0.3 < h['x'] + h['w'] / 2 < 0.7
        for it in items:
            if it['y'] > h['y'] and (wide or it['col'] == h['col']):
                later = [x for x in heads if h['y'] < x['y'] < it['y'] and (0.3 < x['x'] + x['w'] / 2 < 0.7 or x['col'] == it['col'])]
                if not later: it['section'] = h['name']
    items.sort(key=lambda i: (i['col'], i['y']))
    return items

KP = re.compile(r'(\+)?\s*[₩\\\\#.]?\s*(\d{1,3}\.\d)\s*$')     # "₩ 7.0" · "+ 2.0" (천 원 단위)

def parse_titled(lines):
    """큰 글씨 메뉴 이름 + 설명 + 선택(곱빼기·소/중/대) 꼴. 가격은 천 원 단위 소수("7.0")."""
    L = sorted(lines, key=lambda l: (round(l['y'], 2), l['x']))
    hs = sorted(l['h'] for l in L); big = max(0.024, hs[len(hs) // 2] * 1.4)
    for i in range(len(L) - 1, 0, -1):                           # 같은 줄에 따로 읽힌 가격 조각(". 4.0") 붙이기
        a, b = L[i - 1], L[i]
        if abs(a['y'] - b['y']) < 0.012 and b['x'] > a['x'] and KP.fullmatch(b['text'].strip()) and not KP.search(a['text']) and a['h'] < big:
            a['text'] += ' ' + b['text'].strip(' .'); del L[i]
    items, cur, sect, prev_y, extra, box = [], None, None, 0, False, {}
    for l in L:
        t = l['text'].strip().lstrip('•· ').strip(); m = KP.search(t)
        price = int(float(m.group(2)) * 1000) if m else None; label = t[:m.start()].strip() if m else t
        if cur and l['y'] - prev_y > 0.07 and l['h'] < big: cur, extra = None, True   # 큰 틈 = 아래 상자(추가 메뉴)
        prev_y = max(prev_y, l['y'])
        if l['h'] >= big and not m:
            cur = {'name': t, 'price': None, 'section': sect, 'desc': [], 'options': [], 'notes': [], 'y': l['y']}; items.append(cur); extra = False; continue
        if cur is None:
            if m and label: items.append({'name': label, 'price': price, 'section': sect, 'desc': [], 'options': [], 'notes': []})
            elif extra and sect in box: box[sect].append(t)          # 상자 안 안내 줄(매운맛 단계 등)
            else:
                sect = t
                if extra: box[sect] = []
            continue
        if m and not label and abs(l['y'] - cur['y']) < 0.03 and cur['price'] is None: cur['price'] = price
        elif m and not label and cur['options'] and cur['options'][-1]['price'] is None: cur['options'][-1]['price'] = price
        elif m: cur['options'].append({'label': label.rstrip('+ ').strip(), 'price': price, 'add': bool(m.group(1))})
        elif re.search(r'추천|\(소\)|\(중\)|\(대\)', t): cur['options'].append({'label': t, 'price': None, 'add': False})
        elif l['h'] >= 0.0185 or l['text'].strip().startswith('•'): cur['notes'].append(t)
        else: cur['desc'].append(t)
    hd = None; keep = []
    for it in items:                                             # 가격·설명·선택이 없는 큰 글씨 = 구역 제목
        if 'y' in it and it['price'] is None and not it['options'] and not it['desc']: hd = it['name']; continue
        if hd and it['section'] is None: it['section'] = hd
        keep.append(it)
    items = keep
    for it in items:
        if it['price'] is None and it['options'] and it['options'][0]['price'] and not it['options'][0]['add'] and len(it['options']) == 1:
            o = it['options'].pop(0); it['price'] = o['price']; it['notes'].insert(0, o['label'])
    return items, box

def main():
    img = sys.argv[1]; d, desc = load_dict(); lines = ocr(img)
    if sum(1 for l in lines if PRICE.search(l['text'])) >= 3:
        its = [dict(i, desc=[], options=[]) for i in parse(lines)]; bx = {}
    else:
        its, bx = parse_titled(lines)
    out = []
    for it in its:
        k, how = match(it['name'], d); j = desc.get(k) if k else None
        nm = it['name'].replace(' ', '') if re.fullmatch(r'(\S\s+)+\S', it['name']) else it['name']
        out.append({'section': it['section'], 'name': nm, 'price': it['price'], 'price_ok': bool(it['price']) and it['price'] % 100 == 0 or bool(it['options']),
                    'desc': ' '.join(it['desc']), 'options': it['options'], 'notes': it['notes'],
                    'match': k, 'how': how, 'name_en': j and j['name_en'], 'gloss_en': j and j['gloss_en']})
    if '--json' in sys.argv: print(json.dumps({'items': out, 'boxes': bx}, ensure_ascii=False, indent=1)); return
    for o in out:
        print('[%s] %s  %s%s  → %s' % (o['section'] or '', o['name'], o['price'] if o['price'] else '-', '' if o['price_ok'] else ' ?', (o['name_en'] + ' — ' + o['gloss_en']) if o['match'] else '(사전에 없음)'))
        if o['desc']: print('      설명:', o['desc'])
        for op in o['options']: print('      선택: %s %s%s' % (op['label'], '+' if op['add'] else '', op['price']))
        if o['notes']: print('      덧붙임:', ' / '.join(o['notes']))
    for k, v in bx.items():
        if v: print('[%s] 안내: %s' % (k, ' / '.join(v)))
    print(len(out), '개 · 사전 연결', sum(1 for o in out if o['match']))
if __name__ == '__main__':
    main()
