# App Store Connect 에 넣을 내용 (iOS 심사 제출용, 2026-12-18)

빌드 1.0.0 (42) 는 2026-12-18 22:21 에 올라갔다. 아래를 App Store Connect 에 붙여 넣고 **심사 제출**을 누른다.

## 앱 정보
| 칸 | 값 |
|---|---|
| 이름 | Honbap: Table for One |
| 부제(영어) | Solo dining in Korea |
| 부제(한국어) | 혼자여도 똑같은 손님 |
| 기본 언어 | 영어(미국) + 한국어 현지화 |
| 카테고리 | 음식 및 음료 (보조: 여행) |
| 지원 URL | https://honbob.app/support |
| 개인정보 처리방침 URL | https://honbob.app/privacy |
| 마케팅 URL | https://honbob.app |
| 저작권 | 2026 Honbap |
| 가격 | 무료 |

## 설명 (영어)
Eating alone in Korea shouldn't be awkward. Honbap shows you restaurants and bars that welcome a table for one — on a map, near you.

• Find solo-friendly places: gukbap and noodle shops, counters, izakayas and everyday spots where one diner is a normal guest.
• See what a place is known for: tap a dish name to see a picture and a short description in your language.
• Traveler mode: get local specialties first — pork soup in Busan, flat dumplings in Daegu, black pork in Jeju.
• 30 app languages. Store names and addresses are shown in Roman letters, with the Korean original to show a taxi driver.
• Directions open in the map app you already use.
• Honest ratings: four simple levels from "not coming back" to "bringing a friend", and you can see how visitors from your country rated a place.
• No sign-up needed to browse or rate.

Stores marked "Certified" have promised three things: any seat is yours, single portions are served, and no rush.

For store owners: register your place for free and link the QR stickers on your door and tables.

## 설명 (한국어)
혼자 밥 먹고 혼자 한잔하는 손님이 눈치 보지 않고 갈 수 있는 가게를 지도에서 찾아 줍니다.

• 혼밥·혼술 하기 좋은 가게를 내 주변 지도에서
• 가게의 대표 음식을 그림과 설명으로
• 평가는 4단계만: 안 갈 거야 / 대안 없으면 / 단골이 될 거야 / 친구를 데리고 올 거야
• 간 곳과 평가가 쌓이는 내 혼밥 기록장
• 가입 없이 바로 사용
• 외국인 친구에게도: 화면 30개 언어, 여행자 모드

「혼밥 인증」 가게는 세 가지를 약속했습니다. 어느 자리든 앉을 수 있고, 1인분 주문이 되고, 눈치·재촉이 없습니다.

사장님: 무료로 가게를 등록하고 문과 테이블의 QR 스티커를 연결할 수 있습니다.

## 키워드 (영어, 100자 한도)
korea,solo,dining,travel,restaurant,seoul,busan,alone,food,map,menu,traveler,honbap,korean

## 키워드 (한국어)
혼밥,혼술,1인,맛집,지도,혼자,국밥,식당,여행,혼밥식당

## 홍보 문구 (170자 한도)
Now in 30 languages, with pictures and descriptions of the dishes each place is known for.

## 스크린샷
`docs/screenshots/ios-iphone/` (1320×2868, 6.9형) 7장을 그대로 올린다. 아이패드용은 `docs/screenshots/ios-ipad/`.
빌드 40 이후 화면(대표 음식, 30개 언어)은 아직 다시 찍지 않았다.

## 앱 심사 정보
| 칸 | 값 |
|---|---|
| 로그인 필요 | 손님 기능은 필요 없음. 사장님 기능만 계정 필요 |
| 시험 계정 | review@honbob.app (비밀번호는 Doppler `keys/prd` 의 `HONBAP_REVIEW_ACCOUNT_PASSWORD`) |
| 연락처 | 대표님 이름·전화·이메일 |

### 심사 메모 (영어, 그대로 붙여 넣기)
Honbap is a map of restaurants and bars in South Korea that welcome solo diners.

1. No account is needed. Choose "Customer" on the first screen to use the map, recommendations and ratings.
2. Store data covers South Korea only. If the map opens elsewhere, type "Busan" or "Seoul Station" in the search box, or set the simulator location to 35.1578, 129.0600 (Busan).
3. Owner features (store registration, QR sticker linking) need an account. Choose "Store owner" and sign in with the demo account above. Accounts can be deleted in the app: Owner tab → Delete account.
4. Location is used only to show nearby stores and, while the app is open, to mark places the user has stayed at. Users can remove any visit or delete all their records in My Log.
5. There are no in-app purchases. Payment screens are hidden in this build.
6. Ratings are four fixed levels with no free text. Users can report a store from its detail page; reports are reviewed by a person.

## 개인정보 항목(App Privacy)
2026-12-20 서버 표(owners·partner_requests·profiles·visits·ratings·usage_daily)와 대조해 다시 씀. 모두 "사용자와 연결됨: 예", "추적: 아니요".

| 애플 항목 | 실제 자료 | 용도 |
|---|---|---|
| 이름 | 사장님 이름·제휴 담당자 이름 | 앱 기능 |
| 이메일 주소 | 사장님 계정 | 앱 기능 |
| 전화번호 | 사장님·제휴 연락처 | 앱 기능 |
| 정확한 위치 | 주변 가게, 간 곳 표시 | 앱 기능, 제품 맞춤화(추천) |
| 사진 또는 비디오 | 사업자등록증·메뉴판 사진 | 앱 기능 |
| 기타 사용자 콘텐츠 | 평가 4단계, 신고 | 앱 기능, 제품 맞춤화 |
| 사용자 ID | 사장님 계정 번호 | 앱 기능 |
| 기기 ID | 앱이 만든 임의 번호 | 앱 기능, 분석 |
| 제품 상호 작용 | 화면 사용 횟수 | 분석 |
| 기타 데이터 유형 | 손님이 고른 성별·나이대·국적(선택) | 앱 기능, 제품 맞춤화 |

## 연령 등급
술집 정보가 있으므로 "주류, 담배 또는 약물 사용 또는 언급: 드물게/약하게" 를 고른다. 나머지는 없음.

## 수출 규정
`ITSAppUsesNonExemptEncryption=false` 가 들어 있어 질문이 나오지 않는다.
