#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""M4 `~/honbap-server/data` 를 PC `E:\\honbap\\data` 로 보관(2026-12-08 사용자 지시 "data 를 E: 로 옮기고 path 수정", M4 디스크 확보).

스크립트는 M4 에서 로컬 파일(SQLite leads.db·상가정보 JSON)을 읽고 쓰므로 M4 에는 **작업본만** 남긴다:
  - sdsc/<가장 최근 날짜>/ (plan·leads_build 가 읽는 것, ~470MB) · leads.db · centers.json
나머지는 PC 가 원본:
  - 지난 상가정보 수거본(sdsc/<날짜>/)은 PC 로 올리고, 파일 수·바이트 합이 같으면 M4 에서 지운다.
  - leads.db·centers.json·최근 수거본은 PC 에 사본을 덮어쓴다(M4 에서 지우지 않음).
주간 동기화(launchd com.talkverse.honbap-sync) 맨 끝에서 실행. M4 → PC 는 ssh 별칭 `pc`(scp).

  python3 -I tools/archive_to_pc.py            # 올리고 검증된 옛 수거본은 M4 에서 삭제
  python3 -I tools/archive_to_pc.py --keep     # 올리기·검증만(삭제 안 함)
  python3 -I tools/archive_to_pc.py --status   # M4·PC 의 날짜별 파일 수·크기 비교만
"""
import base64, os, re, shutil, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, 'data')
SDSC = os.path.join(DATA, 'sdsc')
PC = 'pc'
PC_DIR = r'E:\honbap\data'          # PowerShell 경로
PC_SCP = 'E:/honbap/data'           # scp 경로


def ps(script):
    b64 = base64.b64encode(("$ProgressPreference='SilentlyContinue';" + script).encode('utf-16-le')).decode()
    r = subprocess.run(['ssh', '-o', 'BatchMode=yes', '-o', 'ConnectTimeout=20', PC, 'powershell -NoProfile -EncodedCommand ' + b64],
                       capture_output=True, text=True, timeout=600)
    if r.returncode != 0:
        raise SystemExit('PC 접속 실패: ' + r.stderr.strip()[-300:])
    return [l.strip() for l in r.stdout.splitlines() if l.strip() and not l.startswith('#< CLIXML') and not l.startswith('<Objs')]


def local_stat(path):
    n = b = 0
    if os.path.isfile(path):
        return 1, os.path.getsize(path)
    for d, _, fs in os.walk(path):
        for f in fs:
            n += 1; b += os.path.getsize(os.path.join(d, f))
    return n, b


def pc_stat(rel):
    p = PC_DIR + '\\' + rel.replace('/', '\\')
    out = ps("if(Test-Path '%s'){$f=@(Get-ChildItem -LiteralPath '%s' -Recurse -File -Force);$s=($f|Measure-Object Length -Sum).Sum;if(-not $s){$s=0};\"$($f.Count) $s\"}else{'-1 0'}" % (p, p))
    a, b = out[-1].split()
    return int(a), int(b)


def upload(rel):
    """rel = data 아래 상대 경로(파일 또는 폴더). 올린 뒤 (파일 수, 바이트)가 같은지 돌려준다."""
    src = os.path.join(DATA, rel)
    want = local_stat(src)
    if pc_stat(rel) == want and os.path.isdir(src):
        return True  # 폴더는 이미 같으면 건너뜀(파일은 내용이 바뀌어도 크기가 같을 수 있어 늘 다시 올림)
    parent = os.path.dirname(rel)
    ps("New-Item -ItemType Directory -Force -Path '%s' | Out-Null" % (PC_DIR + ('\\' + parent.replace('/', '\\') if parent else '')))
    dst = '%s:%s/%s' % (PC, PC_SCP, parent + '/' if parent else '')
    for _ in range(3):
        r = subprocess.run(['scp', '-q', '-r', '-o', 'BatchMode=yes', src, dst])
        if r.returncode == 0 and pc_stat(rel) == want:
            return True
    return False


def dates():
    return sorted(d for d in os.listdir(SDSC) if re.fullmatch(r'\d{4}-\d{2}-\d{2}', d)) if os.path.isdir(SDSC) else []


def main():
    keep = '--keep' in sys.argv
    ds = dates()
    if '--status' in sys.argv:
        for d in ds:
            print(d, '로컬', local_stat(os.path.join(SDSC, d)), 'PC', pc_stat('sdsc/' + d))
        for f in ('leads.db', 'centers.json'):
            print(f, '로컬', local_stat(os.path.join(DATA, f)), 'PC', pc_stat(f))
        return
    bad = 0
    for f in ('leads.db', 'centers.json'):
        if os.path.exists(os.path.join(DATA, f)):
            ok = upload(f); bad += not ok
            print('사본', f, 'OK' if ok else '실패', flush=True)
    full = [d for d in ds if local_stat(os.path.join(SDSC, d))[0] > 0]
    latest = full[-1] if full else None
    for d in ds:
        n, b = local_stat(os.path.join(SDSC, d))
        if n == 0:  # 빈 폴더(수거 실패 흔적)
            if d != latest and not keep:
                shutil.rmtree(os.path.join(SDSC, d))
            continue
        ok = upload('sdsc/' + d); bad += not ok
        print('수거본', d, n, '개', b, 'bytes', 'OK' if ok else '실패', flush=True)
        if ok and d != latest and not keep:
            shutil.rmtree(os.path.join(SDSC, d))
            print('  M4 에서 삭제', d, flush=True)
    if bad:
        raise SystemExit('올리지 못한 것 %d개 — M4 원본은 그대로 둠' % bad)


if __name__ == '__main__':
    main()
