# 혼술혼밥 (honbap)

1인 손님이 편하게 갈 수 있는 가게를 네이버 지도에 보여 주는 플루터 앱(안드로이드·iOS). 영어 이름 후보 **Table for One**(상표 확인 전).
번들 ID / applicationId `com.talkverse.honbap`. Zealot 앱 이름 **"혼술혼밥"**(첫 업로드는 옛 이름 "혼밥혼술"로 올라감).
빌드·실행은 `--dart-define-from-file=config/dart_defines.json`(네이버 Client ID, 공개 값). 올릴 때마다 `pubspec.yaml` 빌드 번호 +1.
**릴리스 서명(빌드 12~)**: 키 `~/honbap-keys/honbap-release.jks` + `key.properties`(→ `android/key.properties` 심링크, git 제외) — 잃으면 업데이트 불가, PC 백업 필요. 배포 빌드 = `flutter build apk --release --split-per-abi --dart-define-from-file=config/dart_defines.json` → `app-arm64-v8a-release.apk` 를 Zealot 에. ⚠ split 빌드는 versionCode 가 2000+빌드번호(arm64)로 올라가므로(빌드 13 → 2013) **앞으로도 항상 split-per-abi 로**(통짜 빌드 versionCode 14 는 2013 보다 작아 덮어 설치 불가). 아이콘 `assets/app_icon*.png` + `dart run flutter_launcher_icons`(실행 뒤 `git checkout ios/Runner.xcodeproj/project.pbxproj`).
git 저장소(로컬만, 원격 없음). 사용자 질문·할 일 모음 **`QUESTIONS.md`**.

## 가게 세 갈래 (`StoreTier`)
1. **certified 혼밥 인증** — 가게가 아래 원칙 3가지를 지키겠다고 인증.
2. **brandPartner 제휴 브랜드** — 백종원 브랜드 같은 프랜차이즈. 본사 마케팅팀에 메일로 브랜드 단위 등록.
3. **franchise 혼밥 OK** — 인증 없이 자동 표시: ① 맥도날드·버거킹처럼 1인 식사가 당연한 전국 프랜차이즈 ② 상호에 "이자카야"가 붙은 곳(일단 전부 혼술).

가게 모으는 길(영업): 프랜차이즈 = 공공데이터 자동 / 제휴 브랜드 = 본사 메일 / 국밥집·1인이 잘 찾는 알려진 동네 음식점 = 메일이 없어 텔레마케팅·방문으로 인증 유도 / 그 밖 = 가게가 직접 신청.
등록비(사용자 2026-10-21 최종): **가입비 없음.** 그 가게의 **리뷰(평가)가 N건 이상 쌓이면 가입비** 전환(N 미정) — 미리 고지. 평점 높은 곳만 받는 방식은 안 함. 가격 책정은 메모만 하고 천천히.

## 가게가 고르는 것 / 이용자가 골라 찾는 것
- 종류 `StoreKind`: 혼밥 / 혼술 / 혼술혼밥 — 이용자 필터는 혼밥·혼술 칩(둘 다 켜면 혼술혼밥 가게만).
- 음식 분류 `Cuisine`(복수): 한식·중식·일식·양식·분식·고기구이·치킨·버거피자·아시안·카페디저트·술집.
- 술 분류 `Drink`(복수, 혼술일 때): 소주·맥주·막걸리·와인·양주·사케·칵테일. 이자카야 자동 등록분은 사케·맥주·소주.

## 인증 원칙 (대전제: 1인 손님도 똑같은 손님, 다른 점은 미리 알린다)
1. 자리 — 어느 자리든 앉을 수 있음. 합석 요청 가능성은 앱에 미리 고지(`SharePolicy`).
2. 상차림 — 1인분 주문 가능. 밑반찬 감소 등은 메뉴판·앱에 미리 고지(`soloNote`).
3. 응대 — 눈치·재촉 없음, 똑같이 대함.

## 평점 (`ThumbRating`) — 4단계만, 3점 없음
👎👎 1 안 갈 거야 / 👎 2 배고프고 대안 없으면 / 👍 4 단골이 될 거야 / 👍👍 5 친구를 데리고 올 거야.
화면 = 실제 평균 + 단계별 비율, 정렬 = 3.0점 가상 평가 5개를 섞은 `rank_score`. 기기 ID 기준(로그인 나중).

## 이용자 신고 · 방문 (예정)
- 신고 `honbap_reports`: 혼술혼밥 안됨(no_solo)·없어진 가게·옮긴 가게. 상세 화면 버튼. 신고 누적 시 재심사(기준 미정).
- **방문 자동 표시(사용자 2026-10-21)**: 묻지 말고 GPS 가 **가게 좌표 200~300m 안에 10분 이상** 머물면 "간 곳"(`honbap_visits` source=gps) — 통계·추천에 씀, 이용자가 해제 가능(removed). 위치 권한은 넣음(geolocator), 체류 감지·백그라운드는 미구현.
- **AI 메뉴 추천(사용자 2026-10-21)** — DB·RPC 는 됨, 앱 화면은 미구현. `honbap_menus`(메뉴·가격, `is_solo_main` = 1인 대표 메뉴, 사이드 제외 — 메뉴만 보고 Claude 가 판단) → `honbap_stores.solo_price` = 대표 메뉴 가격 **중간값**(비교값). `honbap_profiles`(성별·나이대 선택) · `honbap_visits`(GPS 자동/수동, 해제 = removed).
  RPC `honbap_recommend(device, lat, lng, cuisines?, kind?, limit)`: 점수 = **① 소비 패턴 3.0**(간 곳·👍 준 곳의 solo_price 중간값과 차이) → ② 거리 2.5(1.5km) → ③ 평점 2.0 → ④ 전에 간 곳 ±1.0 → ⑤ 같은 성별·나이대가 간 곳 1.5, 이유 문구(`reasons`) 포함. 3km 안.
  메뉴 출처: 프랜차이즈 = 브랜드 공용 메뉴 `tools/menus_seed.py`(**가격은 추정값 source=estimate**, 본사 확인 필요) / **제휴·인증 가게 = 메뉴판 사진**(`menu_photos`, Storage `honbap-menus`) → 비전(VLM, PIPELINE_RULES §7, PC vLLM)으로 메뉴·가격만 추출 → Claude 가 대표 1인 메뉴 표시 / 네이버 검색의 메뉴(텍스트·사진)도 같은 비전 처리로 — 단 네이버 자동 수집은 약관 위반 소지, 영업 담당이 받은 사진·사장님 제공을 우선.

## 리뷰 유인(사용자 확정 2026-10-21)
- 리뷰 = **내 혼밥 기록장**(👍👍 누르면 "내 단골 지도"에 쌓임, 월말 "이달의 혼밥" 카드) · **배지** 5/20/50건 = 혼밥 입문/단골/고수 + 캐릭터 표정 해금 · **GPS 자동 방문 뒤 한 번 누르기** 알림(버튼 4개).
- **포인트**(`honbap_points`): 가게당 첫 평가 100p, 배지 달성 보너스(건수×20p). 추후 제휴사 쿠폰과 교환. 앱 문구(정직 고지): "지금은 시작 단계라 교환처가 적지만, 리뷰로 쌓인 포인트만큼 반드시 보상하겠습니다." RPC `honbap_my_status`(포인트·평가수·방문수·배지). 앱 화면("내 기록장" 탭)은 미구현.
- 금전 현금화 보상은 안 함(가짜 리뷰 방지).

## 콜드스타트 지역
- 분석 페이지 **https://talkverse.uk/honbap/coldstart/** (링크 없음·noindex, `tools/coldstart_stats.py` → `design/coldstart.json` → `tools/coldstart_page.py` → `~/talkverse-uk/public/honbap/coldstart/index.html`, `npx wrangler deploy`). 1차 장전2동(부산대) → 대연3동 → 하단2동 → 서면. 전국: 부산 → 서울(서교동·신촌·화양동·관악·역삼) → 대전 유성 → 대구 → 울산·경남 → 경기 → 제주 → 광주·전북·충북·강원. 다음 보강: 통계청 1인 가구 비율·지하철 승하차.
- ⚠ `~/talkverse-uk` 는 origin 보다 223 커밋 앞서 있고 push 가 권한 오류 — 다른 세션(talkverse-uk 담당) 몫. 배포는 wrangler 로 되므로 사이트는 최신.

## 캐릭터 · 테마 · 로고
- 캐릭터 = 날씬하고 귀여운 **하얀 여자 고양이**, 입체 애니메이션. 확정 시안·쓰임 `design/character/README.md`.
- 테마 `lib/theme.dart` = 시안 1(복숭아·아이보리·금빛)과 4(연회색·진회색) 톤. 강조색은 로고 주황 `#E8833A`.
- 가게 상세는 **업종(음식 분류)·술 종류에 맞는 장면 그림**을 보여 준다(이자카야는 일본 느낌). 장면 그림은 `design/grok/prompts/cuisine_*.txt`·`drink_*.txt` 로 생성.
- **광고 상품(사용자 2026-10-21)**: ① 상위 노출 — "뭐 먹을지 모르겠어요" 버튼을 누르면 광고 가게가 위에(광고 표시 필수, 평점·인증 순위와 섞지 않음) ② 할인쿠폰 광고 ③ 인스타 지역 광고 대행. **광고비 결제 화면도 미리 둘 것**(PG = 토스페이먼츠/포트원 중 결정, 사업자 가입 필요 — 미구현). 단가는 메모만(동네 공동 월 3만/단독 월 10만 안).
- **사장님 직접 등록**(`register_screen.dart` → Storage `honbap-biz`(비공개, anon 업로드만) + RPC `honbap_register` → `honbap_registrations`): 맥미니 워커 `tools/register_worker.py`(미작성)가 pending → 로컬 VLM(맥 Ollama `qwen2.5vl:7b`, PC vLLM 있으면 그쪽)으로 사업자번호·상호·대표자·개업일 판독 → 국세청 상태조회+진위확인(odcloud, `DATA_GO_KR_KEY`) → 일치·계속사업자면 자동 승인(가게 생성 tier certified, biz_no) / 아니면 rejected(사유). **워커는 Storage 비공개 읽기용 서비스 키 필요 → `_KEYS.env` `HONBAP_SUPABASE_SERVICE_KEY`(사용자가 대시보드에서 넣어야 함).** PaddleOCR 은 맥에 미설치(교차검증용, 설치 필요).
- 영업: "혼술혼밥 앱에 광고해 드린다"로 접근 + 첫날부터 "세무상담·기장도 필요하시면 연락 주세요"(명함 2종). 인스타그램 지역 타기팅 광고 병행 예정.
- **앱 아이콘(2026-10-25 적용)**: 흰 바탕 + 주황 원 + 하얀 고양이(눈 반짝임)·숟가락·젓가락, 하트 없음 = `design/icon/icon_a_1024.png`(Grok `prompts/icon_a_white.txt`, 원을 정원으로 보정). 대안 B(주황 바탕+크림 원)·C(눈 감은 웃음) 도 `design/icon/`, 비교 `compare.png`. 앱 반영 = `assets/app_icon.png`(불투명) + `app_icon_fg.png`(적응형 전경, 안전 영역 64%) + 지도 제휴 마커 `marker_partner.png`.
- Grok 그림 생성 `tools/grok_imagine.py`(한자 세션과 같은 전용 Chrome 9222, 쿠키로 내려받음).

## 네이버
- 지도: `flutter_naver_map`, NCP Maps(신규 인증, Application `honbap`, Dynamic Map + Geocoding). Client ID `config/dart_defines.json`.
  Client Secret(Geocoding 서버용)은 `_KEYS.env` `NAVER_MAP_CLIENT_SECRET` — 앱에 넣지 말 것.
  Geocoding(2026-10-21 확인): `GET https://maps.apigw.ntruss.com/map-geocode/v2/geocode?query=주소`, 헤더 `x-ncp-apigw-api-key-id`·`x-ncp-apigw-api-key`. 가게 등록 때 1회만.
- 리뷰: 공식 API 없음 → 플레이스 링크(`naverPlaceId`). 화면 긁어오기 금지. 길찾기 = 네이버·카카오맵·T맵 앱 링크(`lib/util/directions.dart`).

## 데이터 — **2026-10-26 Supabase → Cloudflare 이관**(사용자 지시, 지침 `~/cloudflare-migration/GUIDE.md`, 상세 `docs/CLOUDFLARE_MIGRATION.md`)
- **지금 구조**: D1 `honbap-db`(혼밥 전용, id d429ee96-…) · R2 `honbap-biz`(비공개 사업자등록증) · `honbap-files`(공개 메뉴판, 도메인 `honbap-files.talkverse.uk` 사용자 연결 대기) · Worker `honbap-api`(`worker/`, https://honbap-api.talkverse-lab.workers.dev, 앱 `HONBAP_API_BASE`). 앱 = `lib/data/api_store_repository.dart`(supabase_flutter 제거).
- 도구: `tools/d1.py`(대량 쓰기 = `wrangler d1 execute --file`, 조회, Worker /admin/*) — 옛 `rpc(action, rows)` 이름 그대로 받음. 영업 리스트 = `tools/leads_db.py` → M4 `~/honbap-server/data/leads.db`(SQLite). `place_keywords` 는 honbap-db + 공개 `GET /places`(다른 앱 읽기).
- Supabase 쪽 이용자 데이터는 0건이라 옮기지 않고 원본(상가정보·카카오·네이버·메뉴 시드)에서 새로 적재. 아래 Supabase 서술은 옛 기록.

### (옛 기록) Supabase 공용 `jqtwqzxozfryjlzulxzl`, 표 `honbap_*`
- `honbap_stores`(가게, status draft/published/closed/moved, `sdsc_id` 공공데이터 키) · `honbap_ratings`(기기당 가게 1건) · `honbap_reports` · `honbap_store_requests`.
- 앱은 뷰 `honbap_store_summary`(집계만)와 RPC `honbap_rate`·`honbap_report`·`honbap_my_ratings` 만 쓴다. 표 직접 접근 불가(RLS, 정책 없음).
- 관리 RPC `honbap_admin(p_key, action, rows)` — 키 해시는 `honbap_private.admin_key`, 키 값은 `_KEYS.env` `HONBAP_ADMIN_KEY`. 액션 upsert_sdsc / close_missing / stats / reports.
- **자동 등록·폐업 감지** `tools/sdsc_sync.py`(`~/bin/od-run python3 -I tools/sdsc_sync.py pull|plan|push|stats|reports`): 소상공인 상가정보 API(B553077, 키 `FTC_DATA_GO_KR_KEY` — 활용신청한 계정) 업종 9개 수거 → 브랜드 정규식·"이자카야" 매칭 → upsert, 이번에 안 보인 가게 closed. 2026-10-21 첫 등록 4,732곳(맘스터치 1,471·롯데리아 1,100·서브웨이 614·프랭크버거 504·버거킹 407·이자카야 369·노브랜드버거 259·맥도날드 8).
  ⚠ 직영 체인(맥도날드·KFC)은 상가정보에 법인명으로만 있어 거의 안 잡힘 → 브랜드 매장 찾기·카카오 장소검색으로 보완 필요. 수거 원본 `data/sdsc/<날짜>/`(git 제외, 보관은 PC `D:\api_db`).
- 주간 갱신은 맥미니 launchd 로 걸 예정(미설정).
- **영업 리스트 `honbap_leads`**(사용자 2026-10-21 "전국 리스트업·우선순위"): 상가정보 1인 친화 업종(국밥·백반·분식·면·돈가스·중국집·치킨…)을 지역 밀도 순위 × 업종 가중으로 priority → `tools/leads_build.py`(plan/push/next/stats). 2026-10-21 부산 30,997건 push, 전국은 백그라운드 push. 관리 RPC 액션 upsert_leads / next_leads(지역·개수) / update_lead(status·interest_tax 기장 문의·note) / lead_stats. 콜드스타트 = 부산(사용자 거주)부터, 첫 지역은 사용자가 직접 영업, 기장 문의가 많으면 계속 직접·아니면 파트타임.
- 앱: 첫 실행 온보딩(`onboarding_screen.dart`) → 하단 탭 찾기(지도) / AI 추천(`recommend_screen.dart`, "뭐 먹을지 모르겠어요" = p_surprise, 광고 가게 위 + "광고" 표시) / 내 기록장(`my_screen.dart`, 포인트·배지·단골 지도·사장님 등록·광고 신청). 상세 머리 = 업종·술별 장면(`scene_image.dart`, `assets/scenes/`). 방문 감지 `services/visit_tracker.dart`(앱 열려 있을 때 1분마다, 250m·10분 → `honbap_visit` + 한 번 누르기 창). 광고 신청 `ad_request_screen.dart` → `honbap_ad_requests`(결제 미연동).
- **서버 작업은 M4(사용자 2026-10-25)**: 도구 사본 `M4:~/honbap-server/{tools,config,data}`(앱 코드 없음). 도구를 고치면 M6 에서 `rsync -a --exclude __pycache__ ~/honbap/tools/ macmini4:honbap-server/tools/`. launchd(M4, `~/bin/od-run` 로 감싸야 OneDrive 키 파일을 읽음 — 안 감싸면 멈춤): `com.talkverse.honbap-register`(5분, 사장님 등록 워커) · `com.talkverse.honbap-sync`(일요일 03:00: 상가정보 재수거 → 폐업 → 카카오 브랜드 → 키워드(카카오+네이버) → 영업 리스트). 로그 `~/logs/honbap/`.
- 후보 가게: `honbap_admin` 액션 `import_candidates`(place_keywords 혼밥·혼술 → tier candidate, 60m 안 기존 가게 제외), `dedupe_kakao`(카카오 브랜드 중복 draft).
- 보완 수집: 카카오 장소검색은 앱 "우주페이지"에 카카오맵(Local) 서비스가 꺼져 있어 403 — 사용자가 developers.kakao.com 에서 켜면 `WOOJOO_KAKAO_CLIENT_ID`(REST 키인지 확인) 로 맥도날드·KFC 직영 매장 수집. 맥 Ollama 에 `qwen2.5vl:7b` 받는 중(메뉴판 비전 검증용, PC vLLM 주력).

## 외부 키(`_KEYS.env`, 2026-10-21 08:10 상태)
- `HONBAP_SUPABASE_SERVICE_KEY` ✅ 들어옴(비공개 버킷 읽기 확인). `KAKAO_REST_KEY` ✅ 동작. `NAVER_SEARCH_CLIENT_ID/SECRET` ✅ = **네이버 클라우드 NAVER API Hub**(Application `solotable`, 지역·블로그·검색어트렌드·쇼핑인사이트) — 개발자센터(developers.naver.com)엔 검색 API 가 더 이상 없음(2026-10 확인, "Scopes are Empty" 원인). 호스트 `naverapihub.apigw.ntruss.com/search/v1/local`, 헤더 `X-NCP-APIGW-API-KEY-ID/KEY`, 한도 월 775,000·키당 50 RPS. 스크립트는 키 길이(≤12 = Hub)로 호스트를 고른다. Data Lab 검색어트렌드(혼밥·혼술 검색량 추이·연령·성별)도 같은 키로 가능 — 콜드스타트 페이지 보강에 쓸 것.
- 수집 `tools/place_search.py`: `brands`(카카오, 직영 체인 → honbap_stores `sdsc_id='kakao:<id>'`, close_missing 은 prefix 로 출처별) · `keywords`(혼밥·혼술·할랄·외국인 메뉴·영어 메뉴·비건 → 공용 표 **`place_keywords`**, 다른 앱도 읽음, anon select 허용) · 중심 좌표 `data/centers.json`.
- 구글 Places API(New) 키 `GOOGLE_PLACES_KEY` — 리뷰 본문에 "혼밥" 들어간 가게를 Text Search 로 찾을 때(유료, 월 무료 한도 있음).
- ⚠ 맥 디스크 여유 7GB(2026-10-21 07:55): 수거 원본 `data/sdsc` 600MB 는 PC 복귀 시 `D:\api_db\sdsc\` 로 옮기고 맥에서 gzip. `qwen2.5vl:7b`(6GB) 는 등록 워커용.
