// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Іздеу';

  @override
  String get tabRecommend => 'Сізге';

  @override
  String get tabMy => 'Күнделігім';

  @override
  String get tabOwner => 'Иесі';

  @override
  String get language => 'Тіл';

  @override
  String get langSystem => 'Құрылғы тілі';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Бас тарту';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Жабу';

  @override
  String get retry => 'Қайталау';

  @override
  String get onboardTitle => 'Жалғыз келгенге қуанатын орындар ғана';

  @override
  String get onboardSub =>
      'Расталған мекемелер осы үш нәрсеге уәде берген. Қалғандары жалғыз тамақтануға ыңғайлы көрінетін үміткерлер.';

  @override
  String get principleSeatTitle => 'Кез келген орын';

  @override
  String get principleSeatBody =>
      'Жалғыз қонақ бос болса 2 немесе 4 орындық үстелге отыра алады. Үстелді бөлісуді сұрауы мүмкін мекемелер мұны алдын ала айтады.';

  @override
  String get principleMealTitle => 'Толыққанды бір порция';

  @override
  String get principleMealBody =>
      'Бір адамдық тапсырыс қабылданады. Қосымша тағамдар азырақ берілетін мекемелер мұны алдын ала айтады.';

  @override
  String get principleRespectTitle => 'Қысымсыз';

  @override
  String get principleRespectBody =>
      'Ешкім асықтырмайды және орныңызды ауыстыруды сұрамайды.';

  @override
  String get onboardLocation =>
      'Жақын маңдағы ұсыныстар үшін геолокацияға рұқсат беріңіз. Қолданба ашық тұрғанда мекеме жанында 10 минуттан артық болсаңыз, ол \"барған\" деп жазылады — кез келген жазбаны Күнделігімнен өшіре аласыз.';

  @override
  String get start => 'Бастау';

  @override
  String get roleTitle => 'Қолданбаны қалай пайдаланасыз?';

  @override
  String get roleCustomer => 'Мен қонақпын';

  @override
  String get roleCustomerBody =>
      'Тіркелу қажет емес. Бағалар мен барған орындар серверімізде анонимді құрылғы ID арқылы сақталады, оларды Күнделігімнен толық өшіре аласыз.';

  @override
  String get roleOwner => 'Мекеме иесі ретінде кіру';

  @override
  String get roleOwnerBody =>
      'Мекемеңізді бизнес куәлігімен тіркеп, мәзір мен QR кодтарын басқарыңыз.';

  @override
  String get ownerLoginTitle => 'Иесі ретінде кіру';

  @override
  String get ownerSignupTitle => 'Иесі ретінде тіркелу';

  @override
  String get email => 'Email';

  @override
  String get password => 'Құпиясөз';

  @override
  String get passwordHint => 'Кемінде 8 таңба';

  @override
  String get ownerName => 'Аты немесе мекеме атауы';

  @override
  String get phone => 'Телефон';

  @override
  String get signIn => 'Кіру';

  @override
  String get signUp => 'Тіркелу';

  @override
  String get switchToSignup => 'Аккаунтым жоқ · Тіркелу';

  @override
  String get switchToLogin => 'Аккаунтым бар · Кіру';

  @override
  String get loginFailed => 'Email немесе құпиясөз қате';

  @override
  String get emailExists => 'Бұл email бұрыннан тіркелген';

  @override
  String authFailed(String error) {
    return 'Кіру мүмкін болмады: $error';
  }

  @override
  String get ownerTerms =>
      'Тіркелу арқылы бизнес мәліметтеріңіздің Корея Ұлттық салық қызметінде тексерілуіне келісесіз.';

  @override
  String get ownerHomeTitle => 'Иесі';

  @override
  String get howItWorks =>
      'Мекемені тіркеңіз (тегін) → бизнес куәлігі автоматты түрде тексеріледі → бекітілгеннен кейін картада жалғыз қонаққа ыңғайлы деп расталған мекеме ретінде көрінеді.';

  @override
  String get myStores => 'Мекемелерім';

  @override
  String get noStores =>
      'Әзірге мекеме жоқ. Бизнес куәлігінің суретін жүктеңіз — бірнеше минутта картада боласыз.';

  @override
  String get registerStore => 'Мекемені тіркеу';

  @override
  String get free => 'Тегін';

  @override
  String get sponsorBuy => 'Демеушілік орын сатып алу';

  @override
  String sponsoredUntil(String date) {
    return 'Демеушілік $date дейін';
  }

  @override
  String get notSponsored => 'Демеушілік жоқ';

  @override
  String get registrationsHeader => 'Тіркеу өтініштері';

  @override
  String get ordersHeader => 'Төлемдер';

  @override
  String get orderPaid => 'Төленді';

  @override
  String get orderPending => 'Күтуде';

  @override
  String get orderFailed => 'Сәтсіз';

  @override
  String get deleteAccount => 'Аккаунтты жою';

  @override
  String get deleteAccountBody =>
      'Email, құпиясөз, аты-жөніңіз, телефон нөміріңіз, тіркеу өтініштері (бизнес куәлігі мен мәзір суреттерімен бірге) және жарнама өтініштері бірден өшіріледі, оларды қалпына келтіру мүмкін емес. Бекітілген мекемелер картада қалады, бірақ бұл аккаунтпен байланысы үзіледі. Төлем жазбалары заңда белгіленген мерзім бойы сақталады.';

  @override
  String get deleteAccountDone => 'Аккаунтыңыз жойылды.';

  @override
  String get deleteAccountFailed =>
      'Аккаунтты жою мүмкін болмады. Сәлден соң қайталап көріңіз.';

  @override
  String get privacyPolicy => 'Құпиялылық';

  @override
  String get termsOfUse => 'Шарттар';

  @override
  String get support => 'Қолдау';

  @override
  String get signOut => 'Шығу';

  @override
  String get adInquiry => 'Купон және Instagram жарнамасы бойынша сұрау';

  @override
  String loggedInAs(String email) {
    return '$email ретінде кірдіңіз';
  }

  @override
  String get payTitle => 'Демеушілік орын';

  @override
  String get chooseStore => 'Қай мекеме?';

  @override
  String get chooseProduct => 'Өнім';

  @override
  String get duration => 'Мерзімі';

  @override
  String monthsN(int n) {
    return '$n ай';
  }

  @override
  String perMonth(String price) {
    return '$price/ай';
  }

  @override
  String total(String amount) {
    return 'Барлығы $amount';
  }

  @override
  String get payNow => 'Төлеу';

  @override
  String get payOpening =>
      'Төлем беті браузерде ашылды. Аяқтаған соң осында оралыңыз.';

  @override
  String get payWaiting => 'Төлем күтілуде…';

  @override
  String get payDone => 'Төленді. Демеушілік орныңыз белсенді.';

  @override
  String payFailed(String reason) {
    return 'Төлем сәтсіз: $reason';
  }

  @override
  String get payNeedStore => 'Алдымен мекемені тіркеп, бекіттіріп алыңыз.';

  @override
  String get payTestNote => 'Сынақ төлем режимі — нақты ақша алынбайды.';

  @override
  String get priceOnRequest => 'Келісім бойынша';

  @override
  String get sponsorExplain =>
      'Демеуші мекемелер іздеуде және \"Сізге\" ұсыныстарында бірінші шығады және әрқашан \"Демеуші\" деп белгіленеді. Қонақтардың бағаларымен ешқашан араласпайды.';

  @override
  String get searchHint => 'Мекеме, тағам, аудан немесе бекет';

  @override
  String get placesHeader => 'Орындар';

  @override
  String get storesHeader => 'Мекемелер';

  @override
  String get noStoresYet => 'Әзірге сәйкес мекеме жоқ';

  @override
  String searchNothing(String q) {
    return '\"$q\" бойынша ештеңе табылмады';
  }

  @override
  String get filterHonbap => 'Жалғыз тамақ';

  @override
  String get filterHonsul => 'Жалғыз сусын';

  @override
  String get reset => 'Тазарту';

  @override
  String get registerMyStore => 'Мекемемді тіркеу';

  @override
  String get sponsored => 'Демеуші';

  @override
  String get visitedBefore => 'Барғанмын';

  @override
  String menuMatch(String menu) {
    return 'Мәзір: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Картаны осында көру үшін Naver Map Client ID қосыңыз.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Жалғыз қонаққа уәде';

  @override
  String get soloMenu => 'Бір адамдық мәзір';

  @override
  String get approx => 'шамамен ';

  @override
  String get estimateNote =>
      '\"шамамен\" деп белгіленген бағалар мекеме әлі растамаған болжамды бағалар. Нақты баға өзгеше болуы мүмкін.';

  @override
  String get ourRatings => 'Қонақтар бағасы';

  @override
  String get naverReviews => 'Naver пікірлері';

  @override
  String get directions => 'Бағыт';

  @override
  String get didYouVisit => 'Осында болдыңыз ба?';

  @override
  String get myRating => 'Менің бағам (өзгерту үшін басыңыз)';

  @override
  String get markVisited => 'Барған деп белгілеу';

  @override
  String get markedVisited =>
      'Барған деп белгіленді (алып тастау үшін басыңыз)';

  @override
  String get visitedSaved => 'Барған деп сақталды';

  @override
  String get visitedRemoved => 'Жазба өшірілді';

  @override
  String get reportButton => 'Жалғыз келуге ыңғайсыз немесе жабылған';

  @override
  String get reportWhat => 'Не дұрыс болмады?';

  @override
  String reportDone(String reason, int n) {
    return 'Хабарланды ($reason, әзірге $n). Тексеріп, жаңартамыз.';
  }

  @override
  String get preCertCandidate =>
      'Әлі расталмаған. Адамдар оны \"жалғыз тамақтану\" деп іздейтіндіктен үміткер ретінде көрсетілуде. Қате болса, төменде хабарлаңыз.';

  @override
  String get preCertFranchise =>
      'Әлі расталмаған, бірақ мұнда жалғыз тамақтану әдеттегі жағдай.';

  @override
  String get seat => 'Орын';

  @override
  String get seatPromise => 'Кез келген жерге отырыңыз';

  @override
  String get meal => 'Тағам';

  @override
  String get mealPromise => 'Толыққанды бір порция';

  @override
  String get sameForSolo => 'Бір адамдық тапсырыс та дәл солай беріледі';

  @override
  String get service => 'Қызмет';

  @override
  String get servicePromise => 'Қысымсыз';

  @override
  String headsUp(Object note) {
    return 'Алдын ала ескерту: $note';
  }

  @override
  String get noRatingsYet => 'Әлі баға жоқ';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n баға';
  }

  @override
  String howWasIt(String name) {
    return '$name қалай болды?';
  }

  @override
  String get tapOnce => 'Бір рет басыңыз. Алғашқы баға үшін 100p.';

  @override
  String get later => 'Кейінірек';

  @override
  String get recTitle => 'Бүгін жалғыз қайда тамақтанасыз?';

  @override
  String get recSub =>
      '3 км ішінде әдеттегі баға деңгейіңізді, қашықтықты, бағаларды және барған орындарыңызды ескереміз.';

  @override
  String get surpriseButton => 'Таңғалдырыңыз';

  @override
  String get byScore => 'Ұпай бойынша';

  @override
  String get all => 'Барлығы';

  @override
  String recError(String error) {
    return 'Ұсыныстарды жүктеу мүмкін болмады: $error';
  }

  @override
  String get recEmpty => 'Жақын маңда әлі тіркелген мекеме жоқ';

  @override
  String get profileTitle =>
      'Сізге ұқсас адамдар баратын орындарды көру (міндетті емес)';

  @override
  String get similarTooltip => 'Маған ұқсас адамдардың ұсыныстары';

  @override
  String soloMenuPrice(String price) {
    return 'бір адамдық мәзір шамамен $price';
  }

  @override
  String get myTitle => 'Жалғыз тамақтану күнделігім';

  @override
  String get points => 'Ұпайлар';

  @override
  String get ratings => 'Бағалар';

  @override
  String get visits => 'Барған';

  @override
  String get badge => 'Белгі';

  @override
  String get notYet => 'жоқ';

  @override
  String get pointsNote =>
      'Әр мекемеге алғашқы баға үшін 100p, 5 · 20 · 50 бағада белгі мен бонустар.';

  @override
  String get favorites => 'Тұрақты орындарым (👍 және жоғары)';

  @override
  String get favoritesEmpty =>
      'Әзірге бос. Барған мекемеңізге 👍 қойыңыз — ол осында пайда болады.';

  @override
  String get notAgain => 'Енді бармаймын';

  @override
  String get visitsHeader => 'Барған (GPS арқылы автоматты)';

  @override
  String get visitsNote =>
      'Қолданба ашық тұрғанда ең жақын мекеме бойынша жазылады. Орын қате ме? ✕ басыңыз — серверден де өшіріледі.';

  @override
  String get auto => 'авто';

  @override
  String get manual => 'қолмен';

  @override
  String get areYouOwner => 'Мекеме иесісіз бе?';

  @override
  String get ownerArea => 'Иесінің беті';

  @override
  String get adRequest => 'Жарнамаға өтініш';

  @override
  String get registerTitle => 'Мекемемді тіркеу';

  @override
  String get myRegistrations => 'Өтініштерім';

  @override
  String get promise3 => 'Жалғыз қонаққа үш уәде';

  @override
  String get promise3Body =>
      '① Жалғыз қонаққа кез келген орын ашық ② Толыққанды бір порция (айырмашылықтар алдын ала айтылады) ③ Қысымсыз';

  @override
  String get storeName => 'Мекеме атауы';

  @override
  String get phoneOptional => 'Телефон (міндетті емес)';

  @override
  String get kind => 'Түрі';

  @override
  String get cuisinesMulti => 'Ас үй (бірнешеуін таңдаңыз)';

  @override
  String get drinksMulti => 'Сусындар (бірнешеуін таңдаңыз)';

  @override
  String get seatQuestion =>
      'Орындар — адам көп кезде жалғыз қонақтан үстелді бөлісуді сұрауыңыз мүмкін бе?';

  @override
  String get shareNoteHint =>
      'Қашан және қай үстелдер (мысалы, жұмыс күндері түскі ас, 4 орындық үстелдер)';

  @override
  String get soloNoteHint =>
      'Бір адамдық тапсырыста не өзгереді (мысалы, 4 түрлі тіскебасар → 3). Ештеңе өзгермесе, бос қалдырыңыз';

  @override
  String get bizDocRequired => 'Бизнес куәлігінің суреті (міндетті)';

  @override
  String get bizDocNote =>
      'Сурет серверімізге жүктеліп, автоматты түрде оқылады (тіркеу нөмірі, атауы, иесі), содан кейін Ұлттық салық қызметінің деректерімен салыстырылады. Ол жабық сақталады, тек осы тексеру үшін қолданылады және аккаунтыңызды жойғанда өшіріледі.';

  @override
  String get bizDocUpload => 'Бизнес куәлігін жүктеу';

  @override
  String get menuPhotosOptional => 'Мәзір суреттері (міндетті емес, бірнеше)';

  @override
  String get menuPhotosNote =>
      '\"Бір адамдық мәзір\" мен ұсыныстар үшін тағам атаулары мен бағаларын оқимыз.';

  @override
  String get submitRegister => 'Жіберу';

  @override
  String get registering => 'Жүктелуде…';

  @override
  String get registerFree =>
      'Тіркелу тегін. Мекеме белгілі бір мөлшерде баға жинағаннан кейін ақы енгізуіміз мүмкін — бұл туралы алдын ала хабарлаймыз.';

  @override
  String get needNameAndDoc =>
      'Мекеме атауы мен бизнес куәлігінің суреті міндетті';

  @override
  String get accepted => 'Қабылданды';

  @override
  String get acceptedBody =>
      'Бизнес куәлігін тексереміз, әдетте мекеме бірнеше минутта картаға шығады. Нәтижені төмендегі \"Өтініштерім\" бөлімінен көріңіз.';

  @override
  String registerFailed(String error) {
    return 'Жіберу мүмкін болмады: $error';
  }

  @override
  String get takePhoto => 'Суретке түсіру';

  @override
  String get fromGallery => 'Галереядан таңдау';

  @override
  String get regApproved => 'Бекітілді · картада';

  @override
  String regRejected(String reason) {
    return 'Қабылданбады · $reason';
  }

  @override
  String get regError => 'Тексерілуде (қатеден кейін қайта әрекет)';

  @override
  String get regPending => 'Тексерілуде · әдетте бірнеше минут';

  @override
  String get adTitle => 'Жарнамаға өтініш';

  @override
  String get adWhich => 'Қандай жарнама қажет?';

  @override
  String get adPlanTopLocal => 'Аудандық демеушілік орын';

  @override
  String get adPlanTopLocalDesc =>
      'Жақын маңдағы 5–10 мекеме \"Не жесем?\" және іздеу нәтижелерінің басында кезекпен шығады. Ең арзаны.';

  @override
  String get adPlanTopSolo => 'Жеке демеушілік орын';

  @override
  String get adPlanTopSoloDesc =>
      'Іздеу мен \"Сізге\" ұсыныстарының басында тек сіздің мекемеңіз, \"Демеуші\" белгісімен.';

  @override
  String get adPlanCoupon => 'Жеңілдік купоны';

  @override
  String get adPlanCouponDesc =>
      'Мекеме бетінде купон; қонақтар оны пікір ұпайларына алады.';

  @override
  String get adPlanInsta => 'Instagram-дағы жергілікті жарнама';

  @override
  String get adPlanInstaDesc =>
      'Сіз үшін аумаққа бағытталған Instagram жарнамасын жасап, жүргіземіз.';

  @override
  String get period => 'Мерзімі';

  @override
  String get contact => 'Байланыс (телефон немесе email)';

  @override
  String get noteOptional => 'Ескертпе (міндетті емес)';

  @override
  String get submit => 'Жіберу';

  @override
  String get sending => 'Жіберілуде…';

  @override
  String get adNote =>
      'Демеуші мекемелер \"Демеуші\" деп белгіленеді және қонақтар бағасымен не растау рейтингімен ешқашан араласпайды. Бағасын қоңырау шалғанда айтамыз.';

  @override
  String get adAccepted => 'Өтініш жіберілді';

  @override
  String get adAcceptedBody =>
      'Бір күн ішінде баға мен басталу күнін келісу үшін хабарласамыз, төлемді де сонда түсіндіреміз.';

  @override
  String get adNeedNameContact =>
      'Мекеме атауы мен байланыс деректерін енгізіңіз';

  @override
  String adFailed(String error) {
    return 'Жіберу мүмкін болмады: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind расталған';
  }

  @override
  String badgePartner(String kind) {
    return 'Серіктес бренд · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Жалғыз келуге ыңғайлы';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Расталмаған';
  }

  @override
  String get myLocation => 'Менің орным';

  @override
  String get locationDenied =>
      'Геолокация рұқсаты өшірулі, сондықтан қайда екеніңізді анықтай алмаймыз. Параметрлерде рұқсат беріңіз.';

  @override
  String get locationOff =>
      'Геолокация қызметтері өшірулі. Параметрлерде қосыңыз.';

  @override
  String get locationFailed =>
      'Орныңызды анықтау мүмкін болмады. Сәлден соң қайталап көріңіз.';

  @override
  String get openSettings => 'Параметрлерді ашу';

  @override
  String get findNearby => 'Жақын маңнан табу';

  @override
  String get noStoresHint =>
      'Картаны жылжытып көріңіз немесе сүзгілерді азайтыңыз.';

  @override
  String get deleteMyData => 'Барлық жазбаларымды жою';

  @override
  String get deleteMyDataBody =>
      'Бағаларыңыз, барған орындарыңыз, ұпайларыңыз, жынысыңыз бен жас тобыңыз серверімізден өшіріледі, оларды қалпына келтіру мүмкін емес.';

  @override
  String get deleteMyDataDone => 'Барлық жазбаларыңыз жойылды.';

  @override
  String get loadFailed =>
      'Жүктеу мүмкін болмады. Интернет байланысын тексеріңіз.';

  @override
  String get ownerSignIn => 'Иесі ретінде кіру';

  @override
  String get ownerGate =>
      'Мекемеңізді тіркеу және басқару үшін кіріңіз. Тіркелу тегін.';

  @override
  String get agreeTerms =>
      'Пайдалану шарттары мен Құпиялылық саясатына келісемін';

  @override
  String get needAgree => 'Шарттар мен Құпиялылық саясатына келісім беріңіз.';

  @override
  String get soloMainLegend => '👍 = бір адамға жақсы негізгі тағам';

  @override
  String get noRatingsHint =>
      'Әлі баға жоқ. Осында болсаңыз, алғашқы бағаны қалдырыңыз.';

  @override
  String get navDefault => 'Карталар';

  @override
  String get tooMany => 'Сұраулар тым көп. Кейінірек қайталап көріңіз.';

  @override
  String get reachWalk => 'Жаяу';

  @override
  String reachCar(int n) {
    return 'Көлікпен $n мин';
  }

  @override
  String get reachCarHour => 'Көлікпен 1 сағ';

  @override
  String etaCar(int n) {
    return 'Көлікпен ~$n мин';
  }

  @override
  String etaWalk(int n) {
    return 'Жаяу ~$n мин';
  }

  @override
  String get navTransit => 'Қоғамдық көлік және жаяу';

  @override
  String get navCar => 'Көлікпен (навигация)';

  @override
  String get partnerRequest => 'Серіктестікке өтініш';

  @override
  String get partnerTitle => 'Серіктестік өтініші';

  @override
  String get partnerIntro =>
      'Үш қағидаға уәде берген мекемелер \"Жалғыз қонаққа ыңғайлы деп расталған\" белгісін және есікке арналған стикер алады. Әзірге тегін. Қажетті жалғыз құжат — бизнесті тіркеу куәлігінің суреті. Мекеме атауы мен мекенжайын содан оқимыз.';

  @override
  String get partnerP1 =>
      'Орын — жалғыз қонақ кез келген бос орынға отыра алады. Үстелді бөлісуді сұрауымыз мүмкін болса, алдын ала айтамыз.';

  @override
  String get partnerP2 =>
      'Порция — бір адамдық тапсырыс қабылдаймыз. Кез келген айырмашылық мәзірде және қолданбада көрсетіледі.';

  @override
  String get partnerP3 =>
      'Қызмет — қысымсыз, асықтырмай, бәріне бірдей құрмет.';

  @override
  String get partnerPhone => 'Телефон';

  @override
  String get partnerContact => 'Жауапты адамның аты';

  @override
  String get partnerNote => 'Ескертпе (міндетті емес)';

  @override
  String get partnerSubmit => 'Өтініш жіберу';

  @override
  String get partnerNeedAgree => 'Үш қағиданың барлығына келісім беріңіз.';

  @override
  String partnerDone(String no) {
    return 'Өтініш нөмірі $no\nБіздің команда қарап шығып, бекітеді. Бізге хабарласқанда осы нөмірді айтыңыз.';
  }

  @override
  String get partnersHeader => 'Серіктестік өтініштері';

  @override
  String get partnerPending => 'Қаралуда';

  @override
  String get partnerApproved => 'Бекітілді';

  @override
  String partnerRejected(String reason) {
    return 'Тоқтатылды: $reason';
  }

  @override
  String get partnerFailed =>
      'Өтінішті жіберу мүмкін болмады. Сәлден соң қайталап көріңіз.';

  @override
  String get partnerBizDoc => 'Бизнесті тіркеу куәлігі';

  @override
  String get partnerBizHint =>
      'Мәтін анық көрінуі үшін тура қарсы алдынан түсіріңіз.';

  @override
  String get partnerNeedDoc => 'Куәлік суреті мен телефон нөмірін қосыңыз.';

  @override
  String get qrLink => 'QR стикерлерді байланыстыру';

  @override
  String get qrIntro =>
      'Стикерді жапсырыңыз, содан кейін осы мекемеге байланыстыру үшін осында сканерлеңіз. Үстел стикерлері үшін алдымен нөмірді таңдаңыз; әр сканерден кейін ол бірге артады.';

  @override
  String get qrDoor => 'Есік';

  @override
  String get qrTable => 'Үстел';

  @override
  String get qrCodeHint => '6 таңбалы стикер коды (камера істемесе)';

  @override
  String get qrLinkManual => 'Код арқылы байланыстыру';

  @override
  String get qrNone => 'Әзірге байланыстырылған стикер жоқ.';

  @override
  String get qrFail => 'Байланыстыру мүмкін болмады. Стикер кодын тексеріңіз.';

  @override
  String qrLinked(String where, String code) {
    return 'Байланыстырылды: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return '$n-үстел';
  }

  @override
  String qrScans(String n, String m) {
    return '$n сканер · 30 күнде $m';
  }

  @override
  String get travelerMode => 'Саяхатшы режимі';

  @override
  String get travelerHint =>
      'Алдымен жергілікті атақты тағамдар, содан кейін тағам блогтарында жиі аталатын корей тағамдары.';

  @override
  String get googleReviews => 'Google Maps пікірлері';

  @override
  String get countryLabel => 'Қай елденсіз? (міндетті емес)';

  @override
  String get ratingsByCountry => 'Азаматтығы бойынша бағалар';

  @override
  String dishFind(String name) {
    return '$name бар орындарды табу';
  }

  @override
  String get dishKnownFor => 'Атақты тағамы';

  @override
  String get dishKoreanName => 'Корейше атауы';

  @override
  String get dishGuess =>
      'Мекеме атауы мен түріне қарап болжанған, нақты мәзір өзгеше болуы мүмкін.';

  @override
  String get partnerStoreName => 'Дүкен атауы';

  @override
  String get partnerBizLater =>
      'Кәсіпкерлік куәлігі қазір міндетті емес. Кейін жүктей аласыз.';

  @override
  String get partnerNeedName => 'Дүкен атауы мен телефон нөмірін жазыңыз.';

  @override
  String get partnerAddBiz => 'Кәсіпкерлік куәлігін жүктеу';

  @override
  String get partnerAddMenu => 'Мәзір суреттерін жүктеу';

  @override
  String get partnerAttached => 'Жүктелді.';

  @override
  String get closedNow => 'Қазір жабық';

  @override
  String get openOnly => 'Тек ашық орындар';

  @override
  String showClosed(int n) {
    return 'Жабық $n орынды да көрсету';
  }

  @override
  String continueWith(String name) {
    return '$name арқылы жалғастыру';
  }

  @override
  String get orEmail => 'немесе электрондық пошта';

  @override
  String get socialAgree =>
      'Жалғастыру арқылы Пайдалану шарттары мен Құпиялық саясатына келісесіз.';

  @override
  String get loginCancelled => 'Кіру тоқтатылды.';

  @override
  String get viewAsGuest => 'Қонақтарға көрінетін экранды көру';

  @override
  String get ownerAlsoGuest =>
      'Иесі аккаунты қонақ аккаунты ретінде де жұмыс істейді. Іздеу, Ұсыныстар және Менің жазбам беттерін қонақ секілді қараңыз.';

  @override
  String get menuManage => 'Мәзір және аударма';

  @override
  String get menuIntro =>
      'Тағамдар мен бағаларды қосыңыз. Әр атауды тағам сөздігінен іздеп, қонақтарға 30 тілде көрсетеміз.';

  @override
  String get menuAdd => 'Тағам қосу';

  @override
  String get menuEdit => 'Тағамды өңдеу';

  @override
  String get menuName => 'Атауы (корей тілінде)';

  @override
  String get menuPrice => 'Бағасы (вон)';

  @override
  String get menuEnName => 'Ағылшынша атауы (міндетті емес)';

  @override
  String get menuEnHint => 'Аударма қате немесе жоқ болса, толтырыңыз.';

  @override
  String get menuSolo => '1 адамға болады';

  @override
  String get menuSide => 'Гарнир немесе сусын';

  @override
  String get menuSave => 'Сақтау және аудару';

  @override
  String get menuSaved => 'Сақталды.';

  @override
  String get menuUnsaved => 'Әлі сақталмаған өзгерістер бар.';

  @override
  String get menuEmpty => 'Әзірге тағам жоқ. Алғашқы тағамды қосыңыз.';

  @override
  String get menuPreviewLang => 'Алдын ала қарау тілі';

  @override
  String get menuHowDict => 'Сөздік';

  @override
  String get menuHowPart => 'Тексеріңіз';

  @override
  String get menuHowOwner => 'Өзіңіз жазған';

  @override
  String get menuHowRoman => 'Тек дыбысталуы';

  @override
  String get menuHowHelp =>
      '«Тексеріңіз» немесе «Тек дыбысталуы» белгісі бар тағамдар сөздіктен дәл табылмады. Тағамды басып, ағылшынша атауын қосыңыз.';

  @override
  String get menuOpenGuest => 'Қонақ мәзірі';

  @override
  String get menuOpenPrint => 'Мәзірді басып шығару (PDF)';

  @override
  String get menuNeedQr =>
      'Алдымен QR жасаңыз — мәзір оның сілтемесінен ашылады.';

  @override
  String get menuBadInput => 'Атауы мен бағасын енгізіңіз.';

  @override
  String menuSaveFail(String reason) {
    return 'Сақталмады. $reason';
  }

  @override
  String get menuDelete => 'Жою';

  @override
  String get menuDone => 'Дайын';

  @override
  String get qrMake => 'QR жасау';

  @override
  String get qrMakeIntro =>
      'Есікке немесе әр үстелге QR жасап, өзіңіз басып шығарыңыз. Қонақтар оны сканерлеп, мәзірді өз тілінде оқиды.';

  @override
  String qrMakeButton(String where) {
    return '$where үшін QR жасау';
  }

  @override
  String get qrMadeNone => 'Әзірге QR жоқ.';

  @override
  String get qrOpenImage => 'QR суретін ашу';

  @override
  String get qrCopy => 'Сілтемені көшіру';

  @override
  String get qrCopied => 'Көшірілді.';

  @override
  String get qrMakeFail => 'QR жасалмады. Қайталап көріңіз.';
}
