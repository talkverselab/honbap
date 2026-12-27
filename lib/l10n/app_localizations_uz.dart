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
  String get tabMy => 'Daftarim';

  @override
  String get tabOwner => 'Egasi';

  @override
  String get language => 'Til';

  @override
  String get langSystem => 'Qurilma tili';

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
  String get onboardTitle => 'Yolg\'iz kelganlarni xush ko\'radigan joylar';

  @override
  String get onboardSub =>
      'Tasdiqlangan muassasalar shu uch narsani va\'da qilgan. Qolganlari yolg\'iz ovqatlanishga qulay ko\'ringan nomzodlar.';

  @override
  String get principleSeatTitle => 'Istalgan joy';

  @override
  String get principleSeatBody =>
      'Yolg\'iz mehmon bo\'sh bo\'lsa 2 yoki 4 kishilik stolga o\'tira oladi. Stolni boshqalar bilan bo\'lishishni so\'rashi mumkin bo\'lgan joylar buni oldindan aytadi.';

  @override
  String get principleMealTitle => 'To\'liq bir kishilik porsiya';

  @override
  String get principleMealBody =>
      'Bir kishilik buyurtma qabul qilinadi. Garnir va yeguliklar kamroq beriladigan joylar buni oldindan aytadi.';

  @override
  String get principleRespectTitle => 'Bosimsiz';

  @override
  String get principleRespectBody =>
      'Hech kim shoshiltirmaydi va joyingizni almashtirishni so\'ramaydi.';

  @override
  String get onboardLocation =>
      'Yaqin atrofdagi tavsiyalar uchun joylashuvga ruxsat bering. Ilova ochiq paytda muassasa yonida 10 daqiqadan ko\'p tursangiz, u \"borilgan\" deb yoziladi — istalgan yozuvni Daftarimda o\'chirishingiz mumkin.';

  @override
  String get start => 'Boshlash';

  @override
  String get roleTitle => 'Ilovadan qanday foydalanasiz?';

  @override
  String get roleCustomer => 'Men mehmonman';

  @override
  String get roleCustomerBody =>
      'Ro\'yxatdan o\'tish shart emas. Baholar va tashriflar serverimizda anonim qurilma ID bilan saqlanadi, ularni Daftarimda butunlay o\'chirishingiz mumkin.';

  @override
  String get roleOwner => 'Muassasa egasi sifatida kirish';

  @override
  String get roleOwnerBody =>
      'Muassasangizni biznes guvohnomasi bilan ro\'yxatdan o\'tkazing va menyu hamda QR kodlarni boshqaring.';

  @override
  String get ownerLoginTitle => 'Egasi sifatida kirish';

  @override
  String get ownerSignupTitle => 'Egasi sifatida ro\'yxatdan o\'tish';

  @override
  String get email => 'Email';

  @override
  String get password => 'Parol';

  @override
  String get passwordHint => 'Kamida 8 belgi';

  @override
  String get ownerName => 'Ism yoki muassasa nomi';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Kirish';

  @override
  String get signUp => 'Ro\'yxatdan o\'tish';

  @override
  String get switchToSignup => 'Hisobim yo\'q · Ro\'yxatdan o\'tish';

  @override
  String get switchToLogin => 'Hisobim bor · Kirish';

  @override
  String get loginFailed => 'Email yoki parol noto\'g\'ri';

  @override
  String get emailExists => 'Bu email allaqachon ro\'yxatdan o\'tgan';

  @override
  String authFailed(String error) {
    return 'Kirib bo\'lmadi: $error';
  }

  @override
  String get ownerTerms =>
      'Ro\'yxatdan o\'tish orqali biznes ma\'lumotlaringiz Koreya Milliy soliq xizmatida tekshirilishiga rozilik bildirasiz.';

  @override
  String get ownerHomeTitle => 'Egasi';

  @override
  String get howItWorks =>
      'Muassasani ro\'yxatdan o\'tkazing (bepul) → biznes guvohnomasi avtomatik tekshiriladi → tasdiqlangach, xaritada yolg\'iz mehmonga qulay deb tasdiqlangan muassasa sifatida chiqadi.';

  @override
  String get myStores => 'Muassasalarim';

  @override
  String get noStores =>
      'Hali muassasa yo\'q. Biznes guvohnomasi rasmini yuklang — bir necha daqiqada xaritaga chiqasiz.';

  @override
  String get registerStore => 'Muassasani ro\'yxatdan o\'tkazish';

  @override
  String get free => 'Bepul';

  @override
  String get sponsorBuy => 'Homiylik o\'rnini sotib olish';

  @override
  String sponsoredUntil(String date) {
    return 'Homiylik $date gacha';
  }

  @override
  String get notSponsored => 'Homiylik yo\'q';

  @override
  String get registrationsHeader => 'Ro\'yxatga olish so\'rovlari';

  @override
  String get ordersHeader => 'To\'lovlar';

  @override
  String get orderPaid => 'To\'langan';

  @override
  String get orderPending => 'Kutilmoqda';

  @override
  String get orderFailed => 'Muvaffaqiyatsiz';

  @override
  String get deleteAccount => 'Hisobni o\'chirish';

  @override
  String get deleteAccountBody =>
      'Email, parol, ism, telefon raqami, ro\'yxatga olish so\'rovlari (biznes guvohnomasi va menyu rasmlari bilan) va reklama so\'rovlari darhol o\'chiriladi va tiklab bo\'lmaydi. Tasdiqlangan muassasalar xaritada qoladi, lekin bu hisob bilan bog\'liq bo\'lmaydi. To\'lov yozuvlari qonunda belgilangan muddat davomida saqlanadi.';

  @override
  String get deleteAccountDone => 'Hisobingiz o\'chirildi.';

  @override
  String get deleteAccountFailed =>
      'Hisobni o\'chirib bo\'lmadi. Birozdan so\'ng qayta urinib ko\'ring.';

  @override
  String get privacyPolicy => 'Maxfiylik';

  @override
  String get termsOfUse => 'Shartlar';

  @override
  String get support => 'Yordam';

  @override
  String get signOut => 'Chiqish';

  @override
  String get adInquiry => 'Kupon va Instagram reklamasi bo\'yicha murojaat';

  @override
  String loggedInAs(String email) {
    return '$email sifatida kirdingiz';
  }

  @override
  String get payTitle => 'Homiylik o\'rni';

  @override
  String get chooseStore => 'Qaysi muassasa?';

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
    return '$price/oy';
  }

  @override
  String total(String amount) {
    return 'Jami $amount';
  }

  @override
  String get payNow => 'To\'lash';

  @override
  String get payOpening =>
      'To\'lov sahifasi brauzerda ochildi. Tugatgach, shu yerga qayting.';

  @override
  String get payWaiting => 'To\'lov kutilmoqda…';

  @override
  String get payDone => 'To\'landi. Homiylik o\'rningiz faol.';

  @override
  String payFailed(String reason) {
    return 'To\'lov amalga oshmadi: $reason';
  }

  @override
  String get payNeedStore =>
      'Avval muassasani ro\'yxatdan o\'tkazib, tasdiqlatib oling.';

  @override
  String get payTestNote => 'Sinov to\'lovi rejimi — haqiqiy pul yechilmaydi.';

  @override
  String get priceOnRequest => 'Kelishiladi';

  @override
  String get sponsorExplain =>
      'Homiy muassasalar qidiruv va \"Siz uchun\" tavsiyalarida birinchi chiqadi va doim \"Homiy\" belgisi bilan ko\'rsatiladi. Mehmonlar baholari bilan aralashtirilmaydi.';

  @override
  String get searchHint => 'Muassasa, taom, hudud yoki bekat';

  @override
  String get placesHeader => 'Joylar';

  @override
  String get storesHeader => 'Muassasalar';

  @override
  String get noStoresYet => 'Hozircha mos muassasa yo\'q';

  @override
  String searchNothing(String q) {
    return '\"$q\" bo\'yicha hech narsa topilmadi';
  }

  @override
  String get filterHonbap => 'Yolg\'iz ovqat';

  @override
  String get filterHonsul => 'Yolg\'iz ichimlik';

  @override
  String get reset => 'Tozalash';

  @override
  String get registerMyStore => 'Muassasamni qo\'shish';

  @override
  String get sponsored => 'Homiy';

  @override
  String get visitedBefore => 'Borganman';

  @override
  String menuMatch(String menu) {
    return 'Menyu: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Xaritani shu yerda ko\'rish uchun Naver Map Client ID ni qo\'shing.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Yolg\'iz mehmonga va\'da';

  @override
  String get soloMenu => 'Bir kishilik menyu';

  @override
  String get approx => 'taxm. ';

  @override
  String get estimateNote =>
      '\"taxm.\" belgisi bor narxlar muassasa hali tasdiqlamagan taxminiy narxlar. Haqiqiy narx farq qilishi mumkin.';

  @override
  String get ourRatings => 'Mehmonlar baholari';

  @override
  String get naverReviews => 'Naver sharhlari';

  @override
  String get directions => 'Yo\'nalish';

  @override
  String get didYouVisit => 'Bu yerda bo\'ldingizmi?';

  @override
  String get myRating => 'Mening bahom (o\'zgartirish uchun bosing)';

  @override
  String get markVisited => 'Borilgan deb belgilash';

  @override
  String get markedVisited =>
      'Borilgan deb belgilandi (olib tashlash uchun bosing)';

  @override
  String get visitedSaved => 'Borilgan deb saqlandi';

  @override
  String get visitedRemoved => 'Tashrif o\'chirildi';

  @override
  String get reportButton => 'Yolg\'iz kelishga noqulay yoki yopilgan';

  @override
  String get reportWhat => 'Nima noto\'g\'ri edi?';

  @override
  String reportDone(String reason, int n) {
    return 'Xabar yuborildi ($reason, hozircha $n ta). Tekshirib, yangilaymiz.';
  }

  @override
  String get preCertCandidate =>
      'Hali tasdiqlanmagan. Odamlar uni \"yolg\'iz ovqatlanish\" bilan qidirgani uchun nomzod sifatida ko\'rsatilmoqda. Noto\'g\'ri bo\'lsa, quyida xabar bering.';

  @override
  String get preCertFranchise =>
      'Hali tasdiqlanmagan, lekin bu yerda yolg\'iz ovqatlanish odatiy hol.';

  @override
  String get seat => 'Joy';

  @override
  String get seatPromise => 'Istalgan joyga o\'tiring';

  @override
  String get meal => 'Taom';

  @override
  String get mealPromise => 'To\'liq bir kishilik porsiya';

  @override
  String get sameForSolo => 'Bir kishilik buyurtma ham xuddi shunday beriladi';

  @override
  String get service => 'Xizmat';

  @override
  String get servicePromise => 'Bosimsiz';

  @override
  String headsUp(Object note) {
    return 'Oldindan ogohlantirish: $note';
  }

  @override
  String get noRatingsYet => 'Hali baho yo\'q';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n ta baho';
  }

  @override
  String howWasIt(String name) {
    return '$name qanday bo\'ldi?';
  }

  @override
  String get tapOnce => 'Faqat bir marta bosing. Birinchi baho uchun 100p.';

  @override
  String get later => 'Keyinroq';

  @override
  String get recTitle => 'Bugun yolg\'iz qayerda ovqatlanasiz?';

  @override
  String get recSub =>
      '3 km ichida odatdagi narx oralig\'ingiz, masofa, baholar va borgan joylaringizni hisobga olamiz.';

  @override
  String get surpriseButton => 'Hayron qoldiring';

  @override
  String get byScore => 'Ball bo\'yicha';

  @override
  String get all => 'Hammasi';

  @override
  String recError(String error) {
    return 'Tavsiyalarni yuklab bo\'lmadi: $error';
  }

  @override
  String get recEmpty =>
      'Yaqin atrofda hali ro\'yxatdan o\'tgan muassasa yo\'q';

  @override
  String get profileTitle =>
      'Sizga o\'xshash odamlar boradigan joylarni ko\'rish (ixtiyoriy)';

  @override
  String get similarTooltip => 'Menga o\'xshash odamlarning tavsiyalari';

  @override
  String soloMenuPrice(String price) {
    return 'bir kishilik menyu taxm. $price';
  }

  @override
  String get myTitle => 'Yolg\'iz ovqatlanish daftarim';

  @override
  String get points => 'Ballar';

  @override
  String get ratings => 'Baholar';

  @override
  String get visits => 'Borilgan';

  @override
  String get badge => 'Nishon';

  @override
  String get notYet => 'yo\'q';

  @override
  String get pointsNote =>
      'Har bir muassasaga birinchi baho uchun 100p, 5 · 20 · 50 ta bahoda nishon va bonuslar.';

  @override
  String get favorites => 'Doimiy joylarim (👍 va undan yuqori)';

  @override
  String get favoritesEmpty =>
      'Hozircha bo\'sh. Borgan muassasangizga 👍 bering — u shu yerda paydo bo\'ladi.';

  @override
  String get notAgain => 'Boshqa bormayman';

  @override
  String get visitsHeader => 'Borilgan (GPS orqali avtomatik)';

  @override
  String get visitsNote =>
      'Ilova ochiq paytda eng yaqin muassasa bo\'yicha yoziladi. Joy noto\'g\'rimi? ✕ ni bosing — serverdan ham o\'chiriladi.';

  @override
  String get auto => 'avto';

  @override
  String get manual => 'qo\'lda';

  @override
  String get areYouOwner => 'Muassasa egasimisiz?';

  @override
  String get ownerArea => 'Egasi sahifasi';

  @override
  String get adRequest => 'Reklama so\'rash';

  @override
  String get registerTitle => 'Muassasamni qo\'shish';

  @override
  String get myRegistrations => 'So\'rovlarim';

  @override
  String get promise3 => 'Yolg\'iz mehmonga uch va\'da';

  @override
  String get promise3Body =>
      '① Yolg\'iz mehmon istalgan joyda xush kelibsiz ② To\'liq bir kishilik porsiya (farqlar oldindan aytiladi) ③ Bosimsiz';

  @override
  String get storeName => 'Muassasa nomi';

  @override
  String get phoneOptional => 'Telefon (ixtiyoriy)';

  @override
  String get kind => 'Turi';

  @override
  String get cuisinesMulti => 'Oshxona (bir nechtasini tanlang)';

  @override
  String get drinksMulti => 'Ichimliklar (bir nechtasini tanlang)';

  @override
  String get seatQuestion =>
      'Joylar — gavjum paytda yolg\'iz mehmondan stolni bo\'lishishni so\'rashingiz mumkinmi?';

  @override
  String get shareNoteHint =>
      'Qachon va qaysi stollar (masalan, ish kunlari tushlikda, 4 kishilik stollar)';

  @override
  String get soloNoteHint =>
      'Bir kishilik buyurtmada nima o\'zgaradi (masalan, 4 xil gazak → 3). Hech narsa bo\'lmasa, bo\'sh qoldiring';

  @override
  String get bizDocRequired => 'Biznes guvohnomasi rasmi (majburiy)';

  @override
  String get bizDocNote =>
      'Rasm serverimizga yuklanadi va avtomatik o\'qiladi (ro\'yxat raqami, nomi, egasi), so\'ng Milliy soliq xizmati ma\'lumotlari bilan solishtiriladi. U maxfiy saqlanadi, faqat shu tekshiruv uchun ishlatiladi va hisobingizni o\'chirganingizda o\'chiriladi.';

  @override
  String get bizDocUpload => 'Biznes guvohnomasini yuklash';

  @override
  String get menuPhotosOptional => 'Menyu rasmlari (ixtiyoriy, bir nechta)';

  @override
  String get menuPhotosNote =>
      '\"Bir kishilik menyu\" va tavsiyalar uchun taom nomlari va narxlarini o\'qiymiz.';

  @override
  String get submitRegister => 'Yuborish';

  @override
  String get registering => 'Yuklanmoqda…';

  @override
  String get registerFree =>
      'Ro\'yxatdan o\'tish bepul. Muassasa ma\'lum miqdorda baho to\'plagach, to\'lov joriy qilishimiz mumkin — bu haqda oldindan xabar beramiz.';

  @override
  String get needNameAndDoc =>
      'Muassasa nomi va biznes guvohnomasi rasmi majburiy';

  @override
  String get accepted => 'Qabul qilindi';

  @override
  String get acceptedBody =>
      'Biznes guvohnomasini tekshiramiz, odatda muassasa bir necha daqiqada xaritaga chiqadi. Natijani quyidagi \"So\'rovlarim\" bo\'limida ko\'ring.';

  @override
  String registerFailed(String error) {
    return 'Yuborib bo\'lmadi: $error';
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
  String get regError => 'Tekshirilmoqda (xatodan keyin qayta urinilmoqda)';

  @override
  String get regPending => 'Tekshirilmoqda · odatda bir necha daqiqa';

  @override
  String get adTitle => 'Reklama so\'rash';

  @override
  String get adWhich => 'Qanday reklama kerak?';

  @override
  String get adPlanTopLocal => 'Mahalla homiylik o\'rni';

  @override
  String get adPlanTopLocalDesc =>
      'Yaqindagi 5–10 muassasa \"Nima yesam?\" va qidiruv natijalari tepasida navbatma-navbat chiqadi. Eng arzoni.';

  @override
  String get adPlanTopSolo => 'Yakka homiylik o\'rni';

  @override
  String get adPlanTopSoloDesc =>
      'Qidiruv va \"Siz uchun\" tavsiyalari tepasida faqat sizning muassasangiz, \"Homiy\" belgisi bilan.';

  @override
  String get adPlanCoupon => 'Chegirma kuponi';

  @override
  String get adPlanCouponDesc =>
      'Muassasa sahifasida kupon; mehmonlar uni sharh ballari evaziga oladi.';

  @override
  String get adPlanInsta => 'Instagram\'da mahalliy reklama';

  @override
  String get adPlanInstaDesc =>
      'Siz uchun hududga mo\'ljallangan Instagram reklamasini tayyorlab, yuritamiz.';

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
  String get adNote =>
      'Homiy muassasalar \"Homiy\" deb belgilanadi va mehmonlar baholari yoki tasdiq reytingi bilan hech qachon aralashtirilmaydi. Narxni qo\'ng\'iroq qilganimizda aytamiz.';

  @override
  String get adAccepted => 'So\'rov yuborildi';

  @override
  String get adAcceptedBody =>
      'Bir kun ichida narx va boshlanish sanasini kelishish uchun bog\'lanamiz, to\'lovni ham o\'shanda tushuntiramiz.';

  @override
  String get adNeedNameContact =>
      'Muassasa nomi va aloqa ma\'lumotini kiriting';

  @override
  String adFailed(String error) {
    return 'Yuborib bo\'lmadi: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind tasdiqlangan';
  }

  @override
  String badgePartner(String kind) {
    return 'Hamkor brend · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Yolg\'iz kelishga qulay';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Tasdiqlanmagan';
  }

  @override
  String get myLocation => 'Joylashuvim';

  @override
  String get locationDenied =>
      'Joylashuv ruxsati o\'chiq, shuning uchun qayerdaligingizni aniqlay olmaymiz. Sozlamalarda ruxsat bering.';

  @override
  String get locationOff =>
      'Joylashuv xizmatlari o\'chiq. Sozlamalarda yoqing.';

  @override
  String get locationFailed =>
      'Joylashuvingizni aniqlab bo\'lmadi. Birozdan so\'ng qayta urinib ko\'ring.';

  @override
  String get openSettings => 'Sozlamalarni ochish';

  @override
  String get findNearby => 'Yaqin atrofdan topish';

  @override
  String get noStoresHint => 'Xaritani suring yoki filtrlarni kamaytiring.';

  @override
  String get deleteMyData => 'Barcha yozuvlarimni o\'chirish';

  @override
  String get deleteMyDataBody =>
      'Baholaringiz, tashriflaringiz, ballaringiz, jinsingiz va yosh guruhingiz serverimizdan o\'chiriladi va tiklab bo\'lmaydi.';

  @override
  String get deleteMyDataDone => 'Barcha yozuvlaringiz o\'chirildi.';

  @override
  String get loadFailed => 'Yuklab bo\'lmadi. Internet aloqasini tekshiring.';

  @override
  String get ownerSignIn => 'Egasi sifatida kirish';

  @override
  String get ownerGate =>
      'Muassasangizni ro\'yxatdan o\'tkazish va boshqarish uchun kiring. Ro\'yxatdan o\'tish bepul.';

  @override
  String get agreeTerms =>
      'Foydalanish shartlari va Maxfiylik siyosatiga roziman';

  @override
  String get needAgree => 'Shartlar va Maxfiylik siyosatiga rozilik bering.';

  @override
  String get soloMainLegend => '👍 = bir kishi uchun yaxshi asosiy taom';

  @override
  String get noRatingsHint =>
      'Hali baho yo\'q. Bu yerda bo\'lgan bo\'lsangiz, birinchi bahoni qoldiring.';

  @override
  String get navDefault => 'Xaritalar';

  @override
  String get tooMany =>
      'So\'rovlar juda ko\'p. Keyinroq qayta urinib ko\'ring.';

  @override
  String get reachWalk => 'Piyoda';

  @override
  String reachCar(int n) {
    return 'Mashinada $n daq';
  }

  @override
  String get reachCarHour => 'Mashinada 1 soat';

  @override
  String etaCar(int n) {
    return 'Mashinada ~$n daq';
  }

  @override
  String etaWalk(int n) {
    return 'Piyoda ~$n daq';
  }

  @override
  String get navTransit => 'Jamoat transporti va piyoda';

  @override
  String get navCar => 'Mashinada (navigatsiya)';

  @override
  String get partnerRequest => 'Hamkorlik so\'rash';

  @override
  String get partnerTitle => 'Hamkorlik so\'rovi';

  @override
  String get partnerIntro =>
      'Uch tamoyilga va\'da bergan muassasalar \"Yolg\'iz mehmonga qulay deb tasdiqlangan\" belgisi va eshik uchun stiker oladi. Hozircha bepul. Kerakli yagona hujjat — biznes ro\'yxatdan o\'tish guvohnomasi rasmi. Muassasa nomi va manzilini undan o\'qiymiz.';

  @override
  String get partnerP1 =>
      'Joy — yolg\'iz mehmon istalgan bo\'sh joyga o\'tira oladi. Stolni bo\'lishishni so\'rashimiz mumkin bo\'lsa, oldindan aytamiz.';

  @override
  String get partnerP2 =>
      'Porsiya — bir kishilik buyurtma qabul qilamiz. Har qanday farq menyuda va ilovada ko\'rsatiladi.';

  @override
  String get partnerP3 =>
      'Xizmat — bosimsiz, shoshiltirmasdan, hammaga bir xil munosabat.';

  @override
  String get partnerPhone => 'Telefon';

  @override
  String get partnerContact => 'Mas\'ul shaxs ismi';

  @override
  String get partnerNote => 'Izoh (ixtiyoriy)';

  @override
  String get partnerSubmit => 'So\'rov yuborish';

  @override
  String get partnerNeedAgree => 'Uchala tamoyilga ham rozilik bering.';

  @override
  String partnerDone(String no) {
    return 'So\'rov raqami $no\nJamoamiz ko\'rib chiqib, tasdiqlaydi. Biz bilan bog\'langanda shu raqamni ayting.';
  }

  @override
  String get partnersHeader => 'Hamkorlik so\'rovlari';

  @override
  String get partnerPending => 'Ko\'rib chiqilmoqda';

  @override
  String get partnerApproved => 'Tasdiqlandi';

  @override
  String partnerRejected(String reason) {
    return 'To\'xtatilgan: $reason';
  }

  @override
  String get partnerFailed =>
      'So\'rovni yuborib bo\'lmadi. Birozdan so\'ng qayta urinib ko\'ring.';

  @override
  String get partnerBizDoc => 'Biznes ro\'yxatdan o\'tish guvohnomasi';

  @override
  String get partnerBizHint =>
      'Matn aniq ko\'rinishi uchun to\'g\'ridan suratga oling.';

  @override
  String get partnerNeedDoc => 'Guvohnoma rasmi va telefon raqamini qo\'shing.';

  @override
  String get qrLink => 'QR stikerlarni ulash';

  @override
  String get qrIntro =>
      'Stikerni yopishtiring, so\'ng uni shu muassasaga ulash uchun shu yerda skanerlang. Stol stikerlari uchun avval raqamni tanlang; har skanerdan keyin u bittaga oshadi.';

  @override
  String get qrDoor => 'Eshik';

  @override
  String get qrTable => 'Stol';

  @override
  String get qrCodeHint => '6 belgili stiker kodi (kamera ishlamasa)';

  @override
  String get qrLinkManual => 'Kod orqali ulash';

  @override
  String get qrNone => 'Hali ulangan stiker yo\'q.';

  @override
  String get qrFail => 'Ulab bo\'lmadi. Stiker kodini tekshiring.';

  @override
  String qrLinked(String where, String code) {
    return 'Ulandi: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return '$n-stol';
  }

  @override
  String qrScans(String n, String m) {
    return '$n skaner · 30 kunda $m';
  }

  @override
  String get travelerMode => 'Sayohatchi rejimi';

  @override
  String get travelerHint =>
      'Avval mahalliy mashhur taomlar, so\'ng oziq-ovqat bloglarida eng ko\'p tilga olingan koreys taomlari.';

  @override
  String get googleReviews => 'Google Maps sharhlari';

  @override
  String get countryLabel => 'Qayerdansiz? (ixtiyoriy)';

  @override
  String get ratingsByCountry => 'Millat bo\'yicha baholar';

  @override
  String dishFind(String name) {
    return '$name bor joylarni topish';
  }

  @override
  String get dishKnownFor => 'Mashhur taomi';

  @override
  String get dishKoreanName => 'Koreyscha nomi';

  @override
  String get dishGuess =>
      'Muassasa nomi va turiga qarab taxmin qilingan, haqiqiy menyu farq qilishi mumkin.';

  @override
  String get partnerStoreName => 'Joy nomi';

  @override
  String get partnerBizLater =>
      'Tadbirkorlik guvohnomasini hozir yuklash shart emas. Keyinroq qo\'shishingiz mumkin.';

  @override
  String get partnerNeedName => 'Joy nomi va telefon raqamini kiriting.';

  @override
  String get partnerAddBiz => 'Tadbirkorlik guvohnomasini yuklash';

  @override
  String get partnerAddMenu => 'Menyu suratlarini yuklash';

  @override
  String get partnerAttached => 'Yuklandi.';

  @override
  String get closedNow => 'Hozir yopiq';

  @override
  String get openOnly => 'Faqat ochiq joylarni ko\'rsatish';

  @override
  String showClosed(int n) {
    return 'Yopiq $n ta joyni ham ko\'rsatish';
  }

  @override
  String continueWith(String name) {
    return '$name bilan davom etish';
  }

  @override
  String get orEmail => 'yoki e-pochta orqali';

  @override
  String get socialAgree =>
      'Davom etsangiz, Foydalanish shartlari va Maxfiylik siyosatiga rozilik bildirgan bo\'lasiz.';

  @override
  String get loginCancelled => 'Kirish bekor qilindi.';

  @override
  String get viewAsGuest => 'Mijozlar ko\'radigan ko\'rinishni ko\'rish';

  @override
  String get ownerAlsoGuest =>
      'Egasi hisobingiz mijoz hisobi sifatida ham ishlaydi — Qidiruv, Tavsiyalar va Mening daftarim bo\'limlari sizniki.';

  @override
  String get menuManage => 'Menyu va tarjima';

  @override
  String get menuIntro =>
      'Taomlar va narxlarni kiriting. Har bir nomni taomlar lug‘atidan topib, mehmonlarga 30 tilda ko‘rsatamiz.';

  @override
  String get menuAdd => 'Taom qo‘shish';

  @override
  String get menuEdit => 'Taomni tahrirlash';

  @override
  String get menuName => 'Nomi (koreys tilida)';

  @override
  String get menuPrice => 'Narxi (von)';

  @override
  String get menuEnName => 'Inglizcha nomi (ixtiyoriy)';

  @override
  String get menuEnHint => 'Tarjima noto‘g‘ri yoki yo‘q bo‘lsa, to‘ldiring.';

  @override
  String get menuSolo => '1 kishiga mumkin';

  @override
  String get menuSide => 'Garnir yoki ichimlik';

  @override
  String get menuSave => 'Saqlash va tarjima qilish';

  @override
  String get menuSaved => 'Saqlandi.';

  @override
  String get menuUnsaved => 'Hali saqlanmagan o‘zgarishlar bor.';

  @override
  String get menuEmpty => 'Hali taom yo‘q. Birinchi taomni qo‘shing.';

  @override
  String get menuPreviewLang => 'Ko‘rib chiqish tili';

  @override
  String get menuHowDict => 'Lug‘at';

  @override
  String get menuHowPart => 'Tekshiring';

  @override
  String get menuHowOwner => 'O‘zingiz yozgan';

  @override
  String get menuHowRoman => 'Faqat talaffuz';

  @override
  String get menuHowHelp =>
      '“Tekshiring” yoki “Faqat talaffuz” belgili taomlar lug‘atda aniq topilmadi. Taomni bosib, inglizcha nomini kiriting.';

  @override
  String get menuOpenGuest => 'Mehmon menyusi';

  @override
  String get menuOpenPrint => 'Menyuni chop etish (PDF)';

  @override
  String get menuNeedQr =>
      'Avval QR yarating — menyu uning havolasidan ochiladi.';

  @override
  String get menuBadInput => 'Nom va narxni kiriting.';

  @override
  String menuSaveFail(String reason) {
    return 'Saqlab bo‘lmadi. $reason';
  }

  @override
  String get menuDelete => 'O‘chirish';

  @override
  String get menuDone => 'Tayyor';

  @override
  String get qrMake => 'QR yaratish';

  @override
  String get qrMakeIntro =>
      'Eshik yoki har bir stol uchun QR yarating va o‘zingiz chop eting. Mehmonlar uni skanerlab, menyuni o‘z tilida o‘qiydi.';

  @override
  String qrMakeButton(String where) {
    return '$where uchun QR yaratish';
  }

  @override
  String get qrMadeNone => 'Hali QR yo‘q.';

  @override
  String get qrOpenImage => 'QR rasmini ochish';

  @override
  String get qrCopy => 'Havolani nusxalash';

  @override
  String get qrCopied => 'Nusxalandi.';

  @override
  String get qrMakeFail => 'QR yaratib bo‘lmadi. Qayta urinib ko‘ring.';
}
