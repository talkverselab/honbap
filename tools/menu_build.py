#!/usr/bin/python3
"""메뉴판 사진 → 영어·중국어·일본어 메뉴판(HTML). 전부 로컬.
  /usr/bin/python3 tools/menu_build.py <결과.html> <사진…> [--draw <그림 폴더>]
① 애플 비전 판독(menu_parse) ② GB10 젬마가 같은 사진을 따로 읽어 이름·가격 대조(다르면 '확인 필요')
③ 젬마가 이름·설명·선택 사항 번역 ④ 그림(있으면) ⑤ HTML. 새 모델 없음(GB10 Ollama gemma4:31b)."""
import sys, os, json, re, base64, subprocess, urllib.request, html, io
OLL = os.environ.get('HONBAP_OLLAMA', 'http://100.84.94.23:11434'); MODEL = 'gemma4:31b-it-qat'
HERE = os.path.dirname(os.path.abspath(__file__))

LG = ['en', 'zh', 'ja']
# 꾸밈말(재료·조리법) — 사람이 확정한 것만. 없는 낱말은 번역하지 않고 로마자로 둔다.
WORDS = {'소고기': ('beef', '牛肉', '牛肉'), '돼지고기': ('pork', '猪肉', '豚肉'), '문어': ('octopus', '章鱼', 'タコ'), '꼬막': ('cockle', '血蛤', '赤貝'), '해물': ('seafood', '海鲜', '海鮮'),
         '치즈': ('cheese', '芝士', 'チーズ'), '김치': ('kimchi', '泡菜', 'キムチ'), '새우': ('shrimp', '虾仁', 'エビ'), '군': ('pan-fried', '煎', '焼き'), '찐': ('steamed', '蒸', '蒸し'),
         '왕': ('jumbo', '大', '大'), '매운': ('spicy', '辣', '辛い'), '중화': ('Chinese-style', '中式', '中華風'), '벌교': ('Beolgyo', '筏桥', 'ポルギョ'), '몸보신': ('nourishing', '滋补', '滋養'), '통': ('whole', '整', '丸ごと'), '비빔': ('spicy mixed', '拌', 'ビビン'), '양념': ('marinated', '调味', '味付け'), '소금': ('salted', '盐烤', '塩'), '물': ('cold broth', '水', '水')}
# 사전 음식의 중국어·일본어 이름 — 사람이 확인한 것(음식 사전 중·일 번역이 끝나면 사전으로 옮김)
BASE = {'만두': ('饺子', '餃子'), '짬뽕': ('炒码面', 'チャンポン'), '짜장면': ('炸酱面', 'ジャージャー麺'), '탕수육': ('糖醋肉', 'タンスユク（韓国式酢豚）'), '비빔밥': ('拌饭', 'ビビンバ')}
FIXED = [(r'곱빼기', ('Large portion', '大份', '大盛り')), (r'식사류', ('Meals', '主食', 'お食事')), (r'요리', ('Dishes to share', '菜肴', '一品料理')), (r'추가 ?메뉴', ('Extras', '加点', '追加メニュー')),
         (r'주류', ('Alcohol', '酒类', 'お酒')), (r'음료(수)?', ('Soft drinks', '饮料', 'ソフトドリンク')), (r'순한맛', ('Mild', '不辣', '辛くない')), (r'약간 매운맛', ('Slightly spicy', '微辣', 'やや辛い')), (r'매운맛', ('Spicy', '辣', '辛い')),
         (r'보통맛', ('Regular', '普通', '普通')), (r'(\d+)인 추천 \((소|중|대)\)', lambda m: tuple(a % m.group(1) + b for a, b in zip(('For %s · ', '%s人份 · ', '%s人前 · '), {'소': ('Small', '小', '小'), '중': ('Medium', '中', '中'), '대': ('Large', '大', '大')}[m.group(2)]))),
         (r'(\d+)\s*[Pp]', lambda m: ('%s pcs' % m.group(1), '%s个' % m.group(1), '%s個' % m.group(1)))]
_I = ['g', 'kk', 'n', 'd', 'tt', 'r', 'm', 'b', 'pp', 's', 'ss', '', 'j', 'jj', 'ch', 'k', 't', 'p', 'h']
_V = ['a', 'ae', 'ya', 'yae', 'eo', 'e', 'yeo', 'ye', 'o', 'wa', 'wae', 'oe', 'yo', 'u', 'wo', 'we', 'wi', 'yu', 'eu', 'ui', 'i']
_F = ['', 'k', 'k', 'k', 'n', 'n', 'n', 't', 'l', 'k', 'm', 'l', 'l', 'l', 'p', 'l', 'm', 'p', 'p', 't', 't', 'ng', 't', 't', 'k', 't', 'p', 't']
def roman(s):                                                   # 글자 단위 로마자(소리 바뀜 규칙 없음 — 고유 이름 표기용)
    o = ''
    for ch in s:
        c = ord(ch) - 0xAC00
        o += (_I[c // 588] + _V[c % 588 // 28] + _F[c % 28]) if 0 <= c < 11172 else ch
    return ' '.join(w.capitalize() for w in o.split()) if o else o

def chat(prompt, img=None):
    m = {'role': 'user', 'content': prompt}
    if img: m['images'] = [base64.b64encode(open(img, 'rb').read()).decode()]
    b = {'model': MODEL, 'stream': False, 'think': False, 'format': 'json', 'options': {'temperature': 0, 'num_ctx': 8192}, 'keep_alive': '10m', 'messages': [m]}
    r = urllib.request.urlopen(urllib.request.Request(OLL + '/api/chat', json.dumps(b).encode(), {'Content-Type': 'application/json'}), timeout=900)
    return json.loads(json.load(r)['message']['content'])

norm = lambda s: re.sub(r'[\s·•()]', '', s or '')

def main():
    a = sys.argv[1:]; draw = None
    if '--draw' in a: i = a.index('--draw'); draw = a[i + 1]; del a[i:i + 2]
    out, photos = a[0], a[1:]; pages = []; n = 0; jf = out.replace('.html', '.json')
    if '--reuse' in photos: photos = []; pages = json.load(open(jf))['pages']
    for p in photos:
        d = json.loads(subprocess.check_output(['/usr/bin/python3', os.path.join(HERE, 'menu_parse.py'), p, '--json']))
        v = chat('이 메뉴판에 적힌 메뉴를 보이는 그대로 읽어 JSON 으로만 답해. 가격은 원 단위 정수(크기별 가격이면 가장 싼 것). {"items":[{"name":"메뉴 이름","price":0}]}', p).get('items', [])
        vm = {norm(x.get('name')): x.get('price') for x in v}
        for it in d['items']:
            n += 1; it['no'] = n; k = norm(it['name']); pr = it['price'] or (it['options'][0]['price'] if it['options'] else None)
            it['check'] = [] if (k in vm and vm[k] == pr) else ['판독 대조 불일치: 젬마 %s' % (vm.get(k, '이름 없음'),)]
        pages.append(d); print(p, len(d['items']), '개, 대조 불일치', sum(1 for i in d['items'] if i['check']), flush=True)
    T = {}
    sys.path.insert(0, HERE); import menu_parse
    D, DESC = menu_parse.load_dict(); cf = os.path.join(os.path.dirname(HERE), 'data', 'menu_names_cache.json')
    C = json.load(open(cf)) if os.path.exists(cf) else {}
    def one(text, lang, kind):                                   # 짧은 글 하나를 한 언어로(답은 글만)
        k = lang + '|' + kind + '|' + text
        if k not in C:
            q = {'en': '영어', 'zh': '중국어 간체', 'ja': '일본어'}[lang]
            r = chat(('한국 음식 이름 "%s" 을 %s 메뉴판 표기로. ' if kind == 'name' else '한국 음식점 메뉴판의 문구 "%s" 를 %s 로 번역. 지어내지 말고 그대로 옮겨. ') % (text, q) + '번역문에 한글·다른 언어를 섞지 마. JSON 으로만: {"t":"번역"}')
            C[k] = re.sub('[가-힣]+', lambda m: roman(m.group()), str(r.get('t', '')).strip()); json.dump(C, open(cf, 'w'), ensure_ascii=False, indent=0)
        return C[k]
    def base_name(b, lang):                                      # 사전 음식의 이름: 영어는 사전, 중·일은 캐시(젬마 1회)
        j = DESC[b]
        if lang != 'en' and b in BASE: return BASE[b][LG.index(lang) - 1]
        return '%s (%s)' % (j['name_en'], j['gloss_en'] if j['gloss_en'].startswith('Korean') else j['gloss_en'][0].lower() + j['gloss_en'][1:]) if lang == 'en' else one(b, lang, 'name')
    def mods(m):                                                 # 꾸밈말을 아는 낱말로 다 쪼갤 수 있으면 낱말 목록, 아니면 None
        if not m: return []
        for w in sorted(WORDS, key=len, reverse=True):
            if m.startswith(w):
                r = mods(m[len(w):])
                if r is not None: return [w] + r
        return None
    def name_tr(it):
        if '+' in it['name']:                                    # 세트 메뉴: 구성 음식을 하나씩 옮겨 잇는다
            ps = [name_tr({'name': x.strip(' :')}) for x in it['name'].split('+') if x.strip(' :')]
            return {l: ' + '.join(re.sub(r' \(.*\)$', '', p[0][l]) for p in ps) for l in LG}, next((p[1] for p in ps if p[1]), None)
        n = menu_parse.norm(re.sub(r'\(.*?\)', '', it['name'])); cand = [(k, mods(n[:-len(k)])) for k in D if len(k) >= 2 and n.endswith(k)]
        if n in D: return {l: base_name(D[n], l) for l in LG}, None
        if not cand: return {l: (roman(it['name']) if l == 'en' else one(it['name'], l, 'name')) for l in LG}, '사전에 없는 메뉴 — 번역 확인 필요'
        k, m = max(cand, key=lambda c: (c[1] is not None, len(c[0]))); pre = n[:-len(k)]; r = {}
        for l in LG:
            b = base_name(D[k], l)
            if m is not None: r[l] = (' '.join(WORDS[w][0] for w in m) + ' ' + b).strip() if l == 'en' else ''.join(WORDS[w][LG.index(l)] for w in m) + b
            else: r[l] = roman(pre) + ' ' + b                    # 가게가 지은 꾸밈말은 번역하지 않고 로마자로만
        r['en'] = r['en'][0].upper() + r['en'][1:]
        return r, (None if m is not None else '가게 고유 이름 — 로마자로만 적음')
    def text_tr(x):
        if x in T: return
        for pat, f in FIXED:
            mm = re.fullmatch(pat, x.strip())
            if mm: T[x] = dict(zip(LG, f(mm) if callable(f) else f)); return
        T[x] = {l: one(x, l, 'text') for l in LG}
    for d in pages:
        for it in d['items']:
            T[it['name']], w = name_tr(it)
            if w: it['check'] = [c for c in it['check'] if '번역' not in c and '고유' not in c] + [w]
            for x in [it['section'], it['desc']] + it['notes'] + [o['label'] for o in it['options']]:
                if x: text_tr(x)
            print(it['name'], '→', T[it['name']]['en'], flush=True)
        for k, v in d['boxes'].items():
            for x in [k] + v: text_tr(x)
    json.dump({'pages': pages, 'tr': T}, open(jf, 'w'), ensure_ascii=False, indent=1)
    L = [('en', 'English'), ('zh', '中文'), ('ja', '日本語'), ('ko', '한국어')]
    t = lambda s, l: s if l == 'ko' else (T.get(s, {}).get(l) or s)
    won = lambda v: '₩{:,}'.format(v)
    H = ['<!doctype html><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Menu</title><style>'
         'body{margin:0;background:#F5F6F8;color:#1F2937;font:16px/1.5 -apple-system,"Apple SD Gothic Neo","Noto Sans CJK KR",sans-serif}main{max-width:640px;margin:0 auto;padding:16px}'
         '.tabs{position:sticky;top:0;background:#F5F6F8;padding:10px 0;display:flex;gap:8px}.tabs button{flex:1;padding:10px;border:1px solid #E5E7EB;border-radius:999px;background:#fff;font-size:15px}'
         '.tabs button.on{background:#F4801C;color:#fff;border-color:#F4801C}h2{font-size:14px;color:#F4801C;margin:22px 0 8px;letter-spacing:.04em}'
         '.it{display:flex;gap:12px;background:#fff;border:1px solid #E5E7EB;border-radius:14px;padding:12px;margin-bottom:10px}.it img{width:96px;height:96px;border-radius:10px;object-fit:cover;flex:none}'
         '.nm{font-weight:700}.ko{color:#6B7280;font-size:13px}.ds{font-size:14px;margin-top:4px}.op{font-size:14px;color:#374151;display:flex;justify-content:space-between}.pr{font-weight:700;white-space:nowrap}'
         '.hd{display:flex;justify-content:space-between;gap:8px}.ck{font-size:12px;color:#B45309;background:#FEF3C7;border-radius:6px;padding:2px 6px;display:inline-block;margin-top:4px}'
         '.bx{background:#fff;border:1px dashed #E5E7EB;border-radius:14px;padding:12px;font-size:14px}.l{display:none}.l.on{display:block}</style><main><div class="tabs">']
    H += ['<button data-l="%s"%s>%s</button>' % (c, ' class="on"' if c == 'en' else '', n_) for c, n_ in L]; H.append('</div>')
    for c, _ in L:
        H.append('<div class="l%s" id="l-%s">' % (' on' if c == 'en' else '', c)); sec = None
        for d in pages:
            for it in d['items']:
                if it['section'] != sec: sec = it['section']; H.append('<h2>%s</h2>' % html.escape(t(sec, c) if sec else ''))
                H.append('<div class="it">'); f = draw and os.path.join(draw, 'c%02d.jpg' % it['no'])
                if f and os.path.exists(f):
                    from PIL import Image
                    b = io.BytesIO(); Image.open(f).convert('RGB').resize((288, 288)).save(b, 'JPEG', quality=80)
                    H.append('<img alt="" src="data:image/jpeg;base64,%s">' % base64.b64encode(b.getvalue()).decode())
                H.append('<div style="flex:1"><div class="hd"><span class="nm">%s</span>%s</div>' % (html.escape(t(it['name'], c)), '<span class="pr">%s</span>' % won(it['price']) if it['price'] else ''))
                if c != 'ko': H.append('<div class="ko">%s</div>' % html.escape(it['name']))
                if it['desc']: H.append('<div class="ds">%s</div>' % html.escape(t(it['desc'], c)))
                for o in it['options']: H.append('<div class="op"><span>%s</span><span class="pr">%s%s</span></div>' % (html.escape(t(o['label'], c)), '+' if o['add'] else '', won(o['price']) if o['price'] else ''))
                if it['notes']: H.append('<div class="op"><span>%s</span></div>' % html.escape(' · '.join(t(x, c) for x in it['notes'])))
                for x in it['check']: H.append('<span class="ck">확인 필요 — %s</span>' % html.escape(x))
                H.append('</div></div>')
            for k, v in d['boxes'].items():
                if v: H.append('<h2>%s</h2><div class="bx">%s</div>' % (html.escape(t(k, c)), '<br>'.join(html.escape(t(x, c)) for x in v)))
        H.append('</div>')
    H.append('</main><script>document.querySelectorAll(".tabs button").forEach(b=>b.onclick=()=>{document.querySelectorAll(".tabs button,.l").forEach(e=>e.classList.remove("on"));b.classList.add("on");document.getElementById("l-"+b.dataset.l).classList.add("on")})</script>')
    open(out, 'w', encoding='utf-8').write(''.join(H)); print('저장', out)

if __name__ == '__main__': main()
