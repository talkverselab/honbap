# 혼술혼밥 (honbap)

1인 손님이 편하게 갈 수 있는 가게를 네이버 지도에 보여 주는 플루터 앱(안드로이드·iOS). **영어 이름 = "Honbap: Table for One"**(2026-12-11 사용자 확정, 빌드 24 — 앱 제목 `appTitle`, 상단바·아이콘은 짧게 "Honbap"(`appShortName`, 안드로이드 `res/values/strings.xml` app_name, 한국어 기기는 `values-ko` "혼술혼밥"); 상표 확인 전). ⚠ Flutter 3.50 은 AGP 9.1.1 이상을 요구 — 지금은 `flutter build apk … --android-skip-build-dependency-validation` 으로 빌드(AGP 올리기는 나중에). M6 에뮬레이터·AVD `honbap35` 는 12-11 사라져 있어 다시 설치함.
번들 ID / applicationId `com.talkverse.honbap`. Zealot 앱 이름 **"혼술혼밥"**(첫 업로드는 옛 이름 "혼밥혼술"로 올라감).
빌드·실행은 `--dart-define-from-file=config/dart_defines.json`(네이버 Client ID, 공개 값). 올릴 때마다 `pubspec.yaml` 빌드 번호 +1.
**릴리스 서명(빌드 12~)**: 키 `~/honbap-keys/honbap-release.jks` + `key.properties`(→ `android/key.properties` 심링크, git 제외) — 잃으면 업데이트 불가, PC 백업 필요. 배포 빌드 = `flutter build apk --release --split-per-abi --dart-define-from-file=config/dart_defines.json` → `app-arm64-v8a-release.apk` 를 Zealot 에. ⚠ split 빌드는 versionCode 가 2000+빌드번호(arm64)로 올라가므로(빌드 13 → 2013) **앞으로도 항상 split-per-abi 로**(통짜 빌드 versionCode 14 는 2013 보다 작아 덮어 설치 불가). 아이콘 `assets/app_icon*.png` + `dart run flutter_launcher_icons`(실행 뒤 `git checkout ios/Runner.xcodeproj/project.pbxproj`).
**외국 출시 부제(2026-12-13 사용자 확정)**: 앱스토어 부제 "Solo dining in Korea", 구글 플레이 짧은 설명 "Restaurants in Korea for solo travelers. Find places that welcome a table of one." — "Korean restaurant"(= 한식당)는 쓰지 않음. 상세 QUESTIONS 30.
git 저장소 = GitHub `talkverselab/honbap`(공개, 2026-12-12), 화면 캡처는 별도 저장소 `talkverselab/honbap-screenshots`(`docs/screenshots/` 안에 따로 있는 git). 리뷰 안내 `docs/REVIEW_GUIDE.md`. 사용자 질문·할 일 모음 **`QUESTIONS.md`**.
**빌드 28~31(2026-12-12~13)**: 28 계정 삭제(`POST /auth/delete`)·정책 페이지(`tools/site_legal.py` → honbob.app/privacy·terms·support) / 29 사용 현황(`POST /usage`, `/admin/usage`) / 30 스폰서 결제 메뉴 숨김(`--dart-define=HONBAP_PAY=true` 일 때만 보임), 캡처용 prefs `start_tab` / **31 외부 리뷰 반영**: 서버 — 신고 자동 숨김 없앰(사람이 `/admin/reports` 확인), 요청 수 제한(`limited()`, 표 `rate_limits`, 주소 해시 기준), 실제 토스 키가 없으면 결제 경로 503(시험 키는 `PAY_TEST=1` 일 때만), 손님 기록 삭제 `POST /me/delete`, 방문 해제는 실제 삭제, 계정 삭제 때 등록 신청·사업자등록증 사진(R2)·광고 신청까지 삭제, `/register`·`/ads` 는 로그인 필수, 10대는 혼술·술집 추천 제외. 앱 — 넓은 화면 기준 720 → 600(펼친 폴드), 지도/목록 45% 분할, 목록 가까운 순 + 거리 표시, `_load()` 가 겹친 요청을 버리지 않음(지도·목록 어긋남 원인), 오류 안내 + 다시 시도 + 15초 시간 제한, 기록장 "내 기록 모두 삭제", 사장님 입구 한 곳, 가입 때 약관 동의 체크, 길찾기에 기기 기본 지도, 아이폰 세로 고정. 남은 결정은 QUESTIONS 29.
**iOS(2026-11-02 확인)**: 코드·설정은 iOS 공용(권한 문구·번들 ID·팀 `QP8QRMA9CC`·배포 타깃 15.0·`ITSAppUsesNonExemptEncryption=false`). 시뮬레이터(iPhone 17, `xcrun simctl boot A3ABA57D-…` → `flutter build ios --simulator --debug --dart-define-from-file=…` → `simctl install/launch`, GPS `simctl location <udid> set 35.2316,129.0839`, 온보딩 건너뛰기 = 앱 컨테이너 `Library/Preferences/com.talkverse.honbap.plist` 에 `flutter.onboarded`·`flutter.role`)에서 지도·GPS·목록 정상. ⚠ 다른 세션이 띄운 시뮬레이터(Booted)는 쓰지 말 것. 배포 = `bash tools/ios_release.sh [--no-upload]`(인터벌 카메라 것 복사: 아카이브 → 자동 서명 export(성공, 번들 ID 포털 등록됨) → PC `D:\OneDrive\app project\honbap\ios\` 백업 → App Store Connect 업로드). 업로드는 사용자가 App Store Connect 에 앱 레코드를 만든 뒤(QUESTIONS 23). 시작 직후 몇 초 흰 화면은 시뮬레이터가 느린 것(3대 동시 부팅)이지 버그 아님. **iOS 아이콘 = `tools/ios_icon.py`**(`/usr/bin/python3`, Pillow 있음): 기본 + 다크(어두운 바탕·주황 빛) + 틴티드(회색조) 1024 세 장 → `AppIcon.appiconset`(iOS 18 다크/색조 모드, 작은 크기는 Xcode 가 생성). `flutter_launcher_icons` 는 `ios: false` 로 꺼 둠(덮어쓰지 않게). 시안 비교 `design/icon/ios_compare.png`. 런치 이미지는 아직 기본 자리표시자(경고만).
**릴리스 APK 는 올리기 전에 M6 에뮬레이터에서 한 번 띄워 볼 것(2026-10-31 빌드 18 검은 화면 사고)**: AVD `honbap35`(Pixel 6·API 35·arm64, `~/Library/Android/sdk/emulator/emulator -avd honbap35 -no-window -no-audio -gpu swiftshader_indirect`) → `adb install -r` → `adb shell am start -n com.talkverse.honbap/.MainActivity` → `adb exec-out screencap -p` + `adb logcat -d | grep "E flutter"`. 빌드 18 원인 = `shared_preferences_android` 2.5.0~2.5.1(Pigeon JNI)이 R8 에서 `getAll` 을 지워 시작 직후 NoSuchMethodError → `pubspec.yaml` `dependency_overrides` 로 ^2.5.4 고정(2.5.2 에서 keep 규칙 추가됨). 릴리스에서만 나는 문제라 `flutter run`(debug)으로는 못 잡는다.

## 2026-10-30 큰 변경(사용자 지시 "영어판·손님/사업자 로그인·애플 비전·결제·지역/역 검색·스폰서")
- **영어판**: `flutter gen-l10n`(`l10n.yaml`, `lib/l10n/app_ko.arb`·`app_en.arb` → `lib/l10n/app_localizations*.dart`, 템플릿 = en). 화면 문구는 `context.l10n.<key>`, 열거형 라벨은 `.lbl(context)`(`labelEn`), 서버 문구(추천 이유·배지·장소 종류)는 `?lang=en`. 언어 = `AppSettings.locale`(기기 설정/한국어/English, `LanguageMenu` 위젯, 저장 `lang`). **새 문구를 넣으면 두 ARB 모두에 키를 추가**하고 `flutter gen-l10n`.
- **손님/사장님**: 온보딩 뒤 `role_screen.dart`(역할 선택, prefs `role`). 손님 = 기기 ID 그대로(가입 없음). 사장님 = 이메일 계정(`owner_login_screen.dart` → Worker `/auth/signup|login|logout|me`, 표 `owners`·`sessions`(PBKDF2-SHA256 10만 회, 토큰 180일), 앱 `Auth`(prefs `owner_token`)). 사장님이면 4번째 탭 `owner_home_screen.dart`(내 가게·등록 요청·결제 내역·가게 등록·스폰서 결제·로그아웃). 등록·광고 신청에 `Authorization: Bearer` 가 붙어 `registrations.owner_id`·`stores.owner_id` 로 연결됨(승인 때 가게에 owner_id 복사).
- **사업자등록증 = 애플 비전(M4)**: `tools/vision_ocr.swift` → M4 `~/honbap-server/bin/vision-ocr`(swiftc -O -framework Vision -framework AppKit, VNRecognizeTextRequest 정확 모드 ko+en). `register_worker.py` 가 비전 1차(`parse_cert` 라벨 regex: 등록번호·상호·대표자·개업연월일·소재지·업태·종목) → 체크섬 → 국세청 상태·진위 → 승인. VLM(PC vLLM/맥 Ollama)은 **있을 때만** 2차 교차(번호가 다르면 거절). `--test <이미지>` 로 판독만 확인. 시험 이미지는 Pillow 로 만든 가짜(실제 업체 아님).
- **결제(토스페이먼츠 결제창 v2, 배달앱식 가게 등록→스폰서 결제)**: 표 `products`(registration 0원 = 무료 유지, top_local 월 3만, top_solo 월 10만, coupon·insta 0 = 상담 후 → 광고 신청 화면) · `orders`. 흐름 = 앱 `pay_screen.dart`(가게·상품·개월) → `POST /pay/order` → 브라우저로 `GET /pay/checkout/<id>`(토스 결제창) → `/pay/success`(서버가 `/v1/payments/confirm` 확인 → orders paid → `stores.ad_until` 을 N개월 연장) → 앱이 3초마다 `/pay/order/<id>` 조회해 완료 표시. **키**: `env.TOSS_CLIENT_KEY/TOSS_SECRET_KEY`(wrangler secret, 사용자) 또는 D1 `config`(`/admin/set_config` {k:'toss_client_key'|'toss_secret_key'}) — 둘 다 없으면 토스 문서 공개 테스트 키(실청구 없음, 화면에 "테스트" 표시). 실키는 사용자가 토스페이먼츠 가맹 뒤 `cd worker && npx wrangler secret put TOSS_SECRET_KEY`(+ `[vars] TOSS_CLIENT_KEY`). 단가 변경 = `/admin/set_product {id, price}`.
- **스폰서(광고) 우선 + 표시**: 결제한 가게(`ad_until >= 오늘`)는 `/stores`·`/stores/search`·`/recommend` 모두 맨 위, 앱은 `SponsorTag`("스폰서"/"Sponsored")를 이름 옆에 붙인다(옛 "광고" 표시 대체). 손님 평가 순위와 섞지 않음.
- **검색(찾기 탭 검색창 하나)**: `GET /stores/search?q=&bbox=` = 가게 이름·분류·브랜드·**메뉴 이름**(menus 조인, `matched_menu`)·**업종/술 별칭**(`CUISINE_WORDS`·`DRINK_WORDS`: 국밥·초밥·burger…→ 마스크) → 스폰서 → 화면 중심 거리순. `GET /geo/search?q=` = 지명 사전 `gazetteer`(M4 `tools/gazetteer_build.py`: `areas` = centers.json 의 시도·시군구·행정동 중심, `stations` = 카카오 카테고리 SW8 로 전철역 1,013곳) → 정확 일치 → 역 → 동 → 시군구 순, 영어 로마자 몇 개(`EN_PLACES`) 지원, 없으면 가게 주소 평균, 숫자 있는 주소는 (`NAVER_MAP_CLIENT_SECRET` 시크릿이 있을 때) 네이버 지오코딩. 앱은 장소를 누르면 지도를 옮기고 그 범위 가게를 다시 받는다.
- **전에 먹은 곳 위로**: 앱 `HomeScreen._visible` 가 스폰서 → 내가 간/평가한 가게(`✓ 전에 간 곳`) → 서버 순서. `/stores?device=` 는 300개 밖이어도 내 가게를 끼워 준다.
- 관리 추가: `/admin/stats` 에 gazetteer·owners·orders_paid, `/admin/orders`, `/admin/set_config`, `/admin/set_product`. 스키마 = `worker/migrations/0002_owners_pay_geo.sql`(적용 완료).

## 가게 세 갈래 (`StoreTier`)
1. **certified 혼밥 인증** — 가게가 아래 원칙 3가지를 지키겠다고 인증.
2. **brandPartner 제휴 브랜드** — 백종원 브랜드 같은 프랜차이즈. 본사 마케팅팀에 메일로 브랜드 단위 등록.
3. **franchise 혼밥 OK** — 인증 없이 자동 표시: ① 맥도날드·버거킹처럼 1인 식사가 당연한 전국 프랜차이즈 ② 상호에 "이자카야"가 붙은 곳(일단 전부 혼술) ③ **국밥·해장국집**(사용자 2026-10-31 "99% 혼밥 됨"): 상호에 국밥·순대국·해장국·설렁탕·곰탕·육개장·추어탕·갈비탕·뼈다귀가 붙은 한식 업종(`sdsc_sync.GUKBAP`·`GUKBAP_CODES`, 감자탕·해물탕 제외) → kind honbap, cuisines korean. 2026-10-31 23,131곳 등록. 영업 리스트에서는 빼지 않음(인증 유도 대상).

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
- 테마 `lib/theme.dart` = **3안 쿨 오프화이트(2026-11-25 빌드 21, 사용자 선택 — 베이지는 촌스럽다고 폐기)**: 바탕 `#F5F6F8`, 카드 흰색, 글자 `#1F2937`, 선 `#E5E7EB`, 강조색은 앱 아이콘 주황 `#F4801C`(빌드 27, 사용자 "포인트 색깔 우리 아이콘 주황색으로" — 그전 `#E8833A`). 색은 `HonbapColors` 한곳에만. 비교 목업 `design/theme/palette_compare.png`.
- **앱 안 그림 = 새 2D 화풍(스타일 I)으로 전부 교체(2026-12-12 빌드 25, 사용자 "새로운 그림체로 앱을 한번 구성해봐")**: `assets/illust/01~14.jpg` = `design/grok/ux/uNN.jpg` 를 긴 변 1000 으로 줄인 것(대응표는 `lib/widgets/illust.dart` 머리 주석; 11 검색 결과 없음·12 사장님 로그인·13 가게 등록·14 스폰서 결제는 새 자리). 상세 화면 업종별 장면(`assets/scenes/`)은 아직 옛 입체 그림. **지도 톤 시안**: `NaverMapViewOptions(lightness 0.25, symbolScale 0.9)` + 지도 위 `IgnorePointer` 그라데이션(주황→청보라, 알파 14%) — 사용자가 "다른 필터로 덮고 싶다"고 해서 넣은 임시안, 확정 아님. 아래 줄은 빌드 23~24 옛 기록.
- **앱 안 그림 = 입체와 평면을 섞어 씀(2026-11-26 빌드 23, 사용자 "일단 둘 다 쓰는 걸로" — 비교 그림 `design/theme/flat_vs_3d.jpg` 를 보고 결정, Grok 한도가 풀리면 사용자가 따로 자세히 요청할 예정이라 그때까지 임시)**: `assets/illust/NN.jpg`(긴 변 1000) + 위젯 `lib/widgets/illust.dart`(`Illust(n)`·`EmptyState`). **큰 자리 = 입체**(원본 `design/grok/uxui/d3_NN.jpg`, 흰 바탕): 01 온보딩 · 02 역할 선택 · 03 찾기/추천 빈 목록 · 06 AI 추천 머리 · 08 단골 지도 빈 화면(→ '근처 가게 찾기' 버튼) · 10 추천 로딩. **작은 자리 = 로고 스타일 평면**(원본 `ill_NN.jpg`, 주황 원 — 흰 카드에서 입체 흰 고양이가 묻혀서): 05 상세 평가 유도 · 07 기록장 카드 · 09 사장님 탭. 04(상세 머리)는 안 씀 — 상세는 업종별 장면 그림 유지. Grok 약속: 평면 "그림 N"(기준 `ill_01b.jpg`), 입체 "입체 N"(기준 `d3_01.jpg`).
- 가게 상세는 **업종(음식 분류)·술 종류에 맞는 장면 그림**을 보여 준다(이자카야는 일본 느낌). 장면 그림은 `design/grok/prompts/cuisine_*.txt`·`drink_*.txt` 로 생성.
- **광고 상품(사용자 2026-10-21)**: ① 상위 노출 — "뭐 먹을지 모르겠어요" 버튼을 누르면 광고 가게가 위에(**"스폰서" 표시 필수**(2026-10-30), 평점·인증 순위와 섞지 않음) ② 할인쿠폰 광고 ③ 인스타 지역 광고 대행. **광고비 결제 화면도 미리 둘 것**(PG = 토스페이먼츠/포트원 중 결정, 사업자 가입 필요 — 미구현). 단가는 메모만(동네 공동 월 3만/단독 월 10만 안).
- **사장님 직접 등록**(`register_screen.dart` → R2 `honbap-biz`(비공개) + Worker `/register` → `registrations`): M4 워커 `tools/register_worker.py`(5분마다)가 pending → **애플 비전**(2026-10-30, 위 섹션)으로 사업자번호·상호·대표자·개업일 판독(VLM 은 있을 때만 교차) → 국세청 상태조회+진위확인(odcloud, `DATA_GO_KR_KEY`) → 일치·계속사업자면 자동 승인(가게 생성 tier certified, biz_no) / 아니면 rejected(사유). **워커는 Storage 비공개 읽기용 서비스 키 필요 → `_KEYS.env` `HONBAP_SUPABASE_SERVICE_KEY`(사용자가 대시보드에서 넣어야 함).** PaddleOCR 은 맥에 미설치(교차검증용, 설치 필요).
- 영업: "혼술혼밥 앱에 광고해 드린다"로 접근 + 첫날부터 "세무상담·기장도 필요하시면 연락 주세요"(명함 2종). 인스타그램 지역 타기팅 광고 병행 예정.
- **앱 아이콘(2026-10-25 적용)**: 흰 바탕 + 주황 원 + 하얀 고양이(눈 반짝임)·숟가락·젓가락, 하트 없음 = `design/icon/icon_a_1024.png`(Grok `prompts/icon_a_white.txt`, 원을 정원으로 보정). 대안 B(주황 바탕+크림 원)·C(눈 감은 웃음) 도 `design/icon/`, 비교 `compare.png`. 앱 반영 = `assets/app_icon.png`(불투명) + `app_icon_fg.png`(적응형 전경, 안전 영역 64%) + 지도 제휴 마커 `marker_partner.png`.
- Grok 그림 생성 `tools/grok_imagine.py`(한자 세션과 같은 전용 Chrome 9222, 쿠키로 내려받음).
  **Grok 공용 규칙(2026-11-09 공지 `~/logs/rc/RELAY_grok_20261109.md`)**: ① 한자 세션은 더 이상 다른 세션 요청을 대신 처리하지 않음 — 혼밥이 직접 처리. 9222 는 한자 크롬이므로 쓰기 전에 자기 크롬을 따로 켜고 M4 의 `ssh macmini4 /usr/bin/python3 ~/talkverse-uk/tools/grok_cookie_sync.py 9231 <자기 포트>` 로 쿠키 동기화(그 뒤 `BASE` 포트를 바꿔 실행). uk 세션의 방은 건드리지 말 것. ② 모델은 '전문가'(M4 `~/talkverse-uk/tools/grok_mode.py <포트>` 또는 화면의 모델 단추). ③ 답은 3분까지만 기다리고 넘으면 생성 중지(`--wait` 는 180 이하, 참고 vi `tools/grok_stop.py`). ④ 프롬프트는 최소로: 규칙은 방의 첫 메시지에 한 번만, 그 뒤엔 한 줄씩. 처음 통과한 그림을 기준으로 맞춤. 회화·감정 열 공지는 언어앱 몫이라 혼밥과 무관.
  **혼밥 전용 Grok 크롬 = M6(2026-12-10~, M4 반납으로 접속 불가)**: 포트 9251, 프로필 `~/chrome-grok-honbap`(`open -na "Google Chrome" --args --remote-debugging-port=9251 --user-data-dir=/Users/talkverse/chrome-grok-honbap --no-first-run https://grok.com/` → 쿠키 `/usr/bin/python3 ~/talkverse-uk/tools/grok_cookie_sync.py 9222 9251` → 모델 `~/talkverse-uk/tools/grok_mode.py 9251`), 요청 = `GROK_CDP_PORT=9251 /usr/bin/python3 tools/grok_req.py …`(첨부 로컬 경로). 2D 캐릭터 방 `b1995029-5959-4e4b-82ad-3859b7f903f8`(시안 `design/grok/c2d/`, 약속 "2D 스타일 X"). **확정 화풍 = 스타일 I(2026-12-10 사용자 선택)**: G(붓 터치 페인터리·각진 면 그림자)에 아케인 느낌 한 단계 더(거친 붓 자국·각진 색면·주황 림 라이트/청보라 그림자·거친 잉크 윤곽), 기준 그림 `c2d/c2d_i.jpg`(전신)·`c2d_i_2.jpg`(얼굴) — J(유화 스플래터)는 앱에서 지저분해 보여 탈락. 캐릭터·음식·화면 그림 러너(`tools/cast_gen.py`·`food_gen.py`·`ux_gen.py`)는 요청마다 2분 쉼(사용자 "천천히 요청해", `GROK_GAP` 초). 옛 G 스타일 결과는 `design/grok/g_style/`. 아래는 옛 M4 기록.
  **혼밥 전용 Grok 크롬(2026-11-25)**: M4 포트 9251, 프로필 `~/chrome-grok-honbap`(`ssh macmini4 'open -na "Google Chrome" --args --remote-debugging-port=9251 --user-data-dir=/Users/talkverse/chrome-grok-honbap --no-first-run https://grok.com/'` → 쿠키 동기화 `grok_cookie_sync.py 9231 9251`), M6 터널 `ssh -fN -L 9351:127.0.0.1:9251 macmini4`. 요청 = `GROK_CDP_PORT=9351 /usr/bin/python3 tools/grok_req.py <요청.md> <결과> [첨부…] [--chat <id>] [--text]`(`--text` = 글 답 저장, 그림은 새로 나온 것 전부 저장). 모델 단추는 합성 클릭이 안 먹고 메뉴가 열린 뒤 항목 글자로 찾아 `Input.dispatchMouseEvent`. UX/UI 대화방 `45946ba8-599d-4109-a5c1-e5c3dfbcdab9`(리뷰·화면 톤·그림 1~10, 파일 `design/grok/uxui/`). 약속: "그림 N" 한 줄, 아이콘과 같은 평면 고양이 + 주황 원 + 흰 바탕, 기준 그림 = `ill_01b.jpg`.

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
  ⚠ 직영 체인(맥도날드·KFC)은 상가정보에 법인명으로만 있어 거의 안 잡힘 → 브랜드 매장 찾기·카카오 장소검색으로 보완 필요. 수거 원본 `data/sdsc/<날짜>/`(git 제외, 보관은 PC `D:\api_db\honbap\sdsc\`(2026-10-31 tgz) — M6 는 `data/sdsc_raw_20261021_20261026.tgz` 로 압축, 원본 폴더는 M4 `~/honbap-server/data/sdsc/` 에 있음).
- 주간 갱신은 맥미니 launchd 로 걸 예정(미설정).
- **영업 리스트 `honbap_leads`**(사용자 2026-10-21 "전국 리스트업·우선순위"): 상가정보 1인 친화 업종(국밥·백반·분식·면·돈가스·중국집·치킨…)을 지역 밀도 순위 × 업종 가중으로 priority → `tools/leads_build.py`(plan/push/next/stats). 2026-10-21 부산 30,997건 push, 전국은 백그라운드 push. 관리 RPC 액션 upsert_leads / next_leads(지역·개수) / update_lead(status·interest_tax 기장 문의·note) / lead_stats. 콜드스타트 = 부산(사용자 거주)부터, 첫 지역은 사용자가 직접 영업, 기장 문의가 많으면 계속 직접·아니면 파트타임.
- **위치(2026-10-31 빌드 20, 사용자 "gps 잘 안됨")**: 그전엔 지도가 GPS 를 아예 안 쓰고 서울시청 고정이었다. 이제 `services/location.dart`(`LocationService`) 한곳에서 권한·위치 서비스 확인 → 현재 위치(시간 제한) → 마지막 위치 → 기기에 저장해 둔 위치(prefs `last_lat/last_lng`) 순. 찾기 탭은 저장 위치(없으면 서울시청)로 열고 GPS 가 잡히면 그리로 이동 + 파란 점(`setLocationTrackingMode noFollow`), 지도 오른쪽 아래 **내 위치** 버튼(권한 거부·위치 꺼짐이면 스낵바 + 설정 열기). AI 추천도 같은 서비스. 방문 감지는 실제 현재 위치만 쓴다(저장본 금지). 에뮬레이터 GPS 는 `adb emu geo fix <lng> <lat>`.
- 앱: 첫 실행 온보딩(`onboarding_screen.dart`) → 하단 탭 찾기(지도) / AI 추천(`recommend_screen.dart`, "뭐 먹을지 모르겠어요" = p_surprise, 광고 가게 위 + "광고" 표시) / 내 기록장(`my_screen.dart`, 포인트·배지·단골 지도·사장님 등록·광고 신청). 상세 머리 = 업종·술별 장면(`scene_image.dart`, `assets/scenes/`). 방문 감지 `services/visit_tracker.dart`(앱 열려 있을 때 1분마다, 250m·10분 → `honbap_visit` + 한 번 누르기 창). 광고 신청 `ad_request_screen.dart` → `honbap_ad_requests`(결제 미연동).
- **서버 작업은 M6(2026-12-08 사용자 지시 "혼밥은 M6이니 … 용량이 크면 E:로 옮기고 PATH수정" — M4 는 지인 공용 빌드 기계로 넘어가 PC·Doppler·OneDrive 연결이 끊김. 옛 M4 `~/honbap-server` 는 폐기)**: 도구는 저장소 `~/honbap/tools` 를 그대로 실행(사본 없음, rsync 불필요). 키는 전부 Doppler `keys/prd`(`sdsc_sync.keys()`), `od-run`·`_KEYS.env` 는 안 씀. 작업 데이터 = `~/honbap/data`(git 제외): `sdsc/<가장 최근 날짜>/`(~470MB)·`leads.db`(160MB)·`centers.json`. **보관 원본 = PC `E:\honbap\data`** — `tools/archive_to_pc.py`(`--status` 비교 / `--keep` 올리기만 / 기본 = 올리고 파일 수·바이트가 맞는 지난 수거본을 M6 에서 삭제, 최근 것 하나는 남김). 사장님 등록 판독기 `bin/vision-ocr`(git 제외, `swiftc -O -framework Vision -framework AppKit tools/vision_ocr.swift -o bin/vision-ocr`). launchd 원본 `tools/launchd/com.talkverse.honbap-{register,sync}.plist`(등록 5분 / 일요일 03:00 동기화 끝에 archive_to_pc) → `~/Library/LaunchAgents/` 에 복사 후 `launchctl bootstrap gui/501 <plist>`(세션 권한으로는 등록이 막혀 사용자가 실행). 로그 `~/logs/honbap/`. 아래 문서의 "M4 `~/honbap-server`"·"`_KEYS.env`" 서술은 옛 기록.
- 후보 가게: `honbap_admin` 액션 `import_candidates`(place_keywords 혼밥·혼술 → tier candidate, 60m 안 기존 가게 제외), `dedupe_kakao`(카카오 브랜드 중복 draft).
- 보완 수집: 카카오 장소검색은 앱 "우주페이지"에 카카오맵(Local) 서비스가 꺼져 있어 403 — 사용자가 developers.kakao.com 에서 켜면 `WOOJOO_KAKAO_CLIENT_ID`(REST 키인지 확인) 로 맥도날드·KFC 직영 매장 수집. 맥 Ollama 에 `qwen2.5vl:7b` 받는 중(메뉴판 비전 검증용, PC vLLM 주력).

## 외부 키(`_KEYS.env`, 2026-10-21 08:10 상태)
- `HONBAP_SUPABASE_SERVICE_KEY` ✅ 들어옴(비공개 버킷 읽기 확인). `KAKAO_REST_KEY` ✅ 동작. `NAVER_SEARCH_CLIENT_ID/SECRET` ✅ = **네이버 클라우드 NAVER API Hub**(Application `solotable`, 지역·블로그·검색어트렌드·쇼핑인사이트) — 개발자센터(developers.naver.com)엔 검색 API 가 더 이상 없음(2026-10 확인, "Scopes are Empty" 원인). 호스트 `naverapihub.apigw.ntruss.com/search/v1/local`, 헤더 `X-NCP-APIGW-API-KEY-ID/KEY`, 한도 월 775,000·키당 50 RPS. 스크립트는 키 길이(≤12 = Hub)로 호스트를 고른다. Data Lab 검색어트렌드(혼밥·혼술 검색량 추이·연령·성별)도 같은 키로 가능 — 콜드스타트 페이지 보강에 쓸 것.
- 수집 `tools/place_search.py`: `brands`(카카오, 직영 체인 → honbap_stores `sdsc_id='kakao:<id>'`, close_missing 은 prefix 로 출처별) · `keywords`(혼밥·혼술·할랄·외국인 메뉴·영어 메뉴·비건 → 공용 표 **`place_keywords`**, 다른 앱도 읽음, anon select 허용) · 중심 좌표 `data/centers.json`.
- 구글 Places API(New) 키 `GOOGLE_PLACES_KEY` — 리뷰 본문에 "혼밥" 들어간 가게를 Text Search 로 찾을 때(유료, 월 무료 한도 있음).
- ⚠ 맥 디스크 여유 7GB(2026-10-21 07:55): 수거 원본 `data/sdsc` 600MB 는 PC 복귀 시 `D:\api_db\sdsc\` 로 옮기고 맥에서 gzip. `qwen2.5vl:7b`(6GB) 는 등록 워커용.
