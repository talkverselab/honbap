// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '혼술혼밥';

  @override
  String get appShortName => '혼술혼밥';

  @override
  String get tabFind => '찾기';

  @override
  String get tabRecommend => '맞춤 추천';

  @override
  String get tabMy => '내 기록장';

  @override
  String get tabOwner => '사장님';

  @override
  String get language => '언어';

  @override
  String get langSystem => '기기 설정';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => '취소';

  @override
  String get confirm => '확인';

  @override
  String get close => '닫기';

  @override
  String get retry => '다시 시도';

  @override
  String get onboardTitle => '혼자 가도 편한 가게만';

  @override
  String get onboardSub =>
      '인증 가게는 이 세 가지를 약속했어요. 그 밖의 가게는 혼자 가기 좋을 것으로 보이는 후보예요.';

  @override
  String get principleSeatTitle => '어느 자리든';

  @override
  String get principleSeatBody =>
      '1인 손님도 빈자리라면 2인석·4인석에 앉을 수 있어요. 합석을 부탁할 수 있는 가게는 미리 알려요.';

  @override
  String get principleMealTitle => '1인분도 제대로';

  @override
  String get principleMealBody => '1인분 주문을 받아요. 반찬이 줄어드는 가게는 미리 알려요.';

  @override
  String get principleRespectTitle => '눈치 없이';

  @override
  String get principleRespectBody => '재촉하거나 자리를 옮기라고 하지 않아요.';

  @override
  String get onboardLocation =>
      '위치 권한을 허용하면 근처 가게를 추천하고, 앱을 켜 둔 동안 가게 근처에 10분 넘게 머물면 \"간 곳\"으로 자동 기록해요. 기록은 내 기록장에서 언제든 지울 수 있어요.';

  @override
  String get start => '시작하기';

  @override
  String get roleTitle => '어떻게 쓰실 건가요?';

  @override
  String get roleCustomer => '손님으로 시작';

  @override
  String get roleCustomerBody =>
      '가입 없이 바로. 평가·기록은 이름 없이 기기 번호로만 서버에 저장되고, 내 기록장에서 모두 지울 수 있어요.';

  @override
  String get roleOwner => '사장님 로그인·가입';

  @override
  String get roleOwnerBody => '사업자등록증으로 가게를 등록하고 스폰서 노출을 결제해요.';

  @override
  String get ownerLoginTitle => '사장님 로그인';

  @override
  String get ownerSignupTitle => '사장님 가입';

  @override
  String get email => '이메일';

  @override
  String get password => '비밀번호';

  @override
  String get passwordHint => '8자 이상';

  @override
  String get ownerName => '이름 또는 상호';

  @override
  String get phone => '연락처';

  @override
  String get signIn => '로그인';

  @override
  String get signUp => '가입하기';

  @override
  String get switchToSignup => '계정이 없어요 · 가입';

  @override
  String get switchToLogin => '이미 계정이 있어요 · 로그인';

  @override
  String get loginFailed => '이메일 또는 비밀번호가 맞지 않아요';

  @override
  String get emailExists => '이미 가입된 이메일이에요';

  @override
  String authFailed(String error) {
    return '로그인하지 못했어요: $error';
  }

  @override
  String get ownerTerms => '가입하면 사업자 정보를 국세청에 조회하는 데 동의한 것으로 봐요.';

  @override
  String get ownerHomeTitle => '사장님';

  @override
  String get howItWorks =>
      '가게 등록(무료) → 사업자등록증 자동 확인 → 승인되면 지도에 \"혼밥 인증\" 가게로 표시돼요.';

  @override
  String get myStores => '내 가게';

  @override
  String get noStores => '아직 등록된 가게가 없어요. 사업자등록증 사진만 올리면 몇 분 안에 지도에 올라가요.';

  @override
  String get registerStore => '가게 등록';

  @override
  String get free => '무료';

  @override
  String get sponsorBuy => '스폰서 노출 결제';

  @override
  String sponsoredUntil(String date) {
    return '스폰서 노출 ~$date';
  }

  @override
  String get notSponsored => '스폰서 아님';

  @override
  String get registrationsHeader => '등록 요청';

  @override
  String get ordersHeader => '결제 내역';

  @override
  String get orderPaid => '결제 완료';

  @override
  String get orderPending => '미결제';

  @override
  String get orderFailed => '실패';

  @override
  String get deleteAccount => '계정 삭제';

  @override
  String get deleteAccountBody =>
      '이메일·비밀번호·이름·전화번호, 등록 신청(사업자등록증·메뉴판 사진 포함), 광고 신청 내용이 바로 지워지고 되돌릴 수 없습니다. 승인돼 지도에 올라간 가게는 남지만 이 계정과의 연결은 끊깁니다. 결제 내역은 법에서 정한 기간 동안 보관됩니다.';

  @override
  String get deleteAccountDone => '계정을 삭제했습니다.';

  @override
  String get deleteAccountFailed => '삭제하지 못했습니다. 잠시 뒤 다시 시도해 주세요.';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get termsOfUse => '이용약관';

  @override
  String get support => '문의';

  @override
  String get signOut => '로그아웃';

  @override
  String get adInquiry => '쿠폰·인스타 광고 상담';

  @override
  String loggedInAs(String email) {
    return '$email 로 로그인';
  }

  @override
  String get payTitle => '스폰서 노출 결제';

  @override
  String get chooseStore => '어느 가게?';

  @override
  String get chooseProduct => '상품';

  @override
  String get duration => '기간';

  @override
  String monthsN(int n) {
    return '$n개월';
  }

  @override
  String perMonth(String price) {
    return '월 $price';
  }

  @override
  String total(String amount) {
    return '결제 금액 $amount';
  }

  @override
  String get payNow => '결제하기';

  @override
  String get payOpening => '브라우저에 결제창을 열었어요. 결제를 마치면 여기로 돌아오세요.';

  @override
  String get payWaiting => '결제 확인 중…';

  @override
  String get payDone => '결제가 끝났어요. 스폰서 노출이 시작돼요.';

  @override
  String payFailed(String reason) {
    return '결제 실패: $reason';
  }

  @override
  String get payNeedStore => '먼저 가게를 등록하고 승인을 받아야 해요.';

  @override
  String get payTestNote => '지금은 테스트 결제 모드예요(실제 청구 없음).';

  @override
  String get priceOnRequest => '상담 후';

  @override
  String get sponsorExplain =>
      '스폰서 가게는 검색·맞춤 추천에서 먼저 보이고 항상 \"스폰서\"로 표시돼요. 손님 평가 순위와는 섞지 않아요.';

  @override
  String get searchHint => '가게·메뉴·지역·역 이름으로 찾기';

  @override
  String get placesHeader => '장소';

  @override
  String get storesHeader => '가게';

  @override
  String get noStoresYet => '조건에 맞는 가게가 아직 없어요';

  @override
  String searchNothing(String q) {
    return '\"$q\" 결과가 없어요';
  }

  @override
  String get filterHonbap => '혼밥';

  @override
  String get filterHonsul => '혼술';

  @override
  String get reset => '초기화';

  @override
  String get registerMyStore => '우리 가게 등록';

  @override
  String get sponsored => '스폰서';

  @override
  String get visitedBefore => '전에 간 곳';

  @override
  String menuMatch(String menu) {
    return '메뉴: $menu';
  }

  @override
  String get mapNeedsKey =>
      '네이버 지도 Client ID 를 넣으면 여기에 지도가 보여요.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => '혼밥 약속';

  @override
  String get soloMenu => '1인 메뉴';

  @override
  String get approx => '약 ';

  @override
  String get estimateNote =>
      '\"약\"이 붙은 가격은 본사·가게 확인 전의 추정값이에요. 실제 가격과 다를 수 있어요.';

  @override
  String get ourRatings => '우리 손님 평가';

  @override
  String get naverReviews => '네이버 리뷰 보기';

  @override
  String get directions => '길찾기';

  @override
  String get didYouVisit => '다녀오셨나요?';

  @override
  String get myRating => '내 평가 (눌러서 바꿀 수 있어요)';

  @override
  String get markVisited => '간 곳으로 기록';

  @override
  String get markedVisited => '간 곳으로 기록됨 (누르면 지움)';

  @override
  String get visitedSaved => '간 곳으로 기록했어요';

  @override
  String get visitedRemoved => '기록을 지웠어요';

  @override
  String get reportButton => '혼술혼밥이 안 되거나 없어진 가게예요';

  @override
  String get reportWhat => '무엇이 문제였나요?';

  @override
  String reportDone(String reason, int n) {
    return '신고 접수 ($reason $n건). 확인 후 반영할게요.';
  }

  @override
  String get preCertCandidate =>
      '인증 전 가게예요. \"혼밥·혼술\"로 검색되는 곳이라 후보로 보여 드려요. 아니면 아래에서 알려 주세요.';

  @override
  String get preCertFranchise => '인증 전 가게예요. 1인 손님이 흔한 곳이라 함께 보여 드려요.';

  @override
  String get seat => '자리';

  @override
  String get seatPromise => '어느 자리든 앉을 수 있어요';

  @override
  String get meal => '상차림';

  @override
  String get mealPromise => '1인분도 제대로 차려요';

  @override
  String get sameForSolo => '1인 주문도 똑같이 나와요';

  @override
  String get service => '응대';

  @override
  String get servicePromise => '눈치 주지 않아요';

  @override
  String headsUp(Object note) {
    return '미리 알림: $note';
  }

  @override
  String get noRatingsYet => '아직 평가 없음';

  @override
  String ratingLine(String avg, int n) {
    return '$avg점 · 평가 $n';
  }

  @override
  String howWasIt(String name) {
    return '$name 어땠어요?';
  }

  @override
  String get tapOnce => '한 번만 눌러 주세요. 첫 평가는 100p.';

  @override
  String get later => '나중에';

  @override
  String get recTitle => '오늘은 어디서 혼자 드실래요?';

  @override
  String get recSub => '지금 위치 3km 안에서 평소 드시는 가격대, 거리, 평가, 다녀오신 곳을 함께 봤어요.';

  @override
  String get surpriseButton => '뭐 먹을지 모르겠어요';

  @override
  String get byScore => '점수 순으로';

  @override
  String get all => '전체';

  @override
  String recError(String error) {
    return '추천을 불러오지 못했어요: $error';
  }

  @override
  String get recEmpty => '근처에 아직 등록된 가게가 없어요';

  @override
  String get profileTitle => '나와 비슷한 사람들이 간 곳도 보려면 (선택)';

  @override
  String get similarTooltip => '나와 비슷한 사람의 추천';

  @override
  String soloMenuPrice(String price) {
    return '1인 메뉴 약 $price';
  }

  @override
  String get myTitle => '내 혼밥 기록장';

  @override
  String get points => '포인트';

  @override
  String get ratings => '평가';

  @override
  String get visits => '간 곳';

  @override
  String get badge => '배지';

  @override
  String get notYet => '아직';

  @override
  String get pointsNote => '가게마다 첫 평가에 100p, 평가 5·20·50곳에 배지와 보너스.';

  @override
  String get favorites => '내 단골 지도 (👍 이상)';

  @override
  String get favoritesEmpty => '아직 없어요. 다녀온 가게에 👍를 남기면 여기에 쌓여요.';

  @override
  String get notAgain => '다시 안 갈 곳';

  @override
  String get visitsHeader => '간 곳 (GPS 자동 기록)';

  @override
  String get visitsNote =>
      '앱을 켜 둔 동안 가장 가까운 가게로 잡혀요. 잘못 잡혔으면 ✕ 로 지우세요. 지운 기록은 서버에서도 삭제돼요.';

  @override
  String get auto => '자동';

  @override
  String get manual => '직접';

  @override
  String get areYouOwner => '사장님이세요?';

  @override
  String get ownerArea => '사장님 페이지';

  @override
  String get adRequest => '광고 신청';

  @override
  String get registerTitle => '우리 가게 등록';

  @override
  String get myRegistrations => '내 등록';

  @override
  String get promise3 => '혼밥 약속 3가지';

  @override
  String get promise3Body =>
      '① 어느 자리든 1인 손님 환영 ② 1인분도 제대로(달라지는 점은 미리 알림) ③ 눈치 주지 않기';

  @override
  String get storeName => '가게 이름';

  @override
  String get phoneOptional => '연락처 (선택)';

  @override
  String get kind => '종류';

  @override
  String get cuisinesMulti => '음식 분류 (여러 개 가능)';

  @override
  String get drinksMulti => '술 (여러 개 가능)';

  @override
  String get seatQuestion => '자리 — 붐빌 때 합석을 부탁드릴 수 있나요?';

  @override
  String get shareNoteHint => '언제·어떤 자리인지 (예: 평일 점심 4인석)';

  @override
  String get soloNoteHint => '1인 주문 때 달라지는 점 (예: 반찬 4가지 → 3가지). 없으면 비워 두세요';

  @override
  String get bizDocRequired => '사업자등록증 사진 (필수)';

  @override
  String get bizDocNote =>
      '사진은 서버로 올라가고, 서버에서 사업자번호·상호·대표자를 자동으로 읽어 국세청 등록 정보와 맞춰 본 뒤 승인해요. 사진은 비공개로 보관해 확인에만 쓰고, 계정을 지우면 함께 지워져요.';

  @override
  String get bizDocUpload => '사업자등록증 올리기';

  @override
  String get menuPhotosOptional => '메뉴판 사진 (선택, 여러 장)';

  @override
  String get menuPhotosNote => '메뉴와 가격을 읽어 \"1인 메뉴\" 안내와 추천에 써요.';

  @override
  String get submitRegister => '등록 요청';

  @override
  String get registering => '올리는 중…';

  @override
  String get registerFree =>
      '등록은 무료예요. 손님 평가가 일정 수 이상 쌓이면 가입비를 안내드릴 수 있고, 그때는 미리 알려 드려요.';

  @override
  String get needNameAndDoc => '가게 이름과 사업자등록증 사진은 꼭 필요해요';

  @override
  String get accepted => '접수됐어요';

  @override
  String get acceptedBody =>
      '사업자등록증을 확인해 보통 몇 분 안에 지도에 올라가요. 결과는 아래 \"내 등록\"에서 볼 수 있어요.';

  @override
  String registerFailed(String error) {
    return '접수 실패: $error';
  }

  @override
  String get takePhoto => '촬영';

  @override
  String get fromGallery => '앨범에서 고르기';

  @override
  String get regApproved => '승인됨 · 지도에 올라갔어요';

  @override
  String regRejected(String reason) {
    return '반려 · $reason';
  }

  @override
  String get regError => '확인 중(오류 재시도)';

  @override
  String get regPending => '확인 중 · 보통 몇 분 안에 끝나요';

  @override
  String get adTitle => '광고 신청';

  @override
  String get adWhich => '어떤 광고를 원하세요?';

  @override
  String get adPlanTopLocal => '동네 공동 상위 노출';

  @override
  String get adPlanTopLocalDesc =>
      '같은 동네 가게 5~10곳이 함께 \"뭐 먹지?\"·검색 결과 맨 위에 번갈아 떠요. 가장 저렴.';

  @override
  String get adPlanTopSolo => '단독 상위 노출';

  @override
  String get adPlanTopSoloDesc => '우리 가게만 검색·맞춤 추천 맨 위에 \"스폰서\" 표시와 함께.';

  @override
  String get adPlanCoupon => '할인쿠폰';

  @override
  String get adPlanCouponDesc => '가게 상세에 쿠폰을 걸고, 손님이 리뷰 포인트로 받아 가요.';

  @override
  String get adPlanInsta => '인스타 지역 광고 대행';

  @override
  String get adPlanInstaDesc => '\"○○동 혼술혼밥 맛집\" 지역 타깃 광고를 대신 만들어 돌려요.';

  @override
  String get period => '기간';

  @override
  String get contact => '연락처(전화 또는 이메일)';

  @override
  String get noteOptional => '남길 말 (선택)';

  @override
  String get submit => '신청하기';

  @override
  String get sending => '보내는 중…';

  @override
  String get adNote =>
      '스폰서 가게는 결과에 \"스폰서\"로 표시되고, 손님 평가·인증 순위와는 섞지 않습니다. 단가는 연락 후 안내합니다.';

  @override
  String get adAccepted => '신청됐어요';

  @override
  String get adAcceptedBody => '하루 안에 연락드려 단가와 시작일을 정하고, 결제는 그때 안내드립니다.';

  @override
  String get adNeedNameContact => '가게 이름과 연락처를 적어 주세요';

  @override
  String adFailed(String error) {
    return '신청 실패: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind 인증';
  }

  @override
  String badgePartner(String kind) {
    return '제휴 브랜드 · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind 후보';
  }

  @override
  String get myLocation => '내 위치';

  @override
  String get locationDenied => '위치 권한이 꺼져 있어 현재 위치를 쓸 수 없어요. 설정에서 허용해 주세요.';

  @override
  String get locationOff => '위치 서비스가 꺼져 있어요. 설정에서 켜 주세요.';

  @override
  String get locationFailed => '현재 위치를 못 찾았어요. 잠시 후 다시 눌러 주세요.';

  @override
  String get openSettings => '설정 열기';

  @override
  String get findNearby => '근처 가게 찾기';

  @override
  String get noStoresHint => '지도를 옮기거나 필터를 줄여 보세요.';

  @override
  String get deleteMyData => '내 기록 모두 삭제';

  @override
  String get deleteMyDataBody =>
      '내 평가·방문 기록·포인트·성별과 나이대가 서버에서 모두 지워지고 되돌릴 수 없어요.';

  @override
  String get deleteMyDataDone => '기록을 모두 지웠어요.';

  @override
  String get loadFailed => '불러오지 못했어요. 연결을 확인해 주세요.';

  @override
  String get ownerSignIn => '사장님 로그인·가입';

  @override
  String get ownerGate => '가게를 등록하고 관리하려면 로그인해 주세요. 등록은 무료예요.';

  @override
  String get agreeTerms => '이용약관과 개인정보 처리방침에 동의해요';

  @override
  String get needAgree => '약관과 처리방침에 동의해 주세요.';

  @override
  String get soloMainLegend => '👍 = 혼자 먹기 좋은 대표 메뉴';

  @override
  String get noRatingsHint => '아직 평가가 없어요. 다녀오셨다면 첫 평가를 남겨 주세요.';

  @override
  String get navDefault => '기본 지도';

  @override
  String get tooMany => '요청이 너무 많아요. 잠시 뒤에 다시 해 주세요.';

  @override
  String get reachWalk => '도보';

  @override
  String reachCar(int n) {
    return '차 $n분';
  }

  @override
  String get reachCarHour => '차 1시간';

  @override
  String etaCar(int n) {
    return '차로 약 $n분';
  }

  @override
  String etaWalk(int n) {
    return '걸어서 약 $n분';
  }

  @override
  String get navTransit => '대중교통·걷기';

  @override
  String get navCar => '차로 가기(내비)';

  @override
  String get partnerRequest => '제휴 요청';

  @override
  String get partnerTitle => '혼술혼밥 제휴 요청';

  @override
  String get partnerIntro =>
      '세 가지 원칙을 지키겠다고 약속한 가게에 「혼밥 인증」 표시와 스티커를 드립니다. 지금은 비용이 없습니다. 필요한 서류는 사업자등록증 사진 하나입니다. 가게 이름과 주소는 등록증에서 저희가 확인합니다.';

  @override
  String get partnerP1 =>
      '자리 — 1인 손님도 어느 자리든 앉을 수 있습니다. 합석을 부탁할 수 있으면 미리 알립니다.';

  @override
  String get partnerP2 => '상차림 — 1인분 주문을 받습니다. 다른 점은 메뉴판과 앱에 미리 알립니다.';

  @override
  String get partnerP3 => '응대 — 눈치 주지 않고 재촉하지 않고 똑같이 대합니다.';

  @override
  String get partnerPhone => '연락처';

  @override
  String get partnerContact => '담당자 이름';

  @override
  String get partnerNote => '전할 말(선택)';

  @override
  String get partnerSubmit => '제휴 요청 보내기';

  @override
  String get partnerNeedAgree => '세 가지 원칙에 모두 동의해 주세요.';

  @override
  String partnerDone(String no) {
    return '제휴 요청 번호 $no\n운영자가 확인한 뒤 승인합니다. 문의할 때 이 번호를 알려 주세요.';
  }

  @override
  String get partnersHeader => '제휴 요청';

  @override
  String get partnerPending => '확인 중';

  @override
  String get partnerApproved => '승인됨';

  @override
  String partnerRejected(String reason) {
    return '보류: $reason';
  }

  @override
  String get partnerFailed => '요청을 보내지 못했습니다. 잠시 뒤에 다시 해 주세요.';

  @override
  String get partnerBizDoc => '사업자등록증 사진';

  @override
  String get partnerBizHint => '글자가 또렷하게 보이도록 정면에서 찍어 주세요.';

  @override
  String get partnerNeedDoc => '사업자등록증 사진과 연락처를 넣어 주세요.';

  @override
  String get qrLink => 'QR 스티커 연결';

  @override
  String get qrIntro =>
      '스티커를 붙인 뒤 여기서 찍으면 이 가게에 연결됩니다. 테이블 스티커는 번호를 고르고 찍으세요. 번호가 자동으로 하나씩 올라갑니다.';

  @override
  String get qrDoor => '문';

  @override
  String get qrTable => '테이블';

  @override
  String get qrCodeHint => '스티커 번호 6자리(카메라가 안 될 때)';

  @override
  String get qrLinkManual => '번호로 연결';

  @override
  String get qrNone => '연결한 스티커가 없습니다.';

  @override
  String get qrFail => '연결하지 못했습니다. 스티커 번호를 확인해 주세요.';

  @override
  String qrLinked(String where, String code) {
    return '$where에 연결했습니다 ($code)';
  }

  @override
  String qrTableN(String n) {
    return '테이블 $n';
  }

  @override
  String qrScans(String n, String m) {
    return '조회 $n회 · 최근 30일 $m회';
  }

  @override
  String get travelerMode => '트래블러 모드';

  @override
  String get travelerHint => '그 지역 대표 음식과 블로그에 많이 소개된 한국 음식을 먼저 보여 줍니다.';

  @override
  String get googleReviews => '구글 지도 리뷰';

  @override
  String get countryLabel => '국적 (선택)';

  @override
  String get ratingsByCountry => '국적별 평가';

  @override
  String dishFind(String name) {
    return '$name 파는 가게 찾기';
  }

  @override
  String get dishKnownFor => '대표 음식';

  @override
  String get dishKoreanName => '한국어 이름';

  @override
  String get dishGuess => '가게 이름과 업종으로 짐작한 것이라 실제 메뉴와 다를 수 있습니다.';

  @override
  String get partnerStoreName => '가게 이름';

  @override
  String get partnerBizLater => '사업자등록증은 지금 없어도 됩니다. 나중에 올릴 수 있습니다.';

  @override
  String get partnerNeedName => '가게 이름과 연락처를 적어 주세요.';

  @override
  String get partnerAddBiz => '사업자등록증 올리기';

  @override
  String get partnerAddMenu => '메뉴판 사진 올리기';

  @override
  String get partnerAttached => '올렸습니다.';

  @override
  String get closedNow => '영업 종료';

  @override
  String get openOnly => '영업 중인 곳만 보기';

  @override
  String showClosed(int n) {
    return '영업 끝난 곳 $n곳도 보기';
  }

  @override
  String continueWith(String name) {
    return '$name로 계속하기';
  }

  @override
  String get orEmail => '또는 이메일로';

  @override
  String get socialAgree => '계속하면 이용약관과 개인정보 처리방침에 동의한 것으로 봐요.';

  @override
  String get loginCancelled => '로그인을 취소했어요.';

  @override
  String get viewAsGuest => '손님에게 보이는 화면 보기';

  @override
  String get ownerAlsoGuest =>
      '사장님 계정으로 손님 기능도 그대로 써요. 찾기·추천·내 기록장 탭에서 손님처럼 둘러보세요.';

  @override
  String get menuManage => '메뉴·외국어 메뉴판';

  @override
  String get menuIntro => '메뉴와 가격을 넣으면 음식 사전에서 이름을 찾아 손님에게 30개 언어로 보여 줍니다.';

  @override
  String get menuAdd => '메뉴 추가';

  @override
  String get menuEdit => '메뉴 고치기';

  @override
  String get menuName => '메뉴 이름';

  @override
  String get menuPrice => '가격(원)';

  @override
  String get menuEnName => '영어 이름(선택)';

  @override
  String get menuEnHint => '번역이 맞지 않거나 없으면 직접 넣어 주세요.';

  @override
  String get menuSolo => '1인 주문 가능';

  @override
  String get menuSide => '사이드·음료';

  @override
  String get menuSave => '저장하고 번역하기';

  @override
  String get menuSaved => '저장했습니다.';

  @override
  String get menuUnsaved => '아직 저장하지 않은 변경이 있습니다.';

  @override
  String get menuEmpty => '아직 메뉴가 없습니다. 첫 메뉴를 넣어 보세요.';

  @override
  String get menuPreviewLang => '미리 볼 언어';

  @override
  String get menuHowDict => '사전';

  @override
  String get menuHowPart => '확인 필요';

  @override
  String get menuHowOwner => '직접 입력';

  @override
  String get menuHowRoman => '소리대로';

  @override
  String get menuHowHelp =>
      '“확인 필요”나 “소리대로”로 나온 메뉴는 사전에서 정확히 찾지 못한 것입니다. 메뉴를 눌러 영어 이름을 넣어 주세요.';

  @override
  String get menuOpenGuest => '손님 메뉴판';

  @override
  String get menuOpenPrint => '인쇄용 메뉴판(PDF)';

  @override
  String get menuNeedQr => '먼저 QR 을 만들어 주세요. 메뉴판은 QR 주소로 열립니다.';

  @override
  String get menuBadInput => '이름과 가격을 넣어 주세요.';

  @override
  String menuSaveFail(String reason) {
    return '저장하지 못했습니다. $reason';
  }

  @override
  String get menuDelete => '삭제';

  @override
  String get menuDone => '확인';

  @override
  String get qrMake => 'QR 만들기';

  @override
  String get qrMakeIntro =>
      '문이나 테이블마다 QR 을 만들어 직접 인쇄하세요. 손님이 찍으면 자기 언어로 메뉴판을 봅니다.';

  @override
  String qrMakeButton(String where) {
    return '$where QR 만들기';
  }

  @override
  String get qrMadeNone => '아직 만든 QR 이 없습니다.';

  @override
  String get qrOpenImage => 'QR 그림 열기';

  @override
  String get qrCopy => '주소 복사';

  @override
  String get qrCopied => '복사했습니다.';

  @override
  String get qrMakeFail => 'QR 을 만들지 못했습니다. 다시 해 주세요.';
}
