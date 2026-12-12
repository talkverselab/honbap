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
  String get tabRecommend => 'Сіз үшін';

  @override
  String get tabMy => 'Күнделігім';

  @override
  String get tabOwner => 'Иесі';

  @override
  String get language => 'Тіл';

  @override
  String get langSystem => 'Құрылғы баптауы';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Болдырмау';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Жабу';

  @override
  String get retry => 'Қайталау';

  @override
  String get onboardTitle => 'Жалғыз барсаңыз да ыңғайлы орындар ғана';

  @override
  String get onboardSub => 'Сертификатталған орындар осы үш нәрсеге уәде берген. Қалғандары жалғыз баруға ыңғайлы көрінетін үміткерлер.';

  @override
  String get principleSeatTitle => 'Кез келген орын';

  @override
  String get principleSeatBody => 'Жалғыз қонақ та бос болса 2 немесе 4 орындық үстелге отыра алады. Үстелді бөлісуді сұрауы мүмкін орындар мұны алдын ала айтады.';

  @override
  String get principleMealTitle => 'Бір порция да толыққанды';

  @override
  String get principleMealBody => 'Бір порциялық тапсырыс қабылданады. Қосымша тағамдар азырақ берілетін орындар мұны алдын ала айтады.';

  @override
  String get principleRespectTitle => 'Ыңғайсыздықсыз';

  @override
  String get principleRespectBody => 'Ешкім асықтырмайды және басқа орынға ауысуды сұрамайды.';

  @override
  String get onboardLocation => 'Орналасуға рұқсат берсеңіз, жақын маңдағы орындарды ұсынамыз. Қолданба ашық тұрғанда бір орынның жанында 10 минуттан көп болсаңыз, ол «барған орын» ретінде автоматты түрде жазылады. Жазбаларды Күнделігімде кез келген уақытта өшіруге болады.';

  @override
  String get start => 'Бастау';

  @override
  String get roleTitle => 'Қолданбаны қалай пайдаланасыз?';

  @override
  String get roleCustomer => 'Қонақ ретінде бастау';

  @override
  String get roleCustomerBody => 'Тіркелусіз. Бағалар мен барған орындар серверде тек анонимді құрылғы нөмірімен сақталады, оның бәрін Күнделігімде өшіруге болады.';

  @override
  String get roleOwner => 'Иесі: кіру немесе тіркелу';

  @override
  String get roleOwnerBody => 'Бизнес тіркеу куәлігімен орныңызды тіркеп, демеушілік көрсетілімге төлеңіз.';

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
  String get ownerName => 'Аты немесе орын атауы';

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
  String get emailExists => 'Бұл email бұрын тіркелген';

  @override
  String authFailed(String error) {
    return 'Кіру мүмкін болмады: $error';
  }

  @override
  String get ownerTerms => 'Тіркелу арқылы бизнес деректеріңіздің Кореяның Ұлттық салық қызметінде тексерілуіне келісесіз.';

  @override
  String get ownerHomeTitle => 'Иесі';

  @override
  String get howItWorks => 'Орынды тіркеу (тегін) → бизнес куәлігі автоматты тексеріледі → бекітілгеннен кейін картада «Жалғыз асқа сертификатталған» орын ретінде көрінеді.';

  @override
  String get myStores => 'Менің орындарым';

  @override
  String get noStores => 'Әзірге тіркелген орын жоқ. Бизнес тіркеу куәлігінің суретін жүктесеңіз, бірнеше минутта картаға шығады.';

  @override
  String get registerStore => 'Орын тіркеу';

  @override
  String get free => 'Тегін';

  @override
  String get sponsorBuy => 'Демеушілік көрсетілімді сатып алу';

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
  String get orderPending => 'Төленбеген';

  @override
  String get orderFailed => 'Сәтсіз';

  @override
  String get deleteAccount => 'Аккаунтты жою';

  @override
  String get deleteAccountBody => 'Email, құпиясөз, аты, телефон нөмірі, тіркеу өтініштері (бизнес куәлігі мен мәзір суреттерімен) және жарнама өтініштері бірден өшіріледі және қалпына келмейді. Бекітіліп картаға шыққан орындар қалады, бірақ бұл аккаунтпен байланысы үзіледі. Төлем тарихы заңда белгіленген мерзім бойы сақталады.';

  @override
  String get deleteAccountDone => 'Аккаунт жойылды.';

  @override
  String get deleteAccountFailed => 'Жою мүмкін болмады. Сәлден соң қайталап көріңіз.';

  @override
  String get privacyPolicy => 'Құпиялық саясаты';

  @override
  String get termsOfUse => 'Пайдалану шарттары';

  @override
  String get support => 'Қолдау';

  @override
  String get signOut => 'Шығу';

  @override
  String get adInquiry => 'Купон және Instagram жарнамасы бойынша кеңес';

  @override
  String loggedInAs(String email) {
    return '$email ретінде кірдіңіз';
  }

  @override
  String get payTitle => 'Демеушілік көрсетілім';

  @override
  String get chooseStore => 'Қай орын?';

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
    return 'Айына $price';
  }

  @override
  String total(String amount) {
    return 'Барлығы $amount';
  }

  @override
  String get payNow => 'Төлеу';

  @override
  String get payOpening => 'Төлем беті браузерде ашылды. Төлеп болған соң осында қайтыңыз.';

  @override
  String get payWaiting => 'Төлем тексерілуде…';

  @override
  String get payDone => 'Төлем аяқталды. Демеушілік көрсетілім басталды.';

  @override
  String payFailed(String reason) {
    return 'Төлем сәтсіз: $reason';
  }

  @override
  String get payNeedStore => 'Алдымен орынды тіркеп, бекіттіру керек.';

  @override
  String get payTestNote => 'Қазір сынақ төлем режимі (нақты ақша алынбайды).';

  @override
  String get priceOnRequest => 'Келісім бойынша';

  @override
  String get sponsorExplain => 'Демеуші орындар іздеуде және «Сіз үшін» ұсыныстарында бірінші шығады және әрқашан «Демеуші» деп белгіленеді. Қонақтар бағасының рейтингімен араластырылмайды.';

  @override
  String get searchHint => 'Орын, мәзір, аудан немесе бекет атауы';

  @override
  String get placesHeader => 'Мекендер';

  @override
  String get storesHeader => 'Орындар';

  @override
  String get noStoresYet => 'Шартқа сай орын әзірге жоқ';

  @override
  String searchNothing(String q) {
    return '«$q» бойынша нәтиже жоқ';
  }

  @override
  String get filterHonbap => 'Жалғыз ас';

  @override
  String get filterHonsul => 'Жалғыз сусын';

  @override
  String get reset => 'Тазарту';

  @override
  String get registerMyStore => 'Орнымды тіркеу';

  @override
  String get sponsored => 'Демеуші';

  @override
  String get visitedBefore => 'Барғанмын';

  @override
  String menuMatch(String menu) {
    return 'Мәзір: $menu';
  }

  @override
  String get mapNeedsKey => 'Naver картасының Client ID енгізілсе, карта осында көрінеді.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Жалғыз қонаққа уәде';

  @override
  String get soloMenu => 'Бір адамдық мәзір';

  @override
  String get approx => 'шамамен ';

  @override
  String get estimateNote => '«шамамен» деп белгіленген бағалар орын растамаған болжамды мәндер. Нақты баға өзгеше болуы мүмкін.';

  @override
  String get ourRatings => 'Қонақтарымыздың бағасы';

  @override
  String get naverReviews => 'Naver пікірлері';

  @override
  String get directions => 'Бағыт';

  @override
  String get didYouVisit => 'Барып келдіңіз бе?';

  @override
  String get myRating => 'Менің бағам (басып өзгертіңіз)';

  @override
  String get markVisited => 'Барған орын деп белгілеу';

  @override
  String get markedVisited => 'Барған орын деп белгіленді (басып өшіріңіз)';

  @override
  String get visitedSaved => 'Барған орын ретінде сақталды';

  @override
  String get visitedRemoved => 'Жазба өшірілді';

  @override
  String get reportButton => 'Жалғыз баруға болмайды немесе жабылған';

  @override
  String get reportWhat => 'Не мәселе болды?';

  @override
  String reportDone(String reason, int n) {
    return 'Хабарлама қабылданды ($reason, барлығы $n). Тексеріп, жаңартамыз.';
  }

  @override
  String get preCertCandidate => 'Әзірге сертификатталмаған. «Жалғыз ас/сусын» деп ізделетіндіктен үміткер ретінде көрсетілді. Қате болса, төменде хабарлаңыз.';

  @override
  String get preCertFranchise => 'Әзірге сертификатталмаған, бірақ мұнда жалғыз қонақтар жиі болады.';

  @override
  String get seat => 'Орын';

  @override
  String get seatPromise => 'Кез келген орынға отыруға болады';

  @override
  String get meal => 'Ас';

  @override
  String get mealPromise => 'Бір порция да толық беріледі';

  @override
  String get sameForSolo => 'Бір адамдық тапсырыс та дәл солай';

  @override
  String get service => 'Қызмет';

  @override
  String get servicePromise => 'Ыңғайсыз жағдайға қалдырмайды';

  @override
  String get headsUp => 'Ескерту: {note}';

  @override
  String get noRatingsYet => 'Әзірге баға жоқ';

  @override
  String ratingLine(String avg, int n) {
    return '$avg ұпай · $n баға';
  }

  @override
  String howWasIt(String name) {
    return '$name қалай болды?';
  }

  @override
  String get tapOnce => 'Бір рет басыңыз. Алғашқы баға үшін 100p.';

  @override
  String get later => 'Кейін';

  @override
  String get recTitle => 'Бүгін қайда жалғыз тамақтанасыз?';

  @override
  String get recSub => '3 км ішінде әдеттегі баға деңгейіңіз, қашықтық, бағалар және барған орындарыңыз ескерілді.';

  @override
  String get surpriseButton => 'Не жерімді білмеймін';

  @override
  String get byScore => 'Ұпай бойынша';

  @override
  String get all => 'Барлығы';

  @override
  String recError(String error) {
    return 'Ұсыныстарды жүктеу мүмкін болмады: $error';
  }

  @override
  String get recEmpty => 'Жақын маңда әзірге тіркелген орын жоқ';

  @override
  String get profileTitle => 'Сізге ұқсас адамдар барған орындарды көру (міндетті емес)';

  @override
  String get similarTooltip => 'Маған ұқсас адамдардың ұсынысы';

  @override
  String soloMenuPrice(String price) {
    return 'бір адамдық мәзір шамамен $price';
  }

  @override
  String get myTitle => 'Жалғыз ас күнделігім';

  @override
  String get points => 'Ұпайлар';

  @override
  String get ratings => 'Бағалар';

  @override
  String get visits => 'Барғаным';

  @override
  String get badge => 'Белгіше';

  @override
  String get notYet => 'әзірге жоқ';

  @override
  String get pointsNote => 'Әр орынға алғашқы баға үшін 100p, 5 · 20 · 50 бағада белгіше мен бонус.';

  @override
  String get favorites => 'Тұрақты орындарым (👍 және жоғары)';

  @override
  String get favoritesEmpty => 'Әзірге жоқ. Барған орныңызға 👍 қойсаңыз, осында жиналады.';

  @override
  String get notAgain => 'Қайта бармаймын';

  @override
  String get visitsHeader => 'Барған орындар (GPS арқылы автоматты)';

  @override
  String get visitsNote => 'Қолданба ашық тұрғанда ең жақын орын жазылады. Қате болса, ✕ арқылы өшіріңіз — жазба серверден де өшеді.';

  @override
  String get auto => 'авто';

  @override
  String get manual => 'қолмен';

  @override
  String get areYouOwner => 'Сіз орын иесісіз бе?';

  @override
  String get ownerArea => 'Иесінің беті';

  @override
  String get adRequest => 'Жарнама сұрау';

  @override
  String get registerTitle => 'Орнымды тіркеу';

  @override
  String get myRegistrations => 'Өтініштерім';

  @override
  String get promise3 => 'Жалғыз қонаққа 3 уәде';

  @override
  String get promise3Body => '① Жалғыз қонақ кез келген орында қош келдіңіз ② Бір порция да толыққанды (өзгерістер алдын ала айтылады) ③ Ыңғайсыз жағдайға қалдырмау';

  @override
  String get storeName => 'Орын атауы';

  @override
  String get phoneOptional => 'Телефон (міндетті емес)';

  @override
  String get kind => 'Түрі';

  @override
  String get cuisinesMulti => 'Ас түрі (бірнешеуін таңдауға болады)';

  @override
  String get drinksMulti => 'Сусындар (бірнешеуін таңдауға болады)';

  @override
  String get seatQuestion => 'Орын — адам көп кезде жалғыз қонақтан үстелді бөлісуді сұрауыңыз мүмкін бе?';

  @override
  String get shareNoteHint => 'Қашан және қай үстелдер (мысалы, жұмыс күндері түсте 4 орындық үстелдер)';

  @override
  String get soloNoteHint => 'Бір адамдық тапсырыста не өзгереді (мысалы, 4 қосымша тағам → 3). Болмаса, бос қалдырыңыз';

  @override
  String get bizDocRequired => 'Бизнес тіркеу куәлігінің суреті (міндетті)';

  @override
  String get bizDocNote => 'Сурет серверге жүктеледі, сервер тіркеу нөмірін, атауын және басшыны автоматты оқып, Кореяның Ұлттық салық қызметінің деректерімен салыстырған соң бекітеді. Сурет жабық сақталады, тек тексеруге қолданылады және аккаунтты жойсаңыз, бірге өшіріледі.';

  @override
  String get bizDocUpload => 'Бизнес куәлігін жүктеу';

  @override
  String get menuPhotosOptional => 'Мәзір суреттері (міндетті емес, бірнешеу)';

  @override
  String get menuPhotosNote => 'Тағам атаулары мен бағаларын оқып, «бір адамдық мәзір» мен ұсыныстарда қолданамыз.';

  @override
  String get submitRegister => 'Өтініш жіберу';

  @override
  String get registering => 'Жүктелуде…';

  @override
  String get registerFree => 'Тіркелу тегін. Қонақтар бағасы белгілі бір санға жеткенде жарна енгізілуі мүмкін — ол туралы алдын ала хабарлаймыз.';

  @override
  String get needNameAndDoc => 'Орын атауы мен бизнес куәлігінің суреті міндетті';

  @override
  String get accepted => 'Қабылданды';

  @override
  String get acceptedBody => 'Бизнес куәлігі тексеріледі, әдетте бірнеше минутта орын картаға шығады. Нәтижені төмендегі «Өтініштерім» бөлімінен көріңіз.';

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
  String get regError => 'Тексерілуде (қатеден кейін қайталау)';

  @override
  String get regPending => 'Тексерілуде · әдетте бірнеше минут';

  @override
  String get adTitle => 'Жарнама сұрау';

  @override
  String get adWhich => 'Қандай жарнама керек?';

  @override
  String get adPlanTopLocal => 'Аудандық демеушілік орын';

  @override
  String get adPlanTopLocalDesc => 'Бір аудандағы 5–10 орын «Не жеймін?» және іздеу нәтижелерінің басында кезекпен шығады. Ең арзаны.';

  @override
  String get adPlanTopSolo => 'Жеке демеушілік орын';

  @override
  String get adPlanTopSoloDesc => 'Тек сіздің орныңыз іздеу мен «Сіз үшін» ұсыныстарының басында «Демеуші» белгісімен.';

  @override
  String get adPlanCoupon => 'Жеңілдік купоны';

  @override
  String get adPlanCouponDesc => 'Орын бетіне купон қойылады, қонақтар оны пікір ұпайларына алады.';

  @override
  String get adPlanInsta => 'Instagram аймақтық жарнамасы';

  @override
  String get adPlanInstaDesc => '«○○ ауданындағы жалғыз ас орындары» сияқты аймаққа бағытталған жарнаманы сіз үшін жасап, жүргіземіз.';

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
  String get adNote => 'Демеуші орындар «Демеуші» деп белгіленеді және қонақтар бағасымен не сертификат рейтингімен араластырылмайды. Бағасын хабарласқанда айтамыз.';

  @override
  String get adAccepted => 'Өтініш жіберілді';

  @override
  String get adAcceptedBody => 'Бір күн ішінде хабарласып, баға мен басталу күнін келісеміз, төлем туралы да сонда айтамыз.';

  @override
  String get adNeedNameContact => 'Орын атауы мен байланысты енгізіңіз';

  @override
  String adFailed(String error) {
    return 'Жіберу мүмкін болмады: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind: сертификатталған';
  }

  @override
  String badgePartner(String kind) {
    return 'Серіктес бренд · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind: үміткер';
  }

  @override
  String get myLocation => 'Менің орналасуым';

  @override
  String get locationDenied => 'Орналасу рұқсаты өшірулі, сондықтан қазіргі орныңызды анықтау мүмкін емес. Баптауларда рұқсат беріңіз.';

  @override
  String get locationOff => 'Орналасу қызметі өшірулі. Баптауларда қосыңыз.';

  @override
  String get locationFailed => 'Орналасуды анықтау мүмкін болмады. Сәлден соң қайта басыңыз.';

  @override
  String get openSettings => 'Баптауларды ашу';

  @override
  String get findNearby => 'Жақын орындарды табу';

  @override
  String get noStoresHint => 'Картаны жылжытып көріңіз немесе сүзгілерді азайтыңыз.';

  @override
  String get deleteMyData => 'Барлық жазбаларымды өшіру';

  @override
  String get deleteMyDataBody => 'Бағаларыңыз, барған орындарыңыз, ұпайларыңыз, жынысыңыз бен жас тобыңыз серверден толық өшіріледі және қалпына келмейді.';

  @override
  String get deleteMyDataDone => 'Барлық жазбалар өшірілді.';

  @override
  String get loadFailed => 'Жүктеу мүмкін болмады. Байланысты тексеріңіз.';

  @override
  String get ownerSignIn => 'Иесі: кіру немесе тіркелу';

  @override
  String get ownerGate => 'Орныңызды тіркеп, басқару үшін кіріңіз. Тіркелу тегін.';

  @override
  String get agreeTerms => 'Пайдалану шарттары мен Құпиялық саясатына келісемін';

  @override
  String get needAgree => 'Шарттар мен Құпиялық саясатына келісім беріңіз.';

  @override
  String get soloMainLegend => '👍 = жалғыз жеуге лайық негізгі тағам';

  @override
  String get noRatingsHint => 'Әзірге баға жоқ. Барған болсаңыз, алғашқы бағаны қалдырыңыз.';

  @override
  String get navDefault => 'Карталар';

  @override
  String get tooMany => 'Сұраулар тым көп. Сәлден соң қайталап көріңіз.';

  @override
  String get tierCertified => 'Сертификатталған';

  @override
  String get tierPartner => 'Серіктес бренд';

  @override
  String get tierFranchise => 'Жалғызға OK';

  @override
  String get tierCandidate => 'Үміткер';

  @override
  String get kindHonbap => 'Жалғыз ас';

  @override
  String get kindHonsul => 'Жалғыз сусын';

  @override
  String get kindBoth => 'Ас пен сусын';

  @override
  String get cuisineKorean => 'Корей';

  @override
  String get cuisineChinese => 'Қытай';

  @override
  String get cuisineJapanese => 'Жапон';

  @override
  String get cuisineWestern => 'Батыс';

  @override
  String get cuisineSnack => 'Көше тағамдары';

  @override
  String get cuisineMeat => 'Барбекю және гриль';

  @override
  String get cuisineChicken => 'Тауық';

  @override
  String get cuisineBurgerPizza => 'Бургер және пицца';

  @override
  String get cuisineAsian => 'Азия';

  @override
  String get cuisineCafe => 'Кафе және десерт';

  @override
  String get cuisineBar => 'Бар';

  @override
  String get drinkSoju => 'Соджу';

  @override
  String get drinkBeer => 'Сыра';

  @override
  String get drinkMakgeolli => 'Макколли';

  @override
  String get drinkWine => 'Шарап';

  @override
  String get drinkWhisky => 'Виски';

  @override
  String get drinkSake => 'Саке';

  @override
  String get drinkCocktail => 'Коктейль';

  @override
  String get reportNoSolo => 'Жалғызға лайық емес';

  @override
  String get reportClosed => 'Жабылған';

  @override
  String get reportMoved => 'Көшкен';

  @override
  String get reportOther => 'Басқа';

  @override
  String get shareNever => 'Үстел бөлісу сұралмайды';

  @override
  String get shareBusyHours => 'Адам көп кезде үстел бөлісу сұралуы мүмкін';

  @override
  String get shareSometimes => 'Үстел бөлісу сұралуы мүмкін';

  @override
  String get rateTwoDown => 'Қайта бармаймын';

  @override
  String get rateOneDown => 'Аш болсам әрі басқа амал болмаса ғана';

  @override
  String get rateOneUp => 'Тұрақты қонақ боламын';

  @override
  String get rateTwoUp => 'Досымды ертіп келемін. Мұндай орындар жабылмауы керек';

  @override
  String get rateTwoDownShort => 'Бармаймын';

  @override
  String get rateOneDownShort => 'Амал болмаса';

  @override
  String get rateOneUpShort => 'Тұрақты орын';

  @override
  String get rateTwoUpShort => 'Доспен келемін';

  @override
  String get genderF => 'Әйел';

  @override
  String get genderM => 'Ер';

  @override
  String get age10s => '10–19';

  @override
  String get age20s => '20–29';

  @override
  String get age30s => '30–39';

  @override
  String get age40s => '40–49';

  @override
  String get age50s => '50–59';

  @override
  String get age60s => '60+';
}
