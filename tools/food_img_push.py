# -*- coding: utf-8 -*-
"""잘라 둔 그림(<dir>/cut/<이름>.jpg)을 R2 honbap-files 의 foods/<번호>.jpg 로 올리고 번호표를 늘린다.
  /usr/bin/python3 tools/food_img_push.py design/grok/food_drink [--skip 이름,이름] [--source 태그] [--dry]
번호는 img_index.json 의 마지막 번호 다음부터. 이미 번호표에 있는 이름은 건너뜀. 끝나면 R2 foods/index.json 도 갱신.
그 뒤 tools/foods_dict.py --push 로 D1 foods.img 를 채운다."""
import json, os, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
IDX = os.path.join(ROOT, 'foods', 'desc', 'img_index.json')

def arg(name, default=''):
    return sys.argv[sys.argv.index(name) + 1] if name in sys.argv else default

def put(key, path, ctype):
    subprocess.run(['npx', 'wrangler', 'r2', 'object', 'put', f'honbap-files/{key}', '--file', path,
                    '--content-type', ctype, '--remote'], cwd=os.path.join(ROOT, 'worker'), check=True,
                   stdout=subprocess.DEVNULL)

def main():
    d = os.path.join(ROOT, sys.argv[1], 'cut')
    skip = set(filter(None, arg('--skip').split(',')))
    source = arg('--source', 'grok-style-i-' + os.path.basename(sys.argv[1]))
    idx = json.load(open(IDX, encoding='utf-8'))
    have = {r['name'] for r in idx}
    no = max(r['no'] for r in idx)
    names = sorted(f[:-4] for f in os.listdir(d) if f.endswith('.jpg'))
    new = []
    for n in names:
        if n in have or n in skip: continue
        no += 1
        new.append({'no': no, 'name': n, 'name_en': '', 'kind': 'dish', 'same': [], 'image': f'foods/{no}.jpg', 'source': source})
    print('올릴 그림', len(new), '· 건너뜀', len(names) - len(new))
    if '--dry' in sys.argv: return
    for r in new:
        put(r['image'], os.path.join(d, r['name'] + '.jpg'), 'image/jpeg')
        idx.append(r)
        json.dump(idx, open(IDX, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)  # 중간에 끊겨도 올린 만큼 기록
        print(r['no'], r['name'], flush=True)
    put('foods/index.json', IDX, 'application/json')
    print('완료, 마지막 번호', no)

if __name__ == '__main__':
    main()
