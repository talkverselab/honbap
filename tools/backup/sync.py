#!/usr/bin/env python3
"""보조 서버 사본 맞추기(M6). 순서:
 1) 보조 서버가 받아 둔 쓰기(backup_journal)를 본 서버로 다시 보낸다 — 본 서버가 안 되면 여기서 멈춘다(사본을 덮어쓰지 않음).
 2) 본 DB(D1 honbap-db)를 내려받아 새 사본을 만들고 바꿔 끼운 뒤 보조 서버를 다시 띄운다.
 3) 음식 그림 가운데 사본에 없는 것만 본 서버에서 받아 넣는다.
사용: python3 tools/backup/sync.py [--no-db] [--no-img]
"""
import json, os, re, shutil, signal, subprocess, sys, time, urllib.request, urllib.error
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ST = os.path.join(ROOT, 'data', 'backup'); W = os.path.join(ROOT, 'worker')
LOCAL = 'http://127.0.0.1:8793'; PROD = 'https://api.honbob.app'
ENV = dict(os.environ, PATH='/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:' + os.environ.get('PATH', ''))
KEY = open(os.path.join(ST, 'key')).read().strip() if os.path.exists(os.path.join(ST, 'key')) else ''

def http(url, method='GET', data=None, headers=None, timeout=30):
    r = urllib.request.Request(url, data=data, method=method, headers={'user-agent': 'honbap-backup-sync', **(headers or {})})
    with urllib.request.urlopen(r, timeout=timeout) as f:
        return f.status, f.read()

def local(path, method='GET', data=None, ctype=None):
    h = {'x-backup-key': KEY}
    if ctype: h['content-type'] = ctype
    return http(LOCAL + path, method, data, h)

def up():
    try: return http(LOCAL + '/', timeout=5)[0] == 200
    except Exception: return False

def wait_up(sec=90):
    for _ in range(sec):
        if up(): return True
        time.sleep(1)
    return False

def replay():
    """보조 서버가 받은 쓰기를 본 서버로. 다 보내면 True, 본 서버가 안 되면 False."""
    if not up(): return True
    while True:
        r = replay_once()
        if r is not None: return r

def replay_once():
    """한 번에 500건. 더 남았으면 None, 끝났으면 True, 본 서버 사정으로 멈췄으면 False."""
    try: rows = json.loads(local('/backup/journal')[1])
    except urllib.error.HTTPError: return True   # 표가 아직 없음 = 받은 것 없음
    if not rows: return True
    done = 0
    for r in rows:
        try:
            http(PROD + r['path'], 'POST', r['body'].encode(), {'content-type': 'application/json'})
        except urllib.error.HTTPError as e:
            if e.code >= 500 or e.code == 429: break          # 본 서버 사정 → 다음에 다시
            print('  버림', r['id'], r['path'], e.code)          # 4xx = 내용이 잘못된 요청, 다시 보내도 같음
        except Exception:
            break
        done = r['id']
    if done: local('/backup/journal/done', 'POST', json.dumps({'upto': done}).encode(), 'application/json')
    print(f'다시 보냄: {sum(1 for r in rows if r["id"] <= done)}/{len(rows)}')
    if done != rows[-1]['id']: return False
    return None if len(rows) >= 500 else True

def run(*a):
    r = subprocess.run(a, cwd=W, env=ENV, capture_output=True, text=True)
    if r.returncode: sys.exit('실패: ' + ' '.join(a[:6]) + '\n' + (r.stderr or r.stdout)[-1500:])
    return r.stdout

# 보조 서버는 손님 화면 읽기와 평가·방문만 받는다 → 계정·로그인·키·신청서·결제·제한 기록은 사본에 넣지 않는다(표는 빈 채로 둠)
SECRET_TABLES = ('owners', 'sessions', 'config', 'admin_key', 'oauth_flow', 'registrations', 'partner_requests', 'ad_requests', 'orders', 'rate_limits', 'reports', 'devices')
def scrub(dump):
    pat = re.compile(r'^INSERT INTO "?(' + '|'.join(SECRET_TABLES) + r')"?[ (]', re.I)
    tmp = dump + '.tmp'; cut = 0
    with open(dump, encoding='utf-8') as f, open(tmp, 'w', encoding='utf-8') as o:
        for line in f:
            if pat.match(line): cut += 1
            else: o.write(line)
    os.replace(tmp, dump)
    print('사본에서 뺀 줄(계정·키·신청서 등):', cut)

def sync_db():
    dump = os.path.join(ST, 'dump.sql'); new = os.path.join(ST, 'state.new'); cur = os.path.join(ST, 'state')
    if os.path.exists(dump): os.remove(dump)
    run('npx', 'wrangler', 'd1', 'export', 'honbap-db', '--remote', '--output', dump)
    scrub(dump)
    shutil.rmtree(new, ignore_errors=True)
    run('npx', 'wrangler', 'd1', 'execute', 'honbap-db', '-c', 'wrangler.backup.toml', '--local', '--persist-to', new, '--file', dump, '--yes')
    was_up = up(); pid = None
    try: pid = int(open(os.path.join(ST, 'serve.pid')).read())
    except Exception: pass
    if was_up and pid:
        try: os.kill(pid, signal.SIGTERM)
        except ProcessLookupError: pass
        time.sleep(3)
    r2_old = os.path.join(cur, 'v3', 'r2')
    if os.path.isdir(r2_old): shutil.move(r2_old, os.path.join(new, 'v3', 'r2'))    # 그림 사본은 그대로 가져감
    shutil.rmtree(cur, ignore_errors=True); os.rename(new, cur); os.remove(dump)
    print('DB 사본 바꿈', time.strftime('%F %T'))
    if was_up and not wait_up(): print('⚠ 보조 서버가 다시 뜨지 않음 — launchd 가 없으면 tools/backup/serve.sh 를 직접 실행')

def sync_img():
    if not wait_up(5): print('그림: 보조 서버가 꺼져 있어 건너뜀'); return
    keys = set()
    idx = json.load(open(os.path.join(ROOT, 'foods', 'desc', 'img_index.json')))
    keys |= {r['image'] for r in idx if r.get('image')}
    eats = open(os.path.join(W, 'src', 'eats.js'), encoding='utf-8').read()
    keys |= {f'foods/eat/{n}.jpg' for n in re.findall(r'":\s*(\d+)', eats)}
    add = miss = 0
    for k in sorted(keys):
        if json.loads(local('/backup/has?key=' + k)[1])['has']: continue
        try: body = http(f'{PROD}/files/{k}')[1]
        except Exception: miss += 1; continue
        local('/backup/file?key=' + k, 'PUT', body, 'image/jpeg'); add += 1
    print(f'그림: 전체 {len(keys)}, 새로 넣음 {add}, 본 서버에서 못 받음 {miss}')

if __name__ == '__main__':
    os.makedirs(ST, exist_ok=True)
    if not replay(): sys.exit('본 서버로 다시 보내지 못한 쓰기가 남아 있어 사본을 덮어쓰지 않습니다.')
    if '--no-db' not in sys.argv: sync_db()
    if '--no-img' not in sys.argv: sync_img()
