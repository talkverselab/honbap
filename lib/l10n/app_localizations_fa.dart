// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'جستجو';

  @override
  String get tabRecommend => 'برای شما';

  @override
  String get tabMy => 'دفترچهٔ من';

  @override
  String get tabOwner => 'مالک';

  @override
  String get language => 'زبان';

  @override
  String get langSystem => 'زبان دستگاه';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'لغو';

  @override
  String get confirm => 'تأیید';

  @override
  String get close => 'بستن';

  @override
  String get retry => 'تلاش دوباره';

  @override
  String get onboardTitle => 'فقط جاهایی که از مهمان تنها استقبال می‌کنند';

  @override
  String get onboardSub =>
      'رستوران‌های تأییدشده این سه چیز را قول داده‌اند. بقیه نامزدهایی هستند که به نظر برای غذا خوردن به‌تنهایی مناسب‌اند.';

  @override
  String get principleSeatTitle => 'هر صندلی';

  @override
  String get principleSeatBody =>
      'مهمان تنها می‌تواند پشت میز ۲ یا ۴ نفره خالی بنشیند. رستوران‌هایی که ممکن است بخواهند میز را با دیگران شریک شوید، از قبل اعلام می‌کنند.';

  @override
  String get principleMealTitle => 'یک پرس کامل برای یک نفر';

  @override
  String get principleMealBody =>
      'سفارش یک‌نفره با کمال میل پذیرفته می‌شود. رستوران‌هایی که پیش‌غذای کمتری می‌دهند، از قبل اعلام می‌کنند.';

  @override
  String get principleRespectTitle => 'بدون فشار';

  @override
  String get principleRespectBody =>
      'کسی عجله‌تان نمی‌اندازد یا از شما نمی‌خواهد جایتان را عوض کنید.';

  @override
  String get onboardLocation =>
      'اجازهٔ دسترسی به مکان را بدهید تا پیشنهادهای نزدیک را ببینید. وقتی برنامه باز است، اگر بیش از ۱۰ دقیقه نزدیک یک رستوران بمانید، «رفته‌ام» ثبت می‌شود — هر بازدید را می‌توانید در دفترچهٔ من پاک کنید.';

  @override
  String get start => 'شروع';

  @override
  String get roleTitle => 'چطور از برنامه استفاده می‌کنید؟';

  @override
  String get roleCustomer => 'مهمان هستم';

  @override
  String get roleCustomerBody =>
      'بدون ثبت‌نام. امتیازها و بازدیدها با شناسهٔ ناشناس دستگاه روی سرور ما ذخیره می‌شوند و می‌توانید همه را در دفترچهٔ من پاک کنید.';

  @override
  String get roleOwner => 'ورود مالکان';

  @override
  String get roleOwnerBody =>
      'رستورانتان را با مجوز کسب ثبت کنید و منو و کدهای QR را مدیریت کنید.';

  @override
  String get ownerLoginTitle => 'ورود مالک';

  @override
  String get ownerSignupTitle => 'ثبت‌نام مالک';

  @override
  String get email => 'ایمیل';

  @override
  String get password => 'رمز عبور';

  @override
  String get passwordHint => 'دست‌کم ۸ نویسه';

  @override
  String get ownerName => 'نام یا نام رستوران';

  @override
  String get phone => 'تلفن';

  @override
  String get signIn => 'ورود';

  @override
  String get signUp => 'ثبت‌نام';

  @override
  String get switchToSignup => 'حساب ندارم · ثبت‌نام';

  @override
  String get switchToLogin => 'حساب دارم · ورود';

  @override
  String get loginFailed => 'ایمیل یا رمز عبور نادرست است';

  @override
  String get emailExists => 'این ایمیل قبلاً ثبت شده است';

  @override
  String authFailed(String error) {
    return 'ورود انجام نشد: $error';
  }

  @override
  String get ownerTerms =>
      'با ثبت‌نام می‌پذیرید که اطلاعات کسب‌وکار شما نزد سازمان ملی مالیات کره بررسی شود.';

  @override
  String get ownerHomeTitle => 'مالک';

  @override
  String get howItWorks =>
      'رستوران را ثبت کنید (رایگان) ← گواهی کسب‌وکار به‌طور خودکار بررسی می‌شود ← پس از تأیید، روی نقشه با نشان «تأییدشده برای مهمان تنها» نمایش داده می‌شود.';

  @override
  String get myStores => 'رستوران‌های من';

  @override
  String get noStores =>
      'هنوز رستورانی ندارید. عکس مجوز کسب را بارگذاری کنید تا ظرف چند دقیقه روی نقشه بیایید.';

  @override
  String get registerStore => 'ثبت رستوران';

  @override
  String get free => 'رایگان';

  @override
  String get sponsorBuy => 'خرید جایگاه اسپانسری';

  @override
  String sponsoredUntil(String date) {
    return 'اسپانسر تا $date';
  }

  @override
  String get notSponsored => 'بدون اسپانسر';

  @override
  String get registrationsHeader => 'درخواست‌های ثبت';

  @override
  String get ordersHeader => 'پرداخت‌ها';

  @override
  String get orderPaid => 'پرداخت‌شده';

  @override
  String get orderPending => 'در انتظار';

  @override
  String get orderFailed => 'ناموفق';

  @override
  String get deleteAccount => 'حذف حساب';

  @override
  String get deleteAccountBody =>
      'ایمیل، رمز عبور، نام، شمارهٔ تلفن، درخواست‌های ثبت (شامل عکس گواهی و منو) و درخواست‌های تبلیغ شما فوراً پاک می‌شوند و قابل بازگشت نیستند. رستوران‌های تأییدشده روی نقشه می‌مانند اما دیگر به این حساب وصل نیستند. سوابق پرداخت تا مدتی که قانون تعیین کرده نگه داشته می‌شود.';

  @override
  String get deleteAccountDone => 'حساب شما حذف شد.';

  @override
  String get deleteAccountFailed =>
      'حذف حساب انجام نشد. کمی بعد دوباره تلاش کنید.';

  @override
  String get privacyPolicy => 'حریم خصوصی';

  @override
  String get termsOfUse => 'شرایط';

  @override
  String get support => 'پشتیبانی';

  @override
  String get signOut => 'خروج';

  @override
  String get adInquiry => 'مشاوره کوپن و تبلیغ اینستاگرام';

  @override
  String loggedInAs(String email) {
    return 'وارد شده با $email';
  }

  @override
  String get payTitle => 'جایگاه اسپانسری';

  @override
  String get chooseStore => 'کدام رستوران؟';

  @override
  String get chooseProduct => 'محصول';

  @override
  String get duration => 'مدت';

  @override
  String monthsN(int n) {
    return '$n ماه';
  }

  @override
  String perMonth(String price) {
    return 'ماهانه $price';
  }

  @override
  String total(String amount) {
    return 'مجموع $amount';
  }

  @override
  String get payNow => 'پرداخت';

  @override
  String get payOpening =>
      'صفحهٔ پرداخت در مرورگر باز شد. پس از پایان به اینجا برگردید.';

  @override
  String get payWaiting => 'در انتظار پرداخت…';

  @override
  String get payDone => 'پرداخت شد. جایگاه اسپانسری شما فعال است.';

  @override
  String payFailed(String reason) {
    return 'پرداخت ناموفق بود: $reason';
  }

  @override
  String get payNeedStore => 'اول رستورانی ثبت کنید و تأیید بگیرید.';

  @override
  String get payTestNote =>
      'حالت پرداخت آزمایشی — هزینه‌ای واقعاً کسر نمی‌شود.';

  @override
  String get priceOnRequest => 'پس از مشاوره';

  @override
  String get sponsorExplain =>
      'رستوران‌های اسپانسر در جستجو و پیشنهادهای «برای شما» اول نمایش داده می‌شوند و همیشه برچسب «اسپانسر» دارند. هرگز با امتیاز مهمانان قاطی نمی‌شوند.';

  @override
  String get searchHint => 'رستوران، غذا، محله یا ایستگاه';

  @override
  String get placesHeader => 'مکان‌ها';

  @override
  String get storesHeader => 'رستوران‌ها';

  @override
  String get noStoresYet => 'هنوز رستوران مطابقی نیست';

  @override
  String searchNothing(String q) {
    return 'نتیجه‌ای برای «$q» نیست';
  }

  @override
  String get filterHonbap => 'غذای تنهایی';

  @override
  String get filterHonsul => 'نوشیدنی تنهایی';

  @override
  String get reset => 'بازنشانی';

  @override
  String get registerMyStore => 'ثبت رستوران من';

  @override
  String get sponsored => 'اسپانسر';

  @override
  String get visitedBefore => 'رفته‌ام';

  @override
  String menuMatch(String menu) {
    return 'منو: $menu';
  }

  @override
  String get mapNeedsKey =>
      'برای دیدن نقشه در اینجا، Client ID نقشهٔ Naver را اضافه کنید.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'تعهد به مهمان تنها';

  @override
  String get soloMenu => 'منوی یک‌نفره';

  @override
  String get approx => 'حدود ';

  @override
  String get estimateNote =>
      'قیمت‌های دارای «حدود» تخمینی‌اند و هنوز رستوران آن‌ها را تأیید نکرده است. قیمت واقعی ممکن است فرق کند.';

  @override
  String get ourRatings => 'امتیاز مهمانان';

  @override
  String get naverReviews => 'نظرات Naver';

  @override
  String get directions => 'مسیریابی';

  @override
  String get didYouVisit => 'اینجا رفته‌اید؟';

  @override
  String get myRating => 'امتیاز من (برای تغییر بزنید)';

  @override
  String get markVisited => 'ثبت بازدید';

  @override
  String get markedVisited => 'بازدید ثبت شد (برای حذف بزنید)';

  @override
  String get visitedSaved => 'به‌عنوان بازدید ذخیره شد';

  @override
  String get visitedRemoved => 'بازدید حذف شد';

  @override
  String get reportButton => 'برای یک نفر مناسب نیست یا بسته شده';

  @override
  String get reportWhat => 'مشکل چه بود؟';

  @override
  String reportDone(String reason, int n) {
    return 'گزارش ثبت شد ($reason، تاکنون $n مورد). بررسی و به‌روز می‌کنیم.';
  }

  @override
  String get preCertCandidate =>
      'هنوز تأیید نشده. چون مردم آن را با «غذا خوردن به‌تنهایی» جستجو می‌کنند، به‌عنوان نامزد نمایش داده می‌شود. اگر درست نیست، پایین به ما بگویید.';

  @override
  String get preCertFranchise =>
      'هنوز تأیید نشده، اما غذا خوردن به‌تنهایی اینجا رایج است.';

  @override
  String get seat => 'صندلی';

  @override
  String get seatPromise => 'هر جا خواستید بنشینید';

  @override
  String get meal => 'غذا';

  @override
  String get mealPromise => 'یک پرس کامل برای یک نفر';

  @override
  String get sameForSolo => 'سفارش یک‌نفره هم همان‌طور سرو می‌شود';

  @override
  String get service => 'برخورد';

  @override
  String get servicePromise => 'بدون فشار';

  @override
  String headsUp(Object note) {
    return 'توجه: $note';
  }

  @override
  String get noRatingsYet => 'هنوز امتیازی نیست';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n امتیاز';
  }

  @override
  String howWasIt(String name) {
    return '$name چطور بود؟';
  }

  @override
  String get tapOnce => 'فقط یک ضربه. اولین امتیاز ۱۰۰p دارد.';

  @override
  String get later => 'بعداً';

  @override
  String get recTitle => 'امروز کجا تنهایی غذا می‌خورید؟';

  @override
  String get recSub =>
      'در شعاع ۳ کیلومتر، محدودهٔ قیمت همیشگی شما، فاصله، امتیازها و جاهایی را که رفته‌اید در نظر می‌گیریم.';

  @override
  String get surpriseButton => 'غافلگیرم کن';

  @override
  String get byScore => 'بر اساس امتیاز';

  @override
  String get all => 'همه';

  @override
  String recError(String error) {
    return 'بارگیری پیشنهادها انجام نشد: $error';
  }

  @override
  String get recEmpty => 'هنوز رستوران ثبت‌شده‌ای در نزدیکی نیست';

  @override
  String get profileTitle => 'ببینید افرادی مثل شما کجا می‌روند (اختیاری)';

  @override
  String get similarTooltip => 'پیشنهاد افرادی مثل من';

  @override
  String soloMenuPrice(String price) {
    return 'منوی یک‌نفره حدود $price';
  }

  @override
  String get myTitle => 'دفترچهٔ غذای تنهایی من';

  @override
  String get points => 'امتیاز جایزه';

  @override
  String get ratings => 'امتیازها';

  @override
  String get visits => 'بازدیدها';

  @override
  String get badge => 'نشان';

  @override
  String get notYet => 'هیچ';

  @override
  String get pointsNote =>
      '۱۰۰p برای اولین امتیاز هر رستوران، و نشان و جایزه در ۵ · ۲۰ · ۵۰ امتیاز.';

  @override
  String get favorites => 'پاتوق‌های من (👍 و بالاتر)';

  @override
  String get favoritesEmpty =>
      'هنوز چیزی نیست. به رستورانی که رفته‌اید 👍 بدهید تا اینجا بیاید.';

  @override
  String get notAgain => 'دیگر نمی‌روم';

  @override
  String get visitsHeader => 'بازدیدها (خودکار با GPS)';

  @override
  String get visitsNote =>
      'وقتی برنامه باز است، بر اساس نزدیک‌ترین رستوران ثبت می‌شود. جای اشتباه؟ ✕ را بزنید — از سرور هم پاک می‌شود.';

  @override
  String get auto => 'خودکار';

  @override
  String get manual => 'دستی';

  @override
  String get areYouOwner => 'صاحب رستوران هستید؟';

  @override
  String get ownerArea => 'صفحهٔ مالک';

  @override
  String get adRequest => 'درخواست تبلیغ';

  @override
  String get registerTitle => 'ثبت رستوران من';

  @override
  String get myRegistrations => 'درخواست‌های من';

  @override
  String get promise3 => 'سه تعهد به مهمان تنها';

  @override
  String get promise3Body =>
      '① مهمان تنها در هر صندلی خوش‌آمد است ② یک پرس کامل برای یک نفر (تفاوت‌ها از قبل گفته می‌شود) ③ بدون فشار';

  @override
  String get storeName => 'نام رستوران';

  @override
  String get phoneOptional => 'تلفن (اختیاری)';

  @override
  String get kind => 'نوع';

  @override
  String get cuisinesMulti => 'نوع غذا (چند گزینه)';

  @override
  String get drinksMulti => 'نوشیدنی‌ها (چند گزینه)';

  @override
  String get seatQuestion =>
      'صندلی‌ها — ممکن است در شلوغی از مهمان تنها بخواهید میز را با دیگران شریک شود؟';

  @override
  String get shareNoteHint =>
      'چه زمانی و کدام میزها (مثلاً ناهار روزهای کاری، میزهای ۴ نفره)';

  @override
  String get soloNoteHint =>
      'در سفارش یک‌نفره چه تغییری هست (مثلاً ۴ پیش‌غذا ← ۳). اگر چیزی نیست خالی بگذارید';

  @override
  String get bizDocRequired => 'عکس مجوز کسب (الزامی)';

  @override
  String get bizDocNote =>
      'عکس روی سرور ما بارگذاری و خودکار خوانده می‌شود (شمارهٔ ثبت، نام، مالک) و با اطلاعات سازمان ملی مالیات کره تطبیق داده می‌شود. به‌صورت خصوصی نگه داشته می‌شود، فقط برای همین بررسی به کار می‌رود و با حذف حساب پاک می‌شود.';

  @override
  String get bizDocUpload => 'بارگذاری مجوز کسب';

  @override
  String get menuPhotosOptional => 'عکس منو (اختیاری، چند عکس)';

  @override
  String get menuPhotosNote =>
      'نام غذاها و قیمت‌ها را برای «منوی یک‌نفره» و پیشنهادها می‌خوانیم.';

  @override
  String get submitRegister => 'ارسال';

  @override
  String get registering => 'در حال بارگذاری…';

  @override
  String get registerFree =>
      'ثبت رایگان است. وقتی رستورانی به تعداد مشخصی امتیاز برسد ممکن است هزینه‌ای در نظر گرفته شود — از قبل به شما اطلاع می‌دهیم.';

  @override
  String get needNameAndDoc => 'نام رستوران و عکس مجوز کسب الزامی است';

  @override
  String get accepted => 'دریافت شد';

  @override
  String get acceptedBody =>
      'مجوز کسب را بررسی می‌کنیم و معمولاً رستوران ظرف چند دقیقه روی نقشه می‌آید. نتیجه را پایین در «درخواست‌های من» ببینید.';

  @override
  String registerFailed(String error) {
    return 'ارسال انجام نشد: $error';
  }

  @override
  String get takePhoto => 'گرفتن عکس';

  @override
  String get fromGallery => 'انتخاب از گالری';

  @override
  String get regApproved => 'تأیید شد · روی نقشه';

  @override
  String regRejected(String reason) {
    return 'رد شد · $reason';
  }

  @override
  String get regError => 'در حال بررسی (تلاش دوباره پس از خطا)';

  @override
  String get regPending => 'در حال بررسی · معمولاً چند دقیقه طول می‌کشد';

  @override
  String get adTitle => 'درخواست تبلیغ';

  @override
  String get adWhich => 'چه تبلیغی می‌خواهید؟';

  @override
  String get adPlanTopLocal => 'جایگاه اسپانسری محله';

  @override
  String get adPlanTopLocalDesc =>
      '۵ تا ۱۰ رستوران همسایه به نوبت بالای «چی بخورم؟» و جستجو نمایش داده می‌شوند. ارزان‌ترین گزینه.';

  @override
  String get adPlanTopSolo => 'جایگاه اسپانسری اختصاصی';

  @override
  String get adPlanTopSoloDesc =>
      'فقط رستوران شما بالای جستجو و پیشنهادهای «برای شما»، با برچسب «اسپانسر».';

  @override
  String get adPlanCoupon => 'کوپن تخفیف';

  @override
  String get adPlanCouponDesc =>
      'کوپنی در صفحهٔ رستوران که مهمانان با امتیاز نظرهایشان دریافت می‌کنند.';

  @override
  String get adPlanInsta => 'تبلیغ محلی اینستاگرام';

  @override
  String get adPlanInstaDesc =>
      'یک کمپین اینستاگرام با هدف‌گیری جغرافیایی برایتان می‌سازیم و اجرا می‌کنیم.';

  @override
  String get period => 'مدت';

  @override
  String get contact => 'راه تماس (تلفن یا ایمیل)';

  @override
  String get noteOptional => 'یادداشت (اختیاری)';

  @override
  String get submit => 'ارسال';

  @override
  String get sending => 'در حال ارسال…';

  @override
  String get adNote =>
      'رستوران‌های اسپانسر برچسب «اسپانسر» دارند و هرگز با امتیاز مهمانان یا رتبهٔ تأیید قاطی نمی‌شوند. قیمت را هنگام تماس اعلام می‌کنیم.';

  @override
  String get adAccepted => 'درخواست ارسال شد';

  @override
  String get adAcceptedBody =>
      'ظرف یک روز با شما تماس می‌گیریم تا قیمت و تاریخ شروع را تعیین کنیم و روش پرداخت را توضیح دهیم.';

  @override
  String get adNeedNameContact => 'لطفاً نام رستوران و راه تماس را وارد کنید';

  @override
  String adFailed(String error) {
    return 'ارسال انجام نشد: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'تأییدشده · $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'برند همکار · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'مناسب برای یک نفر';
  }

  @override
  String badgeCandidate(String kind) {
    return 'تأییدنشده';
  }

  @override
  String get myLocation => 'مکان من';

  @override
  String get locationDenied =>
      'مجوز مکان خاموش است، پس نمی‌توانیم جای شما را پیدا کنیم. در تنظیمات اجازه دهید.';

  @override
  String get locationOff => 'خدمات مکان خاموش است. در تنظیمات روشنش کنید.';

  @override
  String get locationFailed => 'مکان شما پیدا نشد. کمی بعد دوباره امتحان کنید.';

  @override
  String get openSettings => 'باز کردن تنظیمات';

  @override
  String get findNearby => 'یافتن جاهای نزدیک';

  @override
  String get noStoresHint => 'نقشه را جابه‌جا کنید یا فیلترها را کمتر کنید.';

  @override
  String get deleteMyData => 'حذف همهٔ سوابق من';

  @override
  String get deleteMyDataBody =>
      'امتیازها، بازدیدها، امتیازهای جایزه، جنسیت و گروه سنی شما از سرور ما پاک می‌شود و قابل بازگشت نیست.';

  @override
  String get deleteMyDataDone => 'همهٔ سوابق شما حذف شد.';

  @override
  String get loadFailed => 'بارگیری نشد. اتصال خود را بررسی کنید.';

  @override
  String get ownerSignIn => 'ورود مالکان';

  @override
  String get ownerGate =>
      'برای ثبت و مدیریت رستوران وارد شوید. ثبت رایگان است.';

  @override
  String get agreeTerms => 'با شرایط استفاده و سیاست حریم خصوصی موافقم';

  @override
  String get needAgree => 'لطفاً با شرایط و سیاست حریم خصوصی موافقت کنید.';

  @override
  String get soloMainLegend => '👍 = غذای اصلی مناسب برای یک نفر';

  @override
  String get noRatingsHint =>
      'هنوز امتیازی نیست. اگر اینجا رفته‌اید، اولین امتیاز را بدهید.';

  @override
  String get navDefault => 'نقشه‌ها';

  @override
  String get tooMany => 'درخواست‌ها زیاد است. بعداً دوباره امتحان کنید.';

  @override
  String get reachWalk => 'پیاده';

  @override
  String reachCar(int n) {
    return '$n دقیقه با ماشین';
  }

  @override
  String get reachCarHour => '۱ ساعت با ماشین';

  @override
  String etaCar(int n) {
    return 'حدود $n دقیقه با ماشین';
  }

  @override
  String etaWalk(int n) {
    return 'حدود $n دقیقه پیاده';
  }

  @override
  String get navTransit => 'حمل‌ونقل عمومی و پیاده';

  @override
  String get navCar => 'با ماشین (مسیریاب)';

  @override
  String get partnerRequest => 'درخواست همکاری';

  @override
  String get partnerTitle => 'درخواست همکاری';

  @override
  String get partnerIntro =>
      'رستوران‌هایی که به سه اصل متعهد می‌شوند، نشان «تأییدشده برای مهمان تنها» و یک برچسب برای در ورودی می‌گیرند. فعلاً رایگان است. تنها مدرک لازم عکس گواهی ثبت کسب‌وکار است؛ نام و نشانی رستوران را از آن می‌خوانیم.';

  @override
  String get partnerP1 =>
      'صندلی — مهمان تنها می‌تواند هر صندلی خالی را بگیرد. اگر ممکن است بخواهیم میز را شریک شود، از قبل می‌گوییم.';

  @override
  String get partnerP2 =>
      'پرس غذا — سفارش یک‌نفره می‌پذیریم. هر تفاوتی در منو و برنامه ذکر می‌شود.';

  @override
  String get partnerP3 => 'برخورد — بدون فشار، بدون عجله، با همان خوشامدگویی.';

  @override
  String get partnerPhone => 'تلفن';

  @override
  String get partnerContact => 'نام مسئول';

  @override
  String get partnerNote => 'یادداشت (اختیاری)';

  @override
  String get partnerSubmit => 'ارسال درخواست';

  @override
  String get partnerNeedAgree => 'لطفاً با هر سه اصل موافقت کنید.';

  @override
  String partnerDone(String no) {
    return 'شمارهٔ درخواست $no\nتیم ما آن را بررسی و تأیید می‌کند. هنگام تماس با ما این شماره را بگویید.';
  }

  @override
  String get partnersHeader => 'درخواست‌های همکاری';

  @override
  String get partnerPending => 'در حال بررسی';

  @override
  String get partnerApproved => 'تأیید شد';

  @override
  String partnerRejected(String reason) {
    return 'معلق: $reason';
  }

  @override
  String get partnerFailed =>
      'ارسال درخواست انجام نشد. کمی بعد دوباره امتحان کنید.';

  @override
  String get partnerBizDoc => 'گواهی ثبت کسب‌وکار';

  @override
  String get partnerBizHint => 'از روبه‌رو عکس بگیرید تا متن واضح باشد.';

  @override
  String get partnerNeedDoc => 'لطفاً عکس گواهی و شمارهٔ تلفن را اضافه کنید.';

  @override
  String get qrLink => 'اتصال برچسب‌های QR';

  @override
  String get qrIntro =>
      'برچسب را بچسبانید و بعد اینجا اسکن کنید تا به این رستوران وصل شود. برای برچسب میز اول شماره را انتخاب کنید؛ بعد از هر اسکن یکی زیاد می‌شود.';

  @override
  String get qrDoor => 'در ورودی';

  @override
  String get qrTable => 'میز';

  @override
  String get qrCodeHint => 'کد ۶ نویسه‌ای برچسب (اگر دوربین کار نکرد)';

  @override
  String get qrLinkManual => 'اتصال با کد';

  @override
  String get qrNone => 'هنوز برچسبی وصل نشده است.';

  @override
  String get qrFail => 'اتصال انجام نشد. کد برچسب را بررسی کنید.';

  @override
  String qrLinked(String where, String code) {
    return 'به $where وصل شد ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'میز $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n اسکن · $m در ۳۰ روز';
  }

  @override
  String get travelerMode => 'حالت مسافر';

  @override
  String get travelerHint =>
      'اول غذاهای معروف همان منطقه، بعد غذاهای کره‌ای که در وبلاگ‌های غذا بیشتر معرفی شده‌اند.';

  @override
  String get googleReviews => 'نظرات Google Maps';

  @override
  String get countryLabel => 'اهل کجا هستید؟ (اختیاری)';

  @override
  String get ratingsByCountry => 'امتیاز بر اساس ملیت';

  @override
  String dishFind(String name) {
    return 'یافتن جاهایی که $name دارند';
  }

  @override
  String get dishKnownFor => 'معروف به';

  @override
  String get dishKoreanName => 'نام کره‌ای';

  @override
  String get dishGuess =>
      'از روی نام و دستهٔ رستوران حدس زده شده، پس منوی واقعی ممکن است فرق کند.';

  @override
  String get partnerStoreName => 'نام رستوران';

  @override
  String get partnerBizLater =>
      'اکنون نیازی به گواهی کسب‌وکار نیست. می‌توانید بعداً آن را بارگذاری کنید.';

  @override
  String get partnerNeedName => 'لطفاً نام رستوران و شماره تلفن را وارد کنید.';

  @override
  String get partnerAddBiz => 'بارگذاری گواهی کسب‌وکار';

  @override
  String get partnerAddMenu => 'بارگذاری عکس منو';

  @override
  String get partnerAttached => 'بارگذاری شد.';

  @override
  String get closedNow => 'اکنون بسته است';

  @override
  String get openOnly => 'فقط جاهای باز';

  @override
  String showClosed(int n) {
    return 'نمایش $n جای بسته هم';
  }

  @override
  String continueWith(String name) {
    return 'ادامه با $name';
  }

  @override
  String get orEmail => 'یا با ایمیل';

  @override
  String get socialAgree =>
      'با ادامه دادن، شرایط استفاده و سیاست حریم خصوصی را می‌پذیرید.';

  @override
  String get loginCancelled => 'ورود لغو شد.';

  @override
  String get viewAsGuest => 'دیدن نمای مشتریان';

  @override
  String get ownerAlsoGuest =>
      'حساب صاحب رستوران به‌عنوان حساب مشتری هم کار می‌کند؛ زبانه‌های جستجو، پیشنهادها و دفتر من را مثل مشتری ببینید.';

  @override
  String get menuManage => 'منو و ترجمه';

  @override
  String get menuIntro =>
      'غذاها و قیمت‌هایتان را اضافه کنید. هر نام را در فرهنگ غذای خود پیدا می‌کنیم و به ۳۰ زبان به مهمان‌ها نشان می‌دهیم.';

  @override
  String get menuAdd => 'افزودن مورد';

  @override
  String get menuEdit => 'ویرایش مورد';

  @override
  String get menuName => 'نام (به کره‌ای)';

  @override
  String get menuPrice => 'قیمت (وون)';

  @override
  String get menuEnName => 'نام انگلیسی (اختیاری)';

  @override
  String get menuEnHint =>
      'اگر ترجمه نادرست است یا وجود ندارد، این را پر کنید.';

  @override
  String get menuSolo => 'مناسب یک نفر';

  @override
  String get menuSide => 'پیش‌غذا یا نوشیدنی';

  @override
  String get menuSave => 'ذخیره و ترجمه';

  @override
  String get menuSaved => 'ذخیره شد.';

  @override
  String get menuUnsaved => 'تغییراتی دارید که هنوز ذخیره نشده است.';

  @override
  String get menuEmpty => 'هنوز موردی نیست. اولین غذایتان را اضافه کنید.';

  @override
  String get menuPreviewLang => 'زبان پیش‌نمایش';

  @override
  String get menuHowDict => 'فرهنگ';

  @override
  String get menuHowPart => 'لطفاً بررسی کنید';

  @override
  String get menuHowOwner => 'نوشتهٔ شما';

  @override
  String get menuHowRoman => 'فقط تلفظ';

  @override
  String get menuHowHelp =>
      'مواردی که «لطفاً بررسی کنید» یا «فقط تلفظ» دارند، دقیقاً در فرهنگ پیدا نشدند. روی مورد بزنید و نام انگلیسی اضافه کنید.';

  @override
  String get menuOpenGuest => 'منوی مهمان';

  @override
  String get menuOpenPrint => 'چاپ منو (PDF)';

  @override
  String get menuNeedQr => 'اول یک QR بسازید؛ منو از پیوند آن باز می‌شود.';

  @override
  String get menuBadInput => 'نام و قیمت را وارد کنید.';

  @override
  String menuSaveFail(String reason) {
    return 'ذخیره نشد. $reason';
  }

  @override
  String get menuDelete => 'حذف';

  @override
  String get menuDone => 'تمام';

  @override
  String get qrMake => 'ساخت QR';

  @override
  String get qrMakeIntro =>
      'برای در یا هر میز یک QR بسازید و خودتان چاپ کنید. مهمان‌ها آن را اسکن می‌کنند تا منو را به زبان خودشان بخوانند.';

  @override
  String qrMakeButton(String where) {
    return 'ساخت QR برای $where';
  }

  @override
  String get qrMadeNone => 'هنوز QR ندارید.';

  @override
  String get qrOpenImage => 'باز کردن تصویر QR';

  @override
  String get qrCopy => 'کپی پیوند';

  @override
  String get qrCopied => 'کپی شد.';

  @override
  String get qrMakeFail => 'QR ساخته نشد. لطفاً دوباره امتحان کنید.';
}
