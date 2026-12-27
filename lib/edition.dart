/// 같은 코드에서 스토어 상품 두 개를 만든다(2026-12-27 사용자 결정).
///   kr     = 한국인용 "혼술혼밥"(번들 ID com.talkverse.honbap): 한국어·영어, 사장님 기능 포함
///   travel = 외국인 여행자용 "Bap Korea"(com.talkverse.bapkorea): 한국어를 뺀 29개 언어, 트래블러 모드 고정, 사장님 기능 없음
/// 빌드할 때 `--dart-define=HONBAP_EDITION=travel` 을 붙이면 여행자용. 안드로이드 패키지 이름·앱 이름도 같은 값으로 갈린다(android/app/build.gradle.kts).
const edition = String.fromEnvironment('HONBAP_EDITION', defaultValue: 'kr');
const isTravel = edition == 'travel';

/// 여행자용 이름(번역하지 않는다).
const travelTitle = 'Bap Korea';
const travelShortName = 'Bap';
