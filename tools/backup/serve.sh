#!/bin/zsh
# 보조 서버 실행(M6): 본 서버와 같은 코드(worker/src)를 이 기계의 사본 DB·그림으로 돌린다. 127.0.0.1:8793.
# 바깥 주소(Tailscale Funnel)는 이 포트가 아니라 앞문 front.mjs(8794)로 넘긴다 — 8793 을 바깥에 직접 열지 말 것(/cdn-cgi 에 사본 DB 를 보는 개발 도구가 있다).
export PATH=/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:$PATH
ROOT=${0:A:h:h:h}; ST=$ROOT/data/backup
mkdir -p $ST/state
[ -s $ST/key ] || (umask 077; openssl rand -hex 24 > $ST/key)
PUB=$(cat $ST/public_base 2>/dev/null)
PV=(); [ -n "$PUB" ] && PV=(--var "PUBLIC_BASE:$PUB")
# 앞문(8794): 바깥 요청은 여기만 거친다 — 이미 떠 있으면 새로 띄우지 않는다
lsof -nP -iTCP:8794 -sTCP:LISTEN >/dev/null 2>&1 || (nohup node $ROOT/tools/backup/front.mjs >> $HOME/logs/honbap/backup-front.log 2>&1 &)
cd $ROOT/worker
echo $$ > $ST/serve.pid
exec npx wrangler dev -c wrangler.backup.toml --local --persist-to $ST/state --ip 127.0.0.1 --port 8793 \
  --var BACKUP_KEY:$(cat $ST/key) $PV --show-interactive-dev-session=false
