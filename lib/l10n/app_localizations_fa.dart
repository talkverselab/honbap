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
  String get tabOwner => 'صاحب رستوران';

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
  String get onboardTitle => 'فقط جاهایی که تنها رفتن راحت است';

  @override
  String get onboardSub => 'رستوران‌های تأییدشده این سه مورد را تعهد داده‌اند. بقیه نامزدهایی هستند که به نظر برای تنها رفتن مناسب‌اند.';

  @override
  String get principleSeatTitle => 'هر صندلی';

  @override
  String get principleSeatBody => 'مهمان تنها می‌تواند پشت میز 2 یا 4 نفره‌ای که خالی است بنشیند. رستوران‌هایی که ممکن است اشتراک میز بخواهند از قبل اعلام می‌کنند.';

  @override
  String get principleMealTitle => 'یک پرس کامل';

  @override
  String get principleMealBody => 'سفارش یک‌نفره پذیرفته می‌شود. رستوران‌هایی که مخلفات کمتری می‌دهند از قبل اعلام می‌کنند.';

  @override
  String get principleRespectTitle => 'بدون معذب شدن';

  @override
  String get principleRespectBody => 'کسی عجله‌تان نمی‌دهد یا نمی‌خواهد جایتان را عوض کنید.';

  @override
  String get onboardLocation => 'با اجازهٔ دسترسی به موقعیت، جاهای نزدیک را پیشنهاد می‌دهیم. تا وقتی برنامه باز است، اگر بیش از 10 دقیقه نزدیک رستورانی بمانید، خودکار «رفته‌ام» ثبت می‌شود. هر بازدید را می‌توانید در دفترچهٔ من پاک کنید.';

  @override
  String get start => 'شروع';

  @override
  String get roleTitle => 'چطور از برنامه استفاده می‌کنید؟';

  @override
  String get roleCustomer => 'مهمان هستم';

  @override
  String get roleCustomerBody => 'بدون ثبت‌نام. امتیازها و بازدیدها با شناسهٔ ناشناس دستگاه روی سرور ما ذخیره می‌شوند و همه را می‌توانید در دفترچهٔ من پاک کنید.';

  @override
  String get roleOwner => 'ورود صاحبان رستوران';

  @override
  String get roleOwnerBody => 'رستورانتان را با گواهی ثبت کسب‌وکار ثبت کنید و نمایش اسپانسری بخرید.';

  @override
  String get ownerLoginTitle => 'ورود صاحب رستوران';

  @override
  String get ownerSignupTitle => 'ثبت‌نام صاحب رستوران';

  @override
  String get email => 'ایمیل';

  @override
  String get password => 'رمز عبور';

  @override
  String get passwordHint => 'دست‌کم 8 نویسه';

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
  String get loginFailed => 'ایمیل یا رمز عبور درست نیست';

  @override
  String get emailExists => 'این ایمیل قبلاً ثبت شده است';

  @override
  String authFailed(String error) {
    return 'ورود انجام نشد: $error';
  }

  @override
  String get ownerTerms => 'با ثبت‌نام، با استعلام اطلاعات کسب‌وکارتان از سازمان ملی مالیات کره موافقت می‌کنید.';

  @override
  String get ownerHomeTitle => 'صاحب رستوران';

  @override
  String get howItWorks => 'ثبت رستوران (رایگان) ← بررسی خودکار گواهی کسب‌وکار ← پس از تأیید، روی نقشه به‌عنوان رستوران تأییدشده برای تنها غذا خوردن نشان داده می‌شود.';

  @override
  String get myStores => 'رستوران‌های من';

  @override
  String get noStores => 'هنوز رستورانی ثبت نشده. فقط عکس گواهی ثبت کسب‌وکار را بفرستید تا ظرف چند دقیقه روی نقشه بیاید.';

  @override
  String get registerStore => 'ثبت رستوران';

  @override
  String get free => 'رایگان';

  @override
  String get sponsorBuy => 'خرید نمایش اسپانسری';

  @override
  String sponsoredUntil(String date) {
    return 'اسپانسری تا $date';
  }

  @override
  String get notSponsored => 'بدون اسپانسر';

  @override
  String get registrationsHeader => 'درخواست‌های ثبت';

  @override
  String get ordersHeader => 'پرداخت‌ها';

  @override
  String get orderPaid => 'پرداخت شد';

  @override
  String get orderPending => 'پرداخت‌نشده';

  @override
  String get orderFailed => 'ناموفق';

  @override
  String get deleteAccount => 'حذف حساب';

  @override
  String get deleteAccountBody => 'ایمیل، رمز عبور، نام، شماره تلفن، درخواست‌های ثبت (شامل عکس گواهی و منو) و درخواست‌های تبلیغ فوراً پاک می‌شوند و قابل بازگشت نیستند. رستوران‌های تأییدشده روی نقشه می‌مانند، اما دیگر به این حساب وصل نیستند. سوابق پرداخت تا مدتی که قانون تعیین کرده نگه داشته می‌شوند.';

  @override
  String get deleteAccountDone => 'حساب شما حذف شد.';

  @override
  String get deleteAccountFailed => 'حذف حساب انجام نشد. کمی بعد دوباره امتحان کنید.';

  @override
  String get privacyPolicy => 'حریم خصوصی';

  @override
  String get termsOfUse => 'شرایط';

  @override
  String get support => 'پشتیبانی';

  @override
  String get signOut => 'خروج';

  @override
  String get adInquiry => 'مشاوره کوپن و تبلیغ Instagram';

  @override
  String loggedInAs(String email) {
    return 'وارد شده با $email';
  }

  @override
  String get payTitle => 'نمایش اسپانسری';

  @override
  String get chooseStore => 'کدام رستوران؟';

  @override
  String get chooseProduct => 'بسته';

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
    return 'مبلغ کل $amount';
  }

  @override
  String get payNow => 'پرداخت';

  @override
  String get payOpening => 'صفحهٔ پرداخت در مرورگر باز شد. پس از پرداخت به اینجا برگردید.';

  @override
  String get payWaiting => 'در حال بررسی پرداخت…';

  @override
  String get payDone => 'پرداخت انجام شد. نمایش اسپانسری شروع شد.';

  @override
  String payFailed(String reason) {
    return 'پرداخت ناموفق: $reason';
  }

  @override
  String get payNeedStore => 'اول رستورانی ثبت کنید و تأیید بگیرید.';

  @override
  String get payTestNote => 'حالت پرداخت آزمایشی است — هیچ مبلغی کسر نمی‌شود.';

  @override
  String get priceOnRequest => 'پس از مشاوره';

  @override
  String get sponsorExplain => 'رستوران‌های اسپانسری در جستجو و «برای شما» اول نشان داده می‌شوند و همیشه برچسب «اسپانسری» دارند. با امتیاز مهمانان قاطی نمی‌شوند.';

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
  String get filterHonbap => 'غذای تنها';

  @override
  String get filterHonsul => 'نوشیدنی تنها';

  @override
  String get reset => 'بازنشانی';

  @override
  String get registerMyStore => 'ثبت رستوران من';

  @override
  String get sponsored => 'اسپانسری';

  @override
  String get visitedBefore => 'قبلاً رفته‌اید';

  @override
  String menuMatch(String menu) {
    return 'منو: $menu';
  }

  @override
  String get mapNeedsKey => 'برای دیدن نقشه در اینجا، Client ID نقشهٔ Naver را اضافه کنید.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'تعهد تنها غذا خوردن';

  @override
  String get soloMenu => 'منوی یک‌نفره';

  @override
  String get approx => 'حدود ';

  @override
  String get estimateNote => 'قیمت‌هایی که «حدود» دارند تخمینی‌اند و هنوز رستوران آن‌ها را تأیید نکرده. قیمت واقعی ممکن است فرق کند.';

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
  String get markVisited => 'ثبت به‌عنوان رفته‌ام';

  @override
  String get markedVisited => 'رفته‌ام (برای حذف بزنید)';

  @override
  String get visitedSaved => 'به‌عنوان رفته‌ام ثبت شد';

  @override
  String get visitedRemoved => 'بازدید حذف شد';

  @override
  String get reportButton => 'برای تنها رفتن مناسب نیست یا بسته شده';

  @override
  String get reportWhat => 'مشکل چه بود؟';

  @override
  String reportDone(String reason, int n) {
    return 'گزارش ثبت شد ($reason، تا الان $n مورد). بررسی و اصلاح می‌کنیم.';
  }

  @override
  String get preCertCandidate => 'هنوز تأیید نشده. چون با عبارت «تنها غذا خوردن» جستجو می‌شود، به‌عنوان نامزد نشان داده می‌شود. اگر درست نیست، پایین به ما بگویید.';

  @override
  String get preCertFranchise => 'هنوز تأیید نشده، اما مهمانان تنها اینجا زیادند.';

  @override
  String get seat => 'صندلی';

  @override
  String get seatPromise => 'هر جا خواستید بنشینید';

  @override
  String get meal => 'سفره';

  @override
  String get mealPromise => 'یک پرس کامل';

  @override
  String get sameForSolo => 'سفارش یک‌نفره هم همان‌طور سرو می‌شود';

  @override
  String get service => 'برخورد';

  @override
  String get servicePromise => 'بدون معذب شدن';

  @override
  String get headsUp => 'پیشاپیش بدانید: {note}';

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
  String get tapOnce => 'فقط یک بار بزنید. اولین امتیاز 100p دارد.';

  @override
  String get later => 'بعداً';

  @override
  String get recTitle => 'امروز تنهایی کجا غذا می‌خورید؟';

  @override
  String get recSub => 'در شعاع 3 کیلومتری، بازهٔ قیمت همیشگی، فاصله، امتیازها و جاهایی که رفته‌اید را در نظر گرفتیم.';

  @override
  String get surpriseButton => 'نمی‌دانم چه بخورم';

  @override
  String get byScore => 'به ترتیب امتیاز';

  @override
  String get all => 'همه';

  @override
  String recError(String error) {
    return 'پیشنهادها بارگیری نشد: $error';
  }

  @override
  String get recEmpty => 'هنوز رستورانی در نزدیکی ثبت نشده';

  @override
  String get profileTitle => 'دیدن جاهایی که افراد شبیه شما می‌روند (اختیاری)';

  @override
  String get similarTooltip => 'پیشنهاد افراد شبیه من';

  @override
  String soloMenuPrice(String price) {
    return 'منوی یک‌نفره حدود $price';
  }

  @override
  String get myTitle => 'دفترچهٔ تنها غذا خوردن من';

  @override
  String get points => 'امتیاز جایزه';

  @override
  String get ratings => 'امتیازها';

  @override
  String get visits => 'رفته‌ها';

  @override
  String get badge => 'نشان';

  @override
  String get notYet => 'هنوز نه';

  @override
  String get pointsNote => '100p برای اولین امتیاز هر رستوران، و نشان و جایزه در 5 · 20 · 50 امتیاز.';

  @override
  String get favorites => 'نقشهٔ پاتوق‌های من (👍 و بالاتر)';

  @override
  String get favoritesEmpty => 'هنوز چیزی نیست. به رستورانی که رفته‌اید 👍 بدهید تا اینجا بیاید.';

  @override
  String get notAgain => 'دیگر نمی‌روم';

  @override
  String get visitsHeader => 'رفته‌ها (ثبت خودکار با GPS)';

  @override
  String get visitsNote => 'تا وقتی برنامه باز است، نزدیک‌ترین رستوران ثبت می‌شود. اشتباه ثبت شد؟ ✕ را بزنید — از سرور هم پاک می‌شود.';

  @override
  String get auto => 'خودکار';

  @override
  String get manual => 'دستی';

  @override
  String get areYouOwner => 'صاحب رستوران هستید؟';

  @override
  String get ownerArea => 'صفحهٔ صاحب رستوران';

  @override
  String get adRequest => 'درخواست تبلیغ';

  @override
  String get registerTitle => 'ثبت رستوران من';

  @override
  String get myRegistrations => 'درخواست‌های من';

  @override
  String get promise3 => 'سه تعهد تنها غذا خوردن';

  @override
  String get promise3Body => '① خوشامد به مهمان تنها در هر صندلی ② یک پرس کامل (تفاوت‌ها از قبل اعلام شود) ③ بدون معذب کردن';

  @override
  String get storeName => 'نام رستوران';

  @override
  String get phoneOptional => 'تلفن (اختیاری)';

  @override
  String get kind => 'نوع';

  @override
  String get cuisinesMulti => 'نوع غذا (چندتایی)';

  @override
  String get drinksMulti => 'نوشیدنی (چندتایی)';

  @override
  String get seatQuestion => 'صندلی — ممکن است وقت شلوغی از مهمان تنها بخواهید میز مشترک بنشیند؟';

  @override
  String get shareNoteHint => 'چه زمانی و کدام میزها (مثلاً ناهار روزهای کاری، میزهای 4 نفره)';

  @override
  String get soloNoteHint => 'در سفارش یک‌نفره چه چیزی فرق می‌کند (مثلاً 4 مخلفات ← 3). اگر هیچ، خالی بگذارید';

  @override
  String get bizDocRequired => 'عکس گواهی ثبت کسب‌وکار (الزامی)';

  @override
  String get bizDocNote => 'عکس روی سرور ما بارگذاری می‌شود و شمارهٔ ثبت، نام تجاری و نام مدیر به‌طور خودکار خوانده و با اطلاعات سازمان ملی مالیات تطبیق داده می‌شود. عکس به‌صورت خصوصی نگه داشته می‌شود، فقط برای این بررسی به کار می‌رود و با حذف حساب پاک می‌شود.';

  @override
  String get bizDocUpload => 'بارگذاری گواهی';

  @override
  String get menuPhotosOptional => 'عکس منو (اختیاری، چند عکس)';

  @override
  String get menuPhotosNote => 'نام غذاها و قیمت‌ها را برای «منوی یک‌نفره» و پیشنهادها می‌خوانیم.';

  @override
  String get submitRegister => 'ارسال درخواست';

  @override
  String get registering => 'در حال بارگذاری…';

  @override
  String get registerFree => 'ثبت رایگان است. وقتی امتیازهای یک رستوران به تعداد مشخصی برسد، ممکن است هزینهٔ عضویت اعلام شود — از قبل خبرتان می‌کنیم.';

  @override
  String get needNameAndDoc => 'نام رستوران و عکس گواهی ثبت کسب‌وکار لازم است';

  @override
  String get accepted => 'دریافت شد';

  @override
  String get acceptedBody => 'گواهی را بررسی می‌کنیم و معمولاً ظرف چند دقیقه رستوران روی نقشه می‌آید. نتیجه را در «درخواست‌های من» در پایین ببینید.';

  @override
  String registerFailed(String error) {
    return 'ارسال ناموفق: $error';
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
  String get regPending => 'در حال بررسی · معمولاً چند دقیقه';

  @override
  String get adTitle => 'درخواست تبلیغ';

  @override
  String get adWhich => 'چه تبلیغی می‌خواهید؟';

  @override
  String get adPlanTopLocal => 'نمایش مشترک محله';

  @override
  String get adPlanTopLocalDesc => '5 تا 10 رستوران یک محله به نوبت بالای «چی بخورم؟» و نتایج جستجو می‌آیند. ارزان‌ترین.';

  @override
  String get adPlanTopSolo => 'نمایش اختصاصی';

  @override
  String get adPlanTopSoloDesc => 'فقط رستوران شما بالای جستجو و «برای شما»، با برچسب «اسپانسری».';

  @override
  String get adPlanCoupon => 'کوپن تخفیف';

  @override
  String get adPlanCouponDesc => 'کوپنی در صفحهٔ رستوران که مهمانان با امتیاز نظرها می‌گیرند.';

  @override
  String get adPlanInsta => 'تبلیغ محلی Instagram';

  @override
  String get adPlanInstaDesc => 'کمپین Instagram هدفمند برای محلهٔ شما را می‌سازیم و اجرا می‌کنیم.';

  @override
  String get period => 'مدت';

  @override
  String get contact => 'راه تماس (تلفن یا ایمیل)';

  @override
  String get noteOptional => 'توضیح (اختیاری)';

  @override
  String get submit => 'ارسال';

  @override
  String get sending => 'در حال ارسال…';

  @override
  String get adNote => 'رستوران‌های اسپانسری برچسب «اسپانسری» دارند و با امتیاز مهمانان یا رتبهٔ تأیید قاطی نمی‌شوند. قیمت را هنگام تماس اعلام می‌کنیم.';

  @override
  String get adAccepted => 'درخواست ارسال شد';

  @override
  String get adAcceptedBody => 'ظرف یک روز تماس می‌گیریم تا قیمت و تاریخ شروع را تعیین کنیم و دربارهٔ پرداخت توضیح دهیم.';

  @override
  String get adNeedNameContact => 'نام رستوران و راه تماس را وارد کنید';

  @override
  String adFailed(String error) {
    return 'ارسال ناموفق: $error';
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
    return '$kind مناسب';
  }

  @override
  String badgeCandidate(String kind) {
    return 'نامزد $kind';
  }

  @override
  String get myLocation => 'موقعیت من';

  @override
  String get locationDenied => 'دسترسی به موقعیت خاموش است و نمی‌توانیم جای شما را پیدا کنیم. در تنظیمات اجازه دهید.';

  @override
  String get locationOff => 'سرویس موقعیت خاموش است. در تنظیمات روشنش کنید.';

  @override
  String get locationFailed => 'موقعیت شما پیدا نشد. کمی بعد دوباره بزنید.';

  @override
  String get openSettings => 'باز کردن تنظیمات';

  @override
  String get findNearby => 'پیدا کردن جاهای نزدیک';

  @override
  String get noStoresHint => 'نقشه را جابه‌جا کنید یا فیلترها را کمتر کنید.';

  @override
  String get deleteMyData => 'حذف همهٔ سوابق من';

  @override
  String get deleteMyDataBody => 'امتیازها، بازدیدها، امتیازهای جایزه، جنسیت و گروه سنی شما از سرور پاک می‌شوند و قابل بازگشت نیستند.';

  @override
  String get deleteMyDataDone => 'همهٔ سوابق پاک شد.';

  @override
  String get loadFailed => 'بارگیری نشد. اتصال را بررسی کنید.';

  @override
  String get ownerSignIn => 'ورود صاحبان رستوران';

  @override
  String get ownerGate => 'برای ثبت و مدیریت رستوران وارد شوید. ثبت رایگان است.';

  @override
  String get agreeTerms => 'با شرایط استفاده و سیاست حریم خصوصی موافقم';

  @override
  String get needAgree => 'لطفاً با شرایط و سیاست حریم خصوصی موافقت کنید.';

  @override
  String get soloMainLegend => '👍 = غذای اصلی مناسب برای یک نفر';

  @override
  String get noRatingsHint => 'هنوز امتیازی نیست. اگر رفته‌اید، اولین امتیاز را بدهید.';

  @override
  String get navDefault => 'نقشه‌ها';

  @override
  String get tooMany => 'درخواست‌ها زیاد است. کمی بعد دوباره امتحان کنید.';

  @override
  String get tierCertified => 'تأییدشده';

  @override
  String get tierPartner => 'برند همکار';

  @override
  String get tierFranchise => 'مناسب';

  @override
  String get tierCandidate => 'نامزد';

  @override
  String get kindHonbap => 'غذای تنها';

  @override
  String get kindHonsul => 'نوشیدنی تنها';

  @override
  String get kindBoth => 'غذا و نوشیدنی';

  @override
  String get cuisineKorean => 'کره‌ای';

  @override
  String get cuisineChinese => 'چینی';

  @override
  String get cuisineJapanese => 'ژاپنی';

  @override
  String get cuisineWestern => 'فرنگی';

  @override
  String get cuisineSnack => 'خوراک خیابانی کره‌ای';

  @override
  String get cuisineMeat => 'گوشت و کباب';

  @override
  String get cuisineChicken => 'مرغ سوخاری';

  @override
  String get cuisineBurgerPizza => 'برگر و پیتزا';

  @override
  String get cuisineAsian => 'آسیایی';

  @override
  String get cuisineCafe => 'کافه و دسر';

  @override
  String get cuisineBar => 'بار';

  @override
  String get drinkSoju => 'سوجو';

  @override
  String get drinkBeer => 'آبجو';

  @override
  String get drinkMakgeolli => 'ماکولی';

  @override
  String get drinkWine => 'شراب';

  @override
  String get drinkWhisky => 'ویسکی';

  @override
  String get drinkSake => 'ساکی';

  @override
  String get drinkCocktail => 'کوکتل';

  @override
  String get reportNoSolo => 'مناسب تنها نیست';

  @override
  String get reportClosed => 'بسته شده';

  @override
  String get reportMoved => 'جابه‌جا شده';

  @override
  String get reportOther => 'سایر';

  @override
  String get shareNever => 'بدون میز مشترک';

  @override
  String get shareBusyHours => 'میز مشترک فقط وقت شلوغی';

  @override
  String get shareSometimes => 'ممکن است میز مشترک بخواهند';

  @override
  String get rateTwoDown => 'دیگر نمی‌روم';

  @override
  String get rateOneDown => 'فقط اگر گرسنه باشم و چاره‌ای نباشد';

  @override
  String get rateOneUp => 'مشتری ثابت می‌شوم';

  @override
  String get rateTwoUp => 'با دوستم می‌آیم. چنین جاهایی باید بمانند';

  @override
  String get rateTwoDownShort => 'نمی‌روم';

  @override
  String get rateOneDownShort => 'اگر چاره نباشد';

  @override
  String get rateOneUpShort => 'پاتوق';

  @override
  String get rateTwoUpShort => 'با دوست';

  @override
  String get genderF => 'زن';

  @override
  String get genderM => 'مرد';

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
