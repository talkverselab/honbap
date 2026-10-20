# -*- coding: utf-8 -*-
"""맥미니 전용 Chrome(원격 디버깅 127.0.0.1:9222, 프로필 ~/chrome-grok, 한자 세션과 공유)의 Grok 에
그림 프롬프트를 보내고 생성된 이미지를 내려받는다. 한자 `~/Hanja/tools/grok_cdp.py` 와 같은 방식.

  /usr/bin/python3 tools/grok_imagine.py <프롬프트 파일…> [--out design/grok/out] [--wait 150]

새 탭을 하나 열어(https://grok.com/) 그 탭에서 순서대로 보낸다. 프롬프트마다 새 이미지가 뜰 때까지 기다렸다가
<img> 를 base64 로 받아 <out>/<프롬프트이름>_<n>.jpg 로 저장한다.
"""
import json, os, sys, time, urllib.request
import websocket

BASE = 'http://127.0.0.1:9222'


class CDP:
    def __init__(self, t):
        self.ws = websocket.create_connection(t['webSocketDebuggerUrl'], timeout=120, suppress_origin=True); self.i = 0

    def call(self, method, **params):
        self.i += 1; self.ws.send(json.dumps({'id': self.i, 'method': method, 'params': params}))
        while True:
            m = json.loads(self.ws.recv())
            if m.get('id') == self.i:
                return m.get('result', m)

    def ev(self, js):
        r = self.call('Runtime.evaluate', expression=js, returnByValue=True, awaitPromise=True)
        return r.get('result', {}).get('value', r)


FIND = r"""(()=>{const c=[...document.querySelectorAll('[contenteditable="true"].ProseMirror,[contenteditable="true"],textarea')].filter(e=>e.offsetParent);return c.length?c[0]:null})()"""
# 생성 결과 이미지: 충분히 크고(>=400px) 화면에 보이는 것만
IMGS = r"""(()=>[...document.querySelectorAll('img')].filter(i=>i.naturalWidth>=400&&i.offsetParent).map(i=>i.currentSrc||i.src))()"""


def new_tab():
    req = urllib.request.Request(BASE + '/json/new?https://grok.com/', method='PUT')
    t = json.load(urllib.request.urlopen(req))
    time.sleep(6)
    return t


def fetch_bytes(c, url):
    """페이지 안 fetch 는 assets.grok.com 이 403(CORS) → 탭의 쿠키를 받아 파이썬으로 내려받는다."""
    ck = c.call('Network.getCookies', urls=[url]).get('cookies', [])
    req = urllib.request.Request(url, headers={
        'Cookie': '; '.join(f"{x['name']}={x['value']}" for x in ck),
        'User-Agent': c.ev('navigator.userAgent'), 'Referer': 'https://grok.com/', 'Accept': 'image/*'})
    return urllib.request.urlopen(req, timeout=60).read()


def run(prompt_files, out, wait):
    os.makedirs(out, exist_ok=True)
    t = new_tab()
    c = CDP(t)
    c.call('Page.bringToFront')
    seen = set(c.ev(IMGS) or [])
    for pf in prompt_files:
        name = os.path.splitext(os.path.basename(pf))[0]
        text = open(pf, encoding='utf-8').read().strip()
        ok = c.ev("(()=>{const e=%s;if(!e)return 'no input';e.focus();return e.tagName})()" % FIND)
        if ok == 'no input':
            print(name, '입력창 없음 — 로그인/화면 확인 필요'); return
        c.call('Input.insertText', text=text)
        time.sleep(1)
        for typ in ('keyDown', 'keyUp'):
            c.call('Input.dispatchKeyEvent', type=typ, key='Enter', code='Enter', windowsVirtualKeyCode=13, nativeVirtualKeyCode=13)
        print(name, '전송', time.strftime('%H:%M:%S'), flush=True)
        got = []
        t0 = time.time()
        while time.time() - t0 < wait:
            time.sleep(8)
            cur = [u for u in (c.ev(IMGS) or []) if u not in seen]
            if cur and len(cur) == len(got) and cur == got:
                break  # 더 늘지 않으면 끝난 것
            got = cur
        if not got:
            tail = c.ev("document.body.innerText.slice(-300)")
            print(name, '이미지 없음. 화면 끝:', (tail or '')[:300].replace('\n', ' '), flush=True)
            continue
        for i, u in enumerate(got, 1):
            try:
                b = fetch_bytes(c, u)
                p = os.path.join(out, f'{name}_{i}.jpg')
                open(p, 'wb').write(b)
                print('  저장', p, flush=True)
            except Exception as e:
                print('  실패', u[:80], e, flush=True)
            seen.add(u)
        time.sleep(3)
    print('탭 URL:', c.ev('location.href'))


if __name__ == '__main__':
    a = sys.argv[1:]
    out = 'design/grok/out'; wait = 150
    if '--out' in a:
        i = a.index('--out'); out = a[i + 1]; del a[i:i + 2]
    if '--wait' in a:
        i = a.index('--wait'); wait = int(a[i + 1]); del a[i:i + 2]
    run(a, out, wait)
