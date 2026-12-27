# ▶ 2026-12-27 18:40 멈춤(계정 이동) — 재개하면 여기부터
**하던 일**: 사용자 지시 「사업자를 위한 QR 만들기·상품 만들기·메뉴판 번역하기 등등 다 빌드해서 리뷰받아」 + 「한자 세션 리뷰 크롬 공유받아 채널 하나 받아 앱 리뷰, 깃허브 잠깐 공개 가능」.
**끝난 것**
- 빌드 48(보조 서버 전환 포함): 안드로이드 Zealot(https://apps.talkverse.uk/oLd9Y/1566)·PC 백업·TestFlight 업로드 완료, 커밋 f27acdd 푸시(저장소는 이미 공개).
- 보조 서버: https://talkverse-m6.taile78775.ts.net 정상(그림 1,735장 전부). M6 에서 nohup 으로 도는 중(wrangler dev 8793 + front.mjs 8794 + Tailscale Funnel) — 멈추지 않았음. launchd 등록은 사용자 몫.
- 사장님 기능 서버 쪽 **코드만 작성(미배포·미커밋)**: `worker/src/index.js` 의 "사장님 메뉴(상품)·외국어 메뉴판" 블록 — `GET/POST /owner/menus`, `POST /qr/create`, `/q/<번호>` 메뉴판(30개 언어 고르기), `/q/<번호>/print`(A4 인쇄·PDF 저장), `/q/<번호>/qr.svg`. QR 생성기 `worker/src/vendor/qrcode.js`(MIT). `site/src/index.js` 는 ?l= 이 넘어가게 고침. 마이그레이션 `worker/migrations/0012_owner_menu.sql` 은 **본 D1 에 적용함**(menus 에 names·dish·how·sort·note 칸 추가). `wrangler deploy --dry-run` 통과.
**다음 순서**
1. `cd worker && npx wrangler deploy`, `cd site && npx wrangler deploy` → 시험 가게로 /owner/menus 저장·/q/<번호>·print·qr.svg 확인(사장님 계정 토큰 필요 — 시험 계정으로).
2. 앱: `pubspec.yaml` 에 `qr_flutter` 추가, 화면 3개 — 메뉴·상품 관리(`menu_edit_screen.dart`: 이름·가격·1인 대표·사이드·영어 이름, 저장하면 번역 결과 how=dict/part/owner/roman 표시), 외국어 메뉴판 미리보기(언어 고르기 + 인쇄 페이지 열기), QR 만들기(`qr_make_screen.dart`: 문/테이블 → `/qr/create` → QR 표시). `owner_home_screen.dart` 가게 카드에 단추, `api_store_repository.dart`·`store_repository.dart` 에 `ownerMenus`·`saveOwnerMenus`·`createQr`. 새 문구는 en·ko + 나머지 28개 언어(하위 에이전트 fable).
3. 빌드 49(안드로이드 split-per-abi → 에뮬레이터 확인 → Zealot·PC 백업, iOS `tools/ios_release.sh`), 커밋·푸시.
4. 리뷰: 한자 세션 답 — M6 크롬 CDP 9222(프로필 ~/chrome-grok-hanja2), Claude Duet. 새 채널 "혼밥-앱리뷰" 를 만들고 자기 탭을 따로 열어(`curl -X PUT "http://127.0.0.1:9222/json/new?<채널URL>"`) `~/Hanja/tools/grok_cdp.py send/read <chan_id>` 로 요청. 한자리뷰 탭(chan_01UzzBQNhCV9NbP8yJM8w2Qu)·grok.com 탭은 건드리지 말 것, 크롬은 끄지 말 것. 요청문: 저장소 talkverselab/honbap(main), 빌드 49, 파일·행 근거, 확인/추정 구분, 채널에 표로.
**메모할 해석**: 「상품 만들기」= 가게 메뉴(상품) 등록으로 봄 → QUESTIONS.md 36 에 적을 것(아직 안 적음). 인쇄용 메뉴판은 PDF 파일 생성이 아니라 인쇄 페이지(브라우저에서 PDF 저장).

# 혼술혼밥 — 세션 인계 (2026-10-21 밤, Claude 자율 작업)

규칙·구조·결정은 `CLAUDE.md`, 사용자에게 물을 것은 `QUESTIONS.md`. 이 파일은 "지금 어디까지 왔고 다음에 뭘 하면 되는지".

## 재시작 인계 (2026-12-25, world 계정으로 이전 — 맥미니6 전달문)
**2026-12-26 lab 계정으로 다시 이전(맥미니6 전달문 `RELAY_stop_lab_20261226.md`)**: 멈출 때 하던 일·하위 에이전트·백그라운드 작업 없음. 재개하면 새로 할 일은 없고 아래 "사용자 답 대기" 세 가지를 기다린다. 빌드·커밋 안 함(작업 트리 그대로).
"재개" 라고 오면 여기부터. 돌고 있던 하위 에이전트·백그라운드 작업은 없음(모두 끝난 뒤 멈춤).
- **끝난 것**: ① 서버 문구(추천 이유·배지·장소 종류) 28개 언어 번역 ② 언어별 음식 이름(1,696종 × 29개 언어 점검, 약 6,800개 수정) — D1 올림·서버 배포 완료(버전 1a3861a2), 실제 응답 확인. 방법·파일은 `CLAUDE.md` 맨 끝 두 단락. ③ 영업 동선 아티팩트: 대구 5일 중 1·2·5일차만 "이번에 도는 날"(`sales_routes.py` 의 `GO`), 부산 38일(남포동 먼저), 서울 11일.
- **앱 코드 고침, 빌드 안 함**: `lib/data/api_store_repository.dart` 가 화면 언어(dl)를 모든 요청에 붙임 → 추천 이유·배지 번역은 새 빌드부터 보임. **빌드는 사용자가 「빌드」라고 할 때만.** 커밋도 안 함(작업 트리에 그대로).
- klein 451장 비교 끝(12-25): 무작위 24장 중 8장이 음식이 틀리거나 재료가 빠짐 → 앱은 Grok 그림 유지, 기록 GB10 `FOOD4_DONE.txt`.
- **결정·적용 끝(12-25)**: 한국 음식 이름 = 한국 정부 기준(훈령 제520호 제10조·별표 4·6), 중국어 간체·번체만 중국 기준(김치 = 泡菜). 영어·일본어 대조와 서버 배포 끝.
- **사용자 답 대기**: 제휴 상품 가격 4가지(`QUESTIONS.md` 34) / 대구에서 뺀 수성못·안지랑·계명대 성서를 보류로 되살릴지 / 부산 해운대·광안리를 앞으로 당길지.

## 서버 이전 M4 → M6 (2026-12-08)
- 끝난 것: M4 `~/honbap-server/data` 전체(142개 파일, 3,627,052,065 bytes)를 PC `E:\honbap\data` 로 복사, 폴더별 파일 수·바이트 일치 확인. M6 `~/honbap/data` 에 작업본(최근 수거본·leads.db·centers.json), `bin/vision-ocr` 빌드, M6 에서 `sdsc_sync.py stats`·`leads_build.py stats`·`register_worker.py`·`archive_to_pc.py --keep` 실행 확인.
- **남은 것**: ① M6 launchd 등록(세션 권한으로 막힘 — 사용자가 `cp ~/honbap/tools/launchd/*.plist ~/Library/LaunchAgents/ && for n in register sync; do launchctl bootstrap gui/501 ~/Library/LaunchAgents/com.talkverse.honbap-$n.plist; done`) ② 그 뒤 M4 쪽 launchd 두 개 내림 + `~/honbap-server` 삭제(M4 세션 몫, 통보함) ③ 다음 일요일 03:00 뒤 `~/logs/honbap/sync.log` 로 M6 첫 동기화·PC 보관 확인.

## 최신 (2026-12-03 세션 닫음)
- 마지막 배포 = **빌드 23**(versionCode 2023, Zealot https://apps.talkverse.uk/oLd9Y/709, PC `D:\OneDrive\app project\honbap\honbap-latest.apk` 크기 확인). 화면 톤 3안 쿨 오프화이트, 앱 안 그림 = 큰 자리 입체·작은 자리 평면 섞어 씀(임시), 빈 화면에 안내·버튼.
- 다음 할 일:
  1. **사용자가 Grok 한도가 풀리면 그림을 따로 자세히 요청할 예정** → 받은 그림을 `assets/illust/NN.jpg` 같은 번호로 바꾸고 빌드(위젯·번호 표는 `CLAUDE.md` "앱 안 그림").
  2. AI 추천 화면 머리 그림이 커서 목록이 밀림 → 사용자가 폰에서 보고 줄일지 결정(제안만 해 둠).
  3. Grok UX 리뷰 남은 것(`design/grok/uxui/01_review_reply.md`): 역할 선택 뒤 첫 진입 한 줄 안내, 긍정 평가 버튼만 주황 강조, 필터 칩 접기, 상세 "인증 전" 문구 줄이기.
  4. 이전부터 열린 것: App Store Connect 레코드(QUESTIONS 23), 구글 Places 키(QUESTIONS 15), 토스 실키, M4 일요일 동기화가 삭제된 `_KEYS.env` 를 읽어 멈췄는지 확인(Doppler 로 바꿔야 할 수 있음).
- 지도 질문(12-01) 답: 네이버 지도 유지가 맞음(무료 한도 넉넉, 길찾기는 네이버·카카오맵·T맵 앱 링크).

## 지금 상태
- 앱(안드로이드, Zealot "혼술혼밥"): 온보딩 → 지도(네이버, 제휴만 고양이 마크) / AI 추천("뭐 먹지" 광고 상위) / 내 기록장(포인트·배지·단골 지도·간 곳·사장님 등록·광고 신청). 가게 상세 = 장면 그림·약속 3가지·1인 메뉴(추정 표시)·메뉴판 사진·평가·네이버 리뷰·길찾기 3종·간 곳 기록·신고.
- 릴리스 키로 서명(빌드 12~, versionCode 2000+n, split-per-abi arm64). 키 `~/honbap-keys/` — PC 백업 아직(PC 꺼짐).
- DB(Supabase 공용): 가게 5,780 자동(상가정보 4,732 + 카카오 직영 1,596, 중복 548 draft) + 후보(네이버·카카오 키워드, import_candidates 로 추가) · 영업 리스트 495,830 · 키워드 18k+ · 메뉴(브랜드 8종 추정가).
- 맥 launchd: 등록 워커 5분 / 주간 동기화 일요일 03:00 (`~/bin/od-run` 필수).
- 콜드스타트 페이지 https://talkverse.uk/honbap/coldstart/

## 다음에 할 일(순서 제안)
1. 네이버 키워드 수집(`data/place_search_naver.log`) 끝났는지 → `rpc('import_candidates')` 로 후보 올리기(이미 한 번 돌렸으면 결과 수 확인).
2. PC 켜지면: `~/honbap-keys/` → `D:\OneDrive\app project\honbap\keys\`, APK → `honbap-latest.apk`, `data/sdsc/*.gz` → `D:\api_db\sdsc\`.
3. QUESTIONS.md 답 받기(캐릭터 이름·아이콘·가입비 N·광고 단가).
4. 등록 워커에 메뉴판 비전 추출 붙이기(PC vLLM 우선, 맥 Ollama `qwen2.5vl:7b` 폴백) → `honbap_menus` + Claude 대표 메뉴 판단.
5. iOS: App Store Connect 레코드(사용자) → `tools/ios_release.sh` 복사해 TestFlight.
6. 백그라운드 방문 감지(항상 허용 권한) — 사용자 결정 뒤.
7. 로그인(카카오/애플) 붙여 기기 바꿔도 포인트 유지.

## 재개 명령
- 빌드·올리기: `cd ~/honbap && flutter build apk --release --split-per-abi --dart-define-from-file=config/dart_defines.json && ~/bin/zealot-upload build/app/outputs/flutter-apk/app-arm64-v8a-release.apk "혼술혼밥" -c "…"` (빌드 번호 +1 먼저)
- DB 현황: `~/bin/od-run python3 -I tools/sdsc_sync.py stats` · 영업 다음 대상: `~/bin/od-run python3 -I tools/leads_build.py next 부산광역시 금정구 장전2동 30`
- 콜드스타트 페이지 재생성: `python3 tools/coldstart_stats.py > design/coldstart.json && python3 tools/coldstart_page.py ~/talkverse-uk/public/honbap/coldstart/index.html && (cd ~/talkverse-uk && npx wrangler deploy)`
