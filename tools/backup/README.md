# 보조 서버 (M6) — Cloudflare 가 안 될 때 쓰는 사본

본 서버 = Cloudflare Worker `honbap-api`(D1 `honbap-db`, R2). 보조 서버 = 같은 코드(`worker/src`)를 M6 에서 `wrangler dev --local` 로 돌리는 사본.

| 무엇 | 어디 |
|---|---|
| 실행 | `tools/backup/serve.sh` → 서버 127.0.0.1:**8793** (설정 `worker/wrangler.backup.toml`, `BACKUP="1"`) + 앞문 `front.mjs` 127.0.0.1:**8794** |
| 사본 데이터 | `data/backup/state/`(D1 사본 + 그림, git 제외) · 열쇠 `data/backup/key` · 바깥 주소 `data/backup/public_base` |
| 맞추기 | `python3 tools/backup/sync.py [--no-db] [--no-img]` — 매일 04:20(launchd) |
| 자동 실행 | `tools/launchd/com.talkverse.honbap-backup.plist`(서버, 죽으면 다시 뜸) · `…-backup-sync.plist`(매일 맞추기) |
| 로그 | `~/logs/honbap/backup-serve.log` · `backup-sync.log` |

## 보조 서버가 하는 일
- **읽기는 전부** 본 서버와 같다(가게·검색·추천·음식 사전·그림). 자료는 마지막으로 맞춘 때(하루 한 번) 기준.
- **쓰기는 5가지만** 받는다: `/rate` `/report` `/visit` `/usage` `/profile`(기기 ID 로 하는 것). 사본 DB 에 넣고 `backup_journal` 에 적어 두었다가, 다음 `sync.py` 가 본 서버로 다시 보낸 뒤에만 사본을 덮어쓴다(본 서버가 아직 안 되면 덮어쓰지 않고 멈춤).
- 로그인·가입·결제·사진 올리기·제휴 요청·QR 연결은 `503 backup_readonly`. `/admin/*` 은 없음. 사업자등록증(R2 `honbap-biz`)은 사본에 두지 않는다. **계정·로그인·키·신청서·결제·제한 기록 표(`sync.py` 의 `SECRET_TABLES`)는 사본에 넣지 않는다**(표만 빈 채로). 앱도 로그인 토큰을 보조 서버로 보내지 않고, 앞문이 `authorization` 헤더를 지운다.
- `/backup/*` 는 `x-backup-key`(data/backup/key)가 맞을 때만 — 그림 넣기·기록 꺼내기용.

## 처음 켜기 (사용자가 해야 하는 것)
1. 자동 실행 등록(세션 권한으로는 막힘):
   `cp tools/launchd/com.talkverse.honbap-backup*.plist ~/Library/LaunchAgents/ && launchctl bootstrap gui/501 ~/Library/LaunchAgents/com.talkverse.honbap-backup.plist && launchctl bootstrap gui/501 ~/Library/LaunchAgents/com.talkverse.honbap-backup-sync.plist`
2. 바깥 주소 열기 — Cloudflare 를 거치지 않는 길이어야 한다(Cloudflare Tunnel·honbob.app 주소는 같이 죽는다). Tailscale Funnel:
   관리 콘솔에서 Funnel 을 켠 뒤(Tailscale 관리 콘솔의 Funnel 설정) `/Applications/Tailscale.app/Contents/MacOS/Tailscale funnel --bg 8794` — **2026-12-27 켬**: https://talkverse-m6.taile78775.ts.net (재부팅 뒤에도 유지)
   ⚠ **8794(앞문 `front.mjs`)로만 연다. 8793 을 직접 열면 안 된다** — `wrangler dev` 는 `/cdn-cgi/explorer` 로 사본 DB(사장님 계정 포함)를 그대로 보여 준다. 앞문은 서버가 쓰는 경로만 통과시키고 `/cdn-cgi`·`/backup`·`/admin` 은 404.
   → 주소 `https://talkverse-m6.taile78775.ts.net`
3. 그 주소를 `data/backup/public_base` 에 한 줄로 적고 서버를 다시 띄움(그림 주소가 바깥 주소로 나간다), `config/dart_defines.json` 에 `"HONBAP_API_BACKUP": "<주소>"` 를 넣고 **앱을 새로 빌드**해야 손님 앱이 자동으로 넘어간다(`ApiStoreRepository._withBackup`: 본 서버가 응답 없거나 500 이상이면 5분 동안 보조 서버로).

## 보조 서버로 안 되는 것
- `honbob.app` 주소(QR 스티커의 `honbob.app/q/…`, 정책 페이지)는 DNS 가 Cloudflare 라 같이 멈춘다 — 보조 서버로는 못 살린다.
- 이미 깔린 앱(빌드 47 이하)은 보조 주소를 모른다.
- M6 가 꺼져 있거나 집 인터넷이 끊기면 보조 서버도 없다.
