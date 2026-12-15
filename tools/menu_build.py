#!/usr/bin/python3
"""메뉴판 사진 → 영어·중국어·일본어 메뉴판(HTML). 전부 로컬.
  /usr/bin/python3 tools/menu_build.py <결과.html> <사진…> [--draw <그림 폴더>]
① 애플 비전 판독(menu_parse) ② GB10 젬마가 같은 사진을 따로 읽어 이름·가격 대조(다르면 '확인 필요')
③ 젬마가 이름·설명·선택 사항 번역 ④ 그림(있으면) ⑤ HTML. 새 모델 없음(GB10 Ollama gemma4:31b)."""
import sys, os, json, re, base64, subprocess, urllib.request, html, io
OLL = os.environ.get('HONBAP_OLLAMA', 'http://100.84.94.23:11434'); MODEL = 'gemma4:31b-it-qat'
HERE = os.path.dirname(os.path.abspath(__file__))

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
    T = {}; HG = re.compile('[가-힣]')
    RULE = ('한국 음식점 메뉴판을 외국인 손님용으로 번역해. 지어내지 말고 주어진 글만 옮겨. '
            '음식 이름(name)의 영어는 "로마자 이름 (짧은 뜻)" 꼴, 예: "Jjamppong (spicy seafood noodle soup)". 이름의 뜻은 함께 준 설명(desc)과 base 를 보고 정해 — 예: 설명에 고추가 나오면 고추 요리다. '
            '설명(desc)·안내 문장은 이름 꼴로 줄이지 말고 문장 그대로 옮겨. 가게 이름·지명은 로마자(영어)·가타카나(일본어)·로마자(중국어)로. 중국어는 간체. 번역문에 한글을 남기지 마. ')
    def tr(items, kind):
        q = RULE + ('입력의 각 항목에 대해 name·desc 를 번역. ' if kind == 'item' else '각 문구를 번역. ') + 'JSON 으로만: {"원문":{"en":"","zh":"","ja":""}} — name 과 desc 원문을 각각 키로. 원문 키는 글자 그대로.\n' + json.dumps(items, ensure_ascii=False)
        for _ in range(2):
            r = chat(q); bad = [k for k, v in r.items() if not isinstance(v, dict) or any(not isinstance(v.get(l), str) or not v[l] or HG.search(v[l]) for l in ('en', 'zh', 'ja'))]
            T.update({k: v for k, v in r.items() if k not in bad})
            if not bad: break
            q = RULE + '각 문구를 번역(번역문에 한글 금지). JSON 으로만: {"원문":{"en":"","zh":"","ja":""}}\n' + json.dumps(bad, ensure_ascii=False)
    for d in pages:
        tr([{'name': it['name'], 'desc': it['desc'], 'base': it['gloss_en'] if it['how'] == 'exact' else (it['match'] or '')} for it in d['items']], 'item')
        S = [it['section'] for it in d['items']] + [x for it in d['items'] for x in it['notes'] + [o['label'] for o in it['options']]] + [x for k, v in d['boxes'].items() for x in [k] + v]
        S = sorted({x for x in S if x and x not in T})
        if S: tr(S, 'text')
        print('번역', len(T), flush=True)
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
