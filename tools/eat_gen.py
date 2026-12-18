# -*- coding: utf-8 -*-
"""가게 상세 머리 그림: 캐릭터 한 명이 그 가게의 대표 음식을 먹는 장면(2026-12-19 사용자 "고양이 그림말고 대표메뉴를 먹는 여러 캐릭터").
가게 이름에서 첫 대표 음식으로 잡히는 횟수가 많은 순(data/leads.db × worker/src/dishes.js)으로 N종, 캐릭터 12명을 돌려 가며 Grok 2D 방에 요청.
  /usr/bin/python3 tools/eat_gen.py [N=100]      # 없는 것만, 요청 사이 GROK_GAP 초(기본 120), 한도면 멈춤
  /usr/bin/python3 tools/eat_gen.py --push       # 긴 변 1200 으로 줄여 R2 honbap-files foods/eat/<번호>.jpg 에 올리고 worker/src/eats.js 를 만든다
결과 design/grok/eat/eNNN.jpg + eat.json(번호·음식·캐릭터)"""
import collections, json, os, re, sqlite3, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'design/grok/eat')
CHAT = 'b1995029-5959-4e4b-82ad-3859b7f903f8'
SKIP = {'테라', '김치', '도시락', '커피', '찌개'}   # 상표·반찬·뜻이 넓은 말
STYLE = ('그림 한 장만. 스타일 I(거친 붓 자국 손그림 질감·칼로 자른 듯 각진 색면·한쪽 주황 림 라이트와 반대쪽 청보라 그림자·군데군데 거친 잉크 윤곽선), '
         '배경은 밝고 따뜻한 식당 안(너무 어둡지 않게), 글자·숫자 없음, 털·옷은 깨끗하고 단정하게, 특정 작품 캐릭터 따라 하지 말 것.')


def ranked():
    js = open(os.path.join(ROOT, 'worker/src/dishes.js'), encoding='utf-8').read()
    keys = json.loads(re.search(r'DISH_KEYS\s*=\s*(\[.*?\]);', js, re.S).group(1))
    cnt = collections.Counter()
    for (name,) in sqlite3.connect(os.path.join(ROOT, 'data/leads.db')).execute('select name from leads'):
        t = re.sub(r'\s', '', name or '')
        for k, main in keys:
            if k in t:
                cnt[main] += 1
                break
    return [k for k, _ in cnt.most_common() if k not in SKIP]


def plan(n):
    p = os.path.join(OUT, 'eat.json')
    old = json.load(open(p, encoding='utf-8')) if os.path.exists(p) else []
    have = {e['name'] for e in old}
    for name in ranked():
        if len(old) >= n:
            break
        if name not in have:
            i = len(old) + 1
            old.append({'no': i, 'name': name, 'cast': '%02d' % ((i * 5) % 12 + 1)})   # 5 는 12 와 서로소 → 12명이 고르게 돈다
    json.dump(old, open(p, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    return old


def text(e, cast, dic):
    d = dic.get(e['name'], {})
    look = (d.get('sums') or {}).get('ko') or ''
    drink = e['name'] in ('맥주', '소주', '막걸리', '와인', '사케', '하이볼')
    if drink and e['cast'] in ('01', '02'):   # 수험생·새내기는 술 장면에 쓰지 않는다
        e['cast'] = '07'
    c = cast[e['cast']]
    act = '잔을 들어 한 모금 마시려 한다, 앞에 안주 한 접시' if drink else '한 입 먹으려는 순간, 행복한 얼굴'
    return (f"가게 상세 화면 머리 그림, 가로 16:9. 등장: {c['role']} = {c['cat']}, 눈 {c['eyes']}, 차림 {c['wear']}.\n"
            f"장면: {'술집 자리에서 혼자 ' + e['name'] + ' 한잔' if drink else '식당 탁자에서 혼자 먹는 ' + e['name']} — {look} {act}. "
            f"음식이 화면 앞쪽에 크게, 한국 식당에서 실제로 나오는 모습 그대로 잘 보이게. 인물은 상반신.\n{STYLE}")


def gen(n):
    os.makedirs(OUT, exist_ok=True)
    cast = {c['id']: c for c in json.load(open(os.path.join(ROOT, 'tools/cast.json'), encoding='utf-8'))}
    dic = {}
    for line in open(os.path.join(ROOT, 'foods/desc/dict.jsonl'), encoding='utf-8'):
        d = json.loads(line); dic[d['name']] = d
    for e in plan(n):
        dst = os.path.join(OUT, 'e%03d.jpg' % e['no'])
        if os.path.exists(dst):
            continue
        rq = dst[:-4] + '.md'
        open(rq, 'w', encoding='utf-8').write(text(e, cast, dic))
        time.sleep(int(os.environ.get('GROK_GAP', '120')))
        r = subprocess.run(['/usr/bin/python3', 'tools/grok_req.py', rq, dst, os.path.join(ROOT, 'design/grok/cast/%s_face.jpg' % e['cast']),
                            '--chat', CHAT, '--wait', '180'], cwd=ROOT, env=dict(os.environ, GROK_CDP_PORT='9251'), capture_output=True, text=True)
        for k in (2, 3, 4):   # 같은 그림이 여러 장 저장되면 하나만 남김
            x = dst[:-4] + '_%d.jpg' % k
            if os.path.exists(x):
                os.remove(x)
        print(e['no'], e['name'], e['cast'], 'exit', r.returncode, flush=True)
        if r.returncode == 3:
            print('LIMIT — 멈춤', flush=True); return 3
    return 0


def push():
    tmp = os.path.join(ROOT, 'build/eat'); os.makedirs(tmp, exist_ok=True)
    done = {}
    for e in json.load(open(os.path.join(OUT, 'eat.json'), encoding='utf-8')):
        src = os.path.join(OUT, 'e%03d.jpg' % e['no'])
        if not os.path.exists(src):
            continue
        small = os.path.join(tmp, '%d.jpg' % e['no'])
        if not os.path.exists(small):
            subprocess.run(['sips', '-Z', '1200', '-s', 'formatOptions', '78', src, '--out', small], capture_output=True)
            r = subprocess.run(['npx', 'wrangler', 'r2', 'object', 'put', 'honbap-files/foods/eat/%d.jpg' % e['no'], '--file', small,
                                '--content-type', 'image/jpeg', '--remote'], cwd=os.path.join(ROOT, 'worker'), capture_output=True, text=True)
            if r.returncode:
                os.remove(small); print('fail', e['no'], r.stderr[-200:]); continue
        done[e['name']] = e['no']
    open(os.path.join(ROOT, 'worker/src/eats.js'), 'w', encoding='utf-8').write(
        '// tools/eat_gen.py --push 가 만든다: 대표 음식(main) → 캐릭터가 그 음식을 먹는 장면 그림 번호(R2 foods/eat/<번호>.jpg)\n'
        'export const EATS = ' + json.dumps(done, ensure_ascii=False) + ';\n')
    print('올린 그림', len(done))


if __name__ == '__main__':
    if '--push' in sys.argv:
        push()
    else:
        sys.exit(gen(int(sys.argv[1]) if len(sys.argv) > 1 else 100))
