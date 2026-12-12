// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Qidirish';

  @override
  String get tabRecommend => 'Siz uchun';

  @override
  String get tabMy => 'Kundaligim';

  @override
  String get tabOwner => 'Tadbirkor';

  @override
  String get language => 'Til';

  @override
  String get langSystem => 'Qurilma sozlamasi';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Yopish';

  @override
  String get retry => 'Qayta urinish';

  @override
  String get onboardTitle => 'Faqat yolgʻiz kelganlarga qulay joylar';

  @override
  String get onboardSub => 'Sertifikatlangan joylar shu uch narsani vaʼda qilgan. Qolganlari yolgʻiz borishga qulay koʻrinadigan nomzodlar.';

  @override
  String get principleSeatTitle => 'Istalgan joyda';

  @override
  String get principleSeatBody => 'Yolgʻiz mehmon ham boʻsh boʻlsa 2 yoki 4 kishilik stolga oʻtira oladi. Stolni boshqalar bilan boʻlishishni soʻrashi mumkin boʻlgan joylar buni oldindan aytadi.';

  @override
  String get principleMealTitle => 'Bir porsiya ham toʻliq';

  @override
  String get principleMealBody => 'Bir porsiyalik buyurtma qabul qilinadi. Qoʻshimcha taomlar kamroq beriladigan joylar buni oldindan aytadi.';

  @override
  String get principleRespectTitle => 'Noqulayliksiz';

  @override
  String get principleRespectBody => 'Hech kim shoshiltirmaydi va boshqa joyga oʻtishni soʻramaydi.';

  @override
  String get onboardLocation => 'Joylashuvga ruxsat bersangiz, yaqin joylarni tavsiya qilamiz. Ilova ochiq paytda biror joy yonida 10 daqiqadan koʻp tursangiz, u «borgan joy» sifatida avtomatik yoziladi. Yozuvlarni Kundaligimda istalgan vaqt oʻchirish mumkin.';

  @override
  String get start => 'Boshlash';

  @override
  String get roleTitle => 'Ilovadan qanday foydalanasiz?';

  @override
  String get roleCustomer => 'Mehmon sifatida boshlash';

  @override
  String get roleCustomerBody => 'Roʻyxatdan oʻtmasdan. Baho va tashriflar serverda faqat anonim qurilma raqami bilan saqlanadi, ularning hammasini Kundaligimda oʻchirish mumkin.';

  @override
  String get roleOwner => 'Tadbirkor: kirish yoki roʻyxatdan oʻtish';

  @override
  String get roleOwnerBody => 'Biznes roʻyxatdan oʻtganlik guvohnomasi bilan joyingizni qoʻshing va homiylik joylashuviga toʻlang.';

  @override
  String get ownerLoginTitle => 'Tadbirkor sifatida kirish';

  @override
  String get ownerSignupTitle => 'Tadbirkor sifatida roʻyxatdan oʻtish';

  @override
  String get email => 'Email';

  @override
  String get password => 'Parol';

  @override
  String get passwordHint => 'Kamida 8 belgi';

  @override
  String get ownerName => 'Ism yoki joy nomi';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Kirish';

  @override
  String get signUp => 'Roʻyxatdan oʻtish';

  @override
  String get switchToSignup => 'Hisobim yoʻq · Roʻyxatdan oʻtish';

  @override
  String get switchToLogin => 'Hisobim bor · Kirish';

  @override
  String get loginFailed => 'Email yoki parol notoʻgʻri';

  @override
  String get emailExists => 'Bu email allaqachon roʻyxatdan oʻtgan';

  @override
  String authFailed(String error) {
    return 'Kirib boʻlmadi: $error';
  }

  @override
  String get ownerTerms => 'Roʻyxatdan oʻtsangiz, biznes maʼlumotlaringiz Koreya Milliy soliq xizmatida tekshirilishiga rozi boʻlasiz.';

  @override
  String get ownerHomeTitle => 'Tadbirkor';

  @override
  String get howItWorks => 'Joyni qoʻshing (bepul) → biznes guvohnomasi avtomatik tekshiriladi → tasdiqlangach, xaritada «Honbap sertifikatlangan» joy sifatida koʻrinadi.';

  @override
  String get myStores => 'Mening joylarim';

  @override
  String get noStores => 'Hali qoʻshilgan joy yoʻq. Biznes guvohnomasi suratini yuklasangiz, bir necha daqiqada xaritaga chiqadi.';

  @override
  String get registerStore => 'Joy qoʻshish';

  @override
  String get free => 'Bepul';

  @override
  String get sponsorBuy => 'Homiylik joylashuvini sotib olish';

  @override
  String sponsoredUntil(String date) {
    return 'Homiylik $date gacha';
  }

  @override
  String get notSponsored => 'Homiylik yoʻq';

  @override
  String get registrationsHeader => 'Roʻyxatga olish soʻrovlari';

  @override
  String get ordersHeader => 'Toʻlovlar';

  @override
  String get orderPaid => 'Toʻlangan';

  @override
  String get orderPending => 'Toʻlanmagan';

  @override
  String get orderFailed => 'Muvaffaqiyatsiz';

  @override
  String get deleteAccount => 'Hisobni oʻchirish';

  @override
  String get deleteAccountBody => 'Email, parol, ism, telefon raqami, roʻyxatga olish soʻrovlari (biznes guvohnomasi va menyu suratlari bilan) hamda reklama soʻrovlari darhol oʻchiriladi va qaytarib boʻlmaydi. Tasdiqlanib xaritaga chiqqan joylar qoladi, lekin bu hisob bilan bogʻliqligi uziladi. Toʻlov tarixi qonunda belgilangan muddat davomida saqlanadi.';

  @override
  String get deleteAccountDone => 'Hisob oʻchirildi.';

  @override
  String get deleteAccountFailed => 'Oʻchirib boʻlmadi. Birozdan soʻng qayta urinib koʻring.';

  @override
  String get privacyPolicy => 'Maxfiylik siyosati';

  @override
  String get termsOfUse => 'Foydalanish shartlari';

  @override
  String get support => 'Yordam';

  @override
  String get signOut => 'Chiqish';

  @override
  String get adInquiry => 'Kupon va Instagram reklamasi boʻyicha maslahat';

  @override
  String loggedInAs(String email) {
    return '$email sifatida kirilgan';
  }

  @override
  String get payTitle => 'Homiylik joylashuvi';

  @override
  String get chooseStore => 'Qaysi joy?';

  @override
  String get chooseProduct => 'Mahsulot';

  @override
  String get duration => 'Muddat';

  @override
  String monthsN(int n) {
    return '$n oy';
  }

  @override
  String perMonth(String price) {
    return 'Oyiga $price';
  }

  @override
  String total(String amount) {
    return 'Jami $amount';
  }

  @override
  String get payNow => 'Toʻlash';

  @override
  String get payOpening => 'Toʻlov sahifasi brauzerda ochildi. Toʻlovni tugatgach, shu yerga qayting.';

  @override
  String get payWaiting => 'Toʻlov tekshirilmoqda…';

  @override
  String get payDone => 'Toʻlov tugadi. Homiylik joylashuvi boshlandi.';

  @override
  String payFailed(String reason) {
    return 'Toʻlov amalga oshmadi: $reason';
  }

  @override
  String get payNeedStore => 'Avval joyni qoʻshib, tasdiqdan oʻtkazish kerak.';

  @override
  String get payTestNote => 'Hozir sinov toʻlovi rejimi (haqiqiy pul yechilmaydi).';

  @override
  String get priceOnRequest => 'Kelishilgan holda';

  @override
  String get sponsorExplain => 'Homiylikdagi joylar qidiruv va «Siz uchun» tavsiyalarida birinchi chiqadi va doim «Homiylik» deb belgilanadi. Mehmonlar baholari reytingi bilan aralashtirilmaydi.';

  @override
  String get searchHint => 'Joy, taom, hudud yoki bekat nomi';

  @override
  String get placesHeader => 'Hududlar';

  @override
  String get storesHeader => 'Joylar';

  @override
  String get noStoresYet => 'Shartlarga mos joy hali yoʻq';

  @override
  String searchNothing(String q) {
    return '«$q» boʻyicha natija yoʻq';
  }

  @override
  String get filterHonbap => 'Yolgʻiz taom';

  @override
  String get filterHonsul => 'Yolgʻiz ichimlik';

  @override
  String get reset => 'Tozalash';

  @override
  String get registerMyStore => 'Joyimni qoʻshish';

  @override
  String get sponsored => 'Homiylik';

  @override
  String get visitedBefore => 'Borganman';

  @override
  String menuMatch(String menu) {
    return 'Menyu: $menu';
  }

  @override
  String get mapNeedsKey => 'Naver xaritasi Client ID qoʻshilsa, xarita shu yerda koʻrinadi.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Yolgʻiz mehmonga vaʼda';

  @override
  String get soloMenu => 'Bir kishilik menyu';

  @override
  String get approx => 'taxm. ';

  @override
  String get estimateNote => '«taxm.» belgili narxlar joy tasdiqlamagan taxminiy qiymatlar. Haqiqiy narx farq qilishi mumkin.';

  @override
  String get ourRatings => 'Mehmonlarimiz baholari';

  @override
  String get naverReviews => 'Naver sharhlari';

  @override
  String get directions => 'Yoʻnalish';

  @override
  String get didYouVisit => 'Borib keldingizmi?';

  @override
  String get myRating => 'Mening bahom (bosib oʻzgartiring)';

  @override
  String get markVisited => 'Borgan joy deb belgilash';

  @override
  String get markedVisited => 'Borgan joy deb belgilangan (bosib oʻchiring)';

  @override
  String get visitedSaved => 'Borgan joy sifatida saqlandi';

  @override
  String get visitedRemoved => 'Yozuv oʻchirildi';

  @override
  String get reportButton => 'Yolgʻiz borib boʻlmaydi yoki joy yopilgan';

  @override
  String get reportWhat => 'Nima muammo boʻldi?';

  @override
  String reportDone(String reason, int n) {
    return 'Xabar qabul qilindi ($reason, jami $n ta). Tekshirib, yangilaymiz.';
  }

  @override
  String get preCertCandidate => 'Hali sertifikatlanmagan. «Yolgʻiz taom/ichimlik» deb qidirilgani uchun nomzod sifatida koʻrsatildi. Notoʻgʻri boʻlsa, pastda xabar bering.';

  @override
  String get preCertFranchise => 'Hali sertifikatlanmagan, lekin bu yerda yolgʻiz mehmonlar koʻp boʻladi.';

  @override
  String get seat => 'Joy';

  @override
  String get seatPromise => 'Istalgan joyga oʻtirish mumkin';

  @override
  String get meal => 'Taom';

  @override
  String get mealPromise => 'Bir porsiya ham toʻliq tortiladi';

  @override
  String get sameForSolo => 'Bir kishilik buyurtma ham xuddi shunday';

  @override
  String get service => 'Xizmat';

  @override
  String get servicePromise => 'Noqulay vaziyatga solinmaydi';

  @override
  String get headsUp => 'Eslatma: {note}';

  @override
  String get noRatingsYet => 'Hali baho yoʻq';

  @override
  String ratingLine(String avg, int n) {
    return '$avg ball · $n ta baho';
  }

  @override
  String howWasIt(String name) {
    return '$name qanday boʻldi?';
  }

  @override
  String get tapOnce => 'Bir marta bosing. Birinchi baho uchun 100p.';

  @override
  String get later => 'Keyinroq';

  @override
  String get recTitle => 'Bugun qayerda yolgʻiz ovqatlanasiz?';

  @override
  String get recSub => '3 km ichida odatdagi narx oraligʻingiz, masofa, baholar va borgan joylaringiz hisobga olindi.';

  @override
  String get surpriseButton => 'Nima yeyishni bilmayman';

  @override
  String get byScore => 'Ball boʻyicha';

  @override
  String get all => 'Hammasi';

  @override
  String recError(String error) {
    return 'Tavsiyalarni yuklab boʻlmadi: $error';
  }

  @override
  String get recEmpty => 'Yaqin atrofda hali qoʻshilgan joy yoʻq';

  @override
  String get profileTitle => 'Sizga oʻxshash odamlar borgan joylarni koʻrish (ixtiyoriy)';

  @override
  String get similarTooltip => 'Menga oʻxshash odamlar tavsiyasi';

  @override
  String soloMenuPrice(String price) {
    return 'bir kishilik menyu taxm. $price';
  }

  @override
  String get myTitle => 'Yolgʻiz taom kundaligim';

  @override
  String get points => 'Ballar';

  @override
  String get ratings => 'Baholar';

  @override
  String get visits => 'Borilgan';

  @override
  String get badge => 'Nishon';

  @override
  String get notYet => 'hali yoʻq';

  @override
  String get pointsNote => 'Har bir joyga birinchi baho uchun 100p, 5 · 20 · 50 ta bahoda nishon va bonus.';

  @override
  String get favorites => 'Doimiy joylarim (👍 va yuqori)';

  @override
  String get favoritesEmpty => 'Hali yoʻq. Borgan joyingizga 👍 qoʻysangiz, shu yerda yigʻiladi.';

  @override
  String get notAgain => 'Boshqa bormayman';

  @override
  String get visitsHeader => 'Borilgan joylar (GPS orqali avtomatik)';

  @override
  String get visitsNote => 'Ilova ochiq paytda eng yaqin joy yoziladi. Notoʻgʻri boʻlsa, ✕ bilan oʻchiring — yozuv serverdan ham oʻchadi.';

  @override
  String get auto => 'avto';

  @override
  String get manual => 'qoʻlda';

  @override
  String get areYouOwner => 'Siz joy egasimisiz?';

  @override
  String get ownerArea => 'Tadbirkor sahifasi';

  @override
  String get adRequest => 'Reklama soʻrash';

  @override
  String get registerTitle => 'Joyimni qoʻshish';

  @override
  String get myRegistrations => 'Soʻrovlarim';

  @override
  String get promise3 => 'Yolgʻiz mehmonga 3 ta vaʼda';

  @override
  String get promise3Body => '① Yolgʻiz mehmon istalgan joyda xush kelibsiz ② Bir porsiya ham toʻliq (farqlar oldindan aytiladi) ③ Noqulay vaziyatga solmaslik';

  @override
  String get storeName => 'Joy nomi';

  @override
  String get phoneOptional => 'Telefon (ixtiyoriy)';

  @override
  String get kind => 'Turi';

  @override
  String get cuisinesMulti => 'Oshxona (bir nechta tanlash mumkin)';

  @override
  String get drinksMulti => 'Ichimliklar (bir nechta tanlash mumkin)';

  @override
  String get seatQuestion => 'Joy — gavjum paytda yolgʻiz mehmondan stolni boʻlishishni soʻrashingiz mumkinmi?';

  @override
  String get shareNoteHint => 'Qachon va qaysi stollar (masalan, ish kunlari tushlikda 4 kishilik stollar)';

  @override
  String get soloNoteHint => 'Bir kishilik buyurtmada nima oʻzgaradi (masalan, 4 xil gazak → 3 xil). Boʻlmasa, boʻsh qoldiring';

  @override
  String get bizDocRequired => 'Biznes guvohnomasi surati (majburiy)';

  @override
  String get bizDocNote => 'Surat serverga yuklanadi, server roʻyxat raqami, nom va rahbarni avtomatik oʻqib, Koreya Milliy soliq xizmati maʼlumotlari bilan solishtirgach tasdiqlaydi. Surat maxfiy saqlanadi, faqat tekshiruv uchun ishlatiladi va hisobni oʻchirsangiz, birga oʻchiriladi.';

  @override
  String get bizDocUpload => 'Biznes guvohnomasini yuklash';

  @override
  String get menuPhotosOptional => 'Menyu suratlari (ixtiyoriy, bir nechta)';

  @override
  String get menuPhotosNote => 'Taom nomlari va narxlarini oʻqib, «bir kishilik menyu» va tavsiyalarda ishlatamiz.';

  @override
  String get submitRegister => 'Soʻrov yuborish';

  @override
  String get registering => 'Yuklanmoqda…';

  @override
  String get registerFree => 'Roʻyxatdan oʻtish bepul. Mehmon baholari maʼlum miqdorga yetgach, aʼzolik toʻlovi joriy qilinishi mumkin — bu haqda oldindan xabar beramiz.';

  @override
  String get needNameAndDoc => 'Joy nomi va biznes guvohnomasi surati albatta kerak';

  @override
  String get accepted => 'Qabul qilindi';

  @override
  String get acceptedBody => 'Biznes guvohnomasi tekshiriladi va odatda bir necha daqiqada joy xaritaga chiqadi. Natijani pastdagi «Soʻrovlarim» boʻlimida koʻring.';

  @override
  String registerFailed(String error) {
    return 'Yuborib boʻlmadi: $error';
  }

  @override
  String get takePhoto => 'Suratga olish';

  @override
  String get fromGallery => 'Galereyadan tanlash';

  @override
  String get regApproved => 'Tasdiqlandi · xaritada';

  @override
  String regRejected(String reason) {
    return 'Rad etildi · $reason';
  }

  @override
  String get regError => 'Tekshirilmoqda (xatodan soʻng qayta urinish)';

  @override
  String get regPending => 'Tekshirilmoqda · odatda bir necha daqiqa';

  @override
  String get adTitle => 'Reklama soʻrash';

  @override
  String get adWhich => 'Qanday reklama kerak?';

  @override
  String get adPlanTopLocal => 'Mahalla homiylik joylashuvi';

  @override
  String get adPlanTopLocalDesc => 'Bir mahalladagi 5–10 ta joy «Nima yeyman?» va qidiruv natijalari tepasida navbatma-navbat chiqadi. Eng arzoni.';

  @override
  String get adPlanTopSolo => 'Yakka homiylik joylashuvi';

  @override
  String get adPlanTopSoloDesc => 'Faqat sizning joyingiz qidiruv va «Siz uchun» tavsiyalari tepasida «Homiylik» belgisi bilan.';

  @override
  String get adPlanCoupon => 'Chegirma kuponi';

  @override
  String get adPlanCouponDesc => 'Joy sahifasiga kupon qoʻyiladi, mehmonlar uni sharh ballari evaziga oladi.';

  @override
  String get adPlanInsta => 'Instagram hududiy reklamasi';

  @override
  String get adPlanInstaDesc => '«○○ mahallasidagi yolgʻiz taom joylari» kabi hududga yoʻnaltirilgan reklamani siz uchun tayyorlab, yuritamiz.';

  @override
  String get period => 'Muddat';

  @override
  String get contact => 'Aloqa (telefon yoki email)';

  @override
  String get noteOptional => 'Izoh (ixtiyoriy)';

  @override
  String get submit => 'Yuborish';

  @override
  String get sending => 'Yuborilmoqda…';

  @override
  String get adNote => 'Homiylikdagi joylar «Homiylik» deb belgilanadi va mehmon baholari yoki sertifikat reytingi bilan aralashtirilmaydi. Narxni bogʻlanganda aytamiz.';

  @override
  String get adAccepted => 'Soʻrov yuborildi';

  @override
  String get adAcceptedBody => 'Bir kun ichida bogʻlanib, narx va boshlanish sanasini kelishamiz, toʻlov haqida ham oʻshanda aytamiz.';

  @override
  String get adNeedNameContact => 'Joy nomi va aloqa maʼlumotini kiriting';

  @override
  String adFailed(String error) {
    return 'Yuborib boʻlmadi: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind sertifikatlangan';
  }

  @override
  String badgePartner(String kind) {
    return 'Hamkor brend · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind nomzodi';
  }

  @override
  String get myLocation => 'Joylashuvim';

  @override
  String get locationDenied => 'Joylashuv ruxsati oʻchiq, shuning uchun joriy joyingizni aniqlab boʻlmaydi. Sozlamalarda ruxsat bering.';

  @override
  String get locationOff => 'Joylashuv xizmati oʻchiq. Sozlamalarda yoqing.';

  @override
  String get locationFailed => 'Joylashuvni aniqlab boʻlmadi. Birozdan soʻng yana bosing.';

  @override
  String get openSettings => 'Sozlamalarni ochish';

  @override
  String get findNearby => 'Yaqin joylarni topish';

  @override
  String get noStoresHint => 'Xaritani suring yoki filtrlarni kamaytiring.';

  @override
  String get deleteMyData => 'Barcha yozuvlarimni oʻchirish';

  @override
  String get deleteMyDataBody => 'Baholaringiz, tashriflaringiz, ballaringiz, jinsingiz va yosh guruhingiz serverdan butunlay oʻchiriladi va qaytarib boʻlmaydi.';

  @override
  String get deleteMyDataDone => 'Barcha yozuvlar oʻchirildi.';

  @override
  String get loadFailed => 'Yuklab boʻlmadi. Internetni tekshiring.';

  @override
  String get ownerSignIn => 'Tadbirkor: kirish yoki roʻyxatdan oʻtish';

  @override
  String get ownerGate => 'Joyingizni qoʻshish va boshqarish uchun kiring. Roʻyxatdan oʻtish bepul.';

  @override
  String get agreeTerms => 'Foydalanish shartlari va Maxfiylik siyosatiga roziman';

  @override
  String get needAgree => 'Shartlar va Maxfiylik siyosatiga rozilik bering.';

  @override
  String get soloMainLegend => '👍 = yolgʻiz yeyishga mos asosiy taom';

  @override
  String get noRatingsHint => 'Hali baho yoʻq. Borgan boʻlsangiz, birinchi bahoni qoldiring.';

  @override
  String get navDefault => 'Xaritalar';

  @override
  String get tooMany => 'Soʻrovlar juda koʻp. Birozdan soʻng qayta urinib koʻring.';

  @override
  String get tierCertified => 'Sertifikatlangan';

  @override
  String get tierPartner => 'Hamkor brend';

  @override
  String get tierFranchise => 'Yolgʻizga OK';

  @override
  String get tierCandidate => 'Nomzod';

  @override
  String get kindHonbap => 'Yolgʻiz taom';

  @override
  String get kindHonsul => 'Yolgʻiz ichimlik';

  @override
  String get kindBoth => 'Taom va ichimlik';

  @override
  String get cuisineKorean => 'Koreys';

  @override
  String get cuisineChinese => 'Xitoy';

  @override
  String get cuisineJapanese => 'Yapon';

  @override
  String get cuisineWestern => 'Gʻarb';

  @override
  String get cuisineSnack => 'Koʻcha taomlari';

  @override
  String get cuisineMeat => 'Barbekyu va gril';

  @override
  String get cuisineChicken => 'Tovuq';

  @override
  String get cuisineBurgerPizza => 'Burger va pitsa';

  @override
  String get cuisineAsian => 'Osiyo';

  @override
  String get cuisineCafe => 'Kafe va desert';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Pivo';

  @override
  String get drinkMakgeolli => 'Makgolli';

  @override
  String get drinkWine => 'Vino';

  @override
  String get drinkWhisky => 'Viski';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Kokteyl';

  @override
  String get reportNoSolo => 'Yolgʻizga mos emas';

  @override
  String get reportClosed => 'Yopilgan';

  @override
  String get reportMoved => 'Koʻchgan';

  @override
  String get reportOther => 'Boshqa';

  @override
  String get shareNever => 'Stol boʻlishish soʻralmaydi';

  @override
  String get shareBusyHours => 'Gavjum paytda stol boʻlishish soʻralishi mumkin';

  @override
  String get shareSometimes => 'Stol boʻlishish soʻralishi mumkin';

  @override
  String get rateTwoDown => 'Boshqa bormayman';

  @override
  String get rateOneDown => 'Och qolsam va boshqa iloj boʻlmasa';

  @override
  String get rateOneUp => 'Doimiy mijoz boʻlaman';

  @override
  String get rateTwoUp => 'Doʻstimni olib kelaman. Bunday joylar yashashi kerak';

  @override
  String get rateTwoDownShort => 'Bormayman';

  @override
  String get rateOneDownShort => 'Iloj boʻlmasa';

  @override
  String get rateOneUpShort => 'Doimiy joy';

  @override
  String get rateTwoUpShort => 'Doʻst bilan';

  @override
  String get genderF => 'Ayol';

  @override
  String get genderM => 'Erkak';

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
