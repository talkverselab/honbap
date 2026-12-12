// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'بحث';

  @override
  String get tabRecommend => 'لك';

  @override
  String get tabMy => 'سجلّي';

  @override
  String get tabOwner => 'المالك';

  @override
  String get language => 'اللغة';

  @override
  String get langSystem => 'لغة الجهاز';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'حسنًا';

  @override
  String get close => 'إغلاق';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get onboardTitle => 'أماكن ترحّب بمن يأتي وحده فقط';

  @override
  String get onboardSub => 'التزمت المطاعم المعتمدة بهذه الأمور الثلاثة. أما البقية فهي مرشّحة يبدو أنها مناسبة لمن يأتي وحده.';

  @override
  String get principleSeatTitle => 'أي مقعد';

  @override
  String get principleSeatBody => 'يمكن لمن يأتي وحده الجلوس إلى طاولة لشخصين أو 4 أشخاص إن كانت شاغرة. والمطاعم التي قد تطلب مشاركة الطاولة تُعلن ذلك مسبقًا.';

  @override
  String get principleMealTitle => 'وجبة كاملة لشخص واحد';

  @override
  String get principleMealBody => 'تُقبل طلبات الشخص الواحد. والمطاعم التي تقدّم أطباقًا جانبية أقل تُعلن ذلك مسبقًا.';

  @override
  String get principleRespectTitle => 'بلا إحراج';

  @override
  String get principleRespectBody => 'لا أحد يستعجلك أو يطلب منك تغيير مكانك.';

  @override
  String get onboardLocation => 'اسمح بالوصول إلى الموقع لترى اقتراحات قريبة. وأثناء فتح التطبيق، إذا بقيت قرب مطعم أكثر من 10 دقائق يُسجَّل «زرته» تلقائيًا، ويمكنك حذف أي زيارة من سجلّي.';

  @override
  String get start => 'ابدأ';

  @override
  String get roleTitle => 'كيف ستستخدم التطبيق؟';

  @override
  String get roleCustomer => 'أنا زبون';

  @override
  String get roleCustomerBody => 'بلا تسجيل. تُحفظ التقييمات والزيارات على خادمنا بمعرّف جهاز مجهول، ويمكنك حذفها كلها من سجلّي.';

  @override
  String get roleOwner => 'دخول أصحاب المطاعم';

  @override
  String get roleOwnerBody => 'سجّل مطعمك بشهادة تسجيل النشاط التجاري واشترِ ظهورًا مموّلًا.';

  @override
  String get ownerLoginTitle => 'دخول المالك';

  @override
  String get ownerSignupTitle => 'تسجيل المالك';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get passwordHint => '8 أحرف على الأقل';

  @override
  String get ownerName => 'الاسم أو اسم المطعم';

  @override
  String get phone => 'الهاتف';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get switchToSignup => 'ليس لديّ حساب · إنشاء حساب';

  @override
  String get switchToLogin => 'لديّ حساب · تسجيل الدخول';

  @override
  String get loginFailed => 'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get emailExists => 'هذا البريد الإلكتروني مسجّل بالفعل';

  @override
  String authFailed(String error) {
    return 'تعذّر تسجيل الدخول: $error';
  }

  @override
  String get ownerTerms => 'بإنشاء الحساب توافق على التحقق من بيانات نشاطك التجاري لدى مصلحة الضرائب الوطنية الكورية.';

  @override
  String get ownerHomeTitle => 'المالك';

  @override
  String get howItWorks => 'سجّل مطعمك (مجانًا) ← يُتحقَّق من شهادة النشاط التجاري تلقائيًا ← بعد الموافقة يظهر على الخريطة مطعمًا معتمدًا لمن يأكل وحده.';

  @override
  String get myStores => 'مطاعمي';

  @override
  String get noStores => 'لا توجد مطاعم بعد. ارفع صورة شهادة تسجيل النشاط التجاري وسيظهر مطعمك على الخريطة خلال دقائق.';

  @override
  String get registerStore => 'تسجيل مطعم';

  @override
  String get free => 'مجاني';

  @override
  String get sponsorBuy => 'شراء ظهور مموّل';

  @override
  String sponsoredUntil(String date) {
    return 'مموّل حتى $date';
  }

  @override
  String get notSponsored => 'غير مموّل';

  @override
  String get registrationsHeader => 'طلبات التسجيل';

  @override
  String get ordersHeader => 'المدفوعات';

  @override
  String get orderPaid => 'مدفوع';

  @override
  String get orderPending => 'غير مدفوع';

  @override
  String get orderFailed => 'فشل';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountBody => 'سيُحذف فورًا بريدك الإلكتروني وكلمة المرور والاسم ورقم الهاتف وطلبات التسجيل (بما فيها صور الشهادة وقائمة الطعام) وطلبات الإعلان، ولا يمكن استعادتها. تبقى المطاعم المعتمدة على الخريطة لكنها لن تعود مرتبطة بهذا الحساب. وتُحفظ سجلات الدفع للمدة التي يحددها القانون.';

  @override
  String get deleteAccountDone => 'تم حذف حسابك.';

  @override
  String get deleteAccountFailed => 'تعذّر حذف الحساب. حاول مرة أخرى بعد قليل.';

  @override
  String get privacyPolicy => 'الخصوصية';

  @override
  String get termsOfUse => 'الشروط';

  @override
  String get support => 'الدعم';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get adInquiry => 'استشارة القسائم وإعلانات Instagram';

  @override
  String loggedInAs(String email) {
    return 'مسجّل الدخول باسم $email';
  }

  @override
  String get payTitle => 'ظهور مموّل';

  @override
  String get chooseStore => 'أي مطعم؟';

  @override
  String get chooseProduct => 'الباقة';

  @override
  String get duration => 'المدة';

  @override
  String monthsN(int n) {
    return '$n شهر';
  }

  @override
  String perMonth(String price) {
    return '$price شهريًا';
  }

  @override
  String total(String amount) {
    return 'الإجمالي $amount';
  }

  @override
  String get payNow => 'ادفع';

  @override
  String get payOpening => 'فُتحت صفحة الدفع في المتصفح. عُد إلى هنا بعد إتمام الدفع.';

  @override
  String get payWaiting => 'جارٍ التحقق من الدفع…';

  @override
  String get payDone => 'تم الدفع. بدأ ظهورك المموّل.';

  @override
  String payFailed(String reason) {
    return 'فشل الدفع: $reason';
  }

  @override
  String get payNeedStore => 'سجّل مطعمًا واحصل على الموافقة أولًا.';

  @override
  String get payTestNote => 'وضع الدفع التجريبي — لا خصم فعلي.';

  @override
  String get priceOnRequest => 'عند الطلب';

  @override
  String get sponsorExplain => 'تظهر المطاعم المموّلة أولًا في البحث وفي «لك»، وتحمل دائمًا وسم «مموّل». ولا تُخلط بتقييمات الزبائن.';

  @override
  String get searchHint => 'مطعم أو طبق أو منطقة أو محطة';

  @override
  String get placesHeader => 'أماكن';

  @override
  String get storesHeader => 'مطاعم';

  @override
  String get noStoresYet => 'لا توجد مطاعم مطابقة بعد';

  @override
  String searchNothing(String q) {
    return 'لا نتائج لـ«$q»';
  }

  @override
  String get filterHonbap => 'أكل منفرد';

  @override
  String get filterHonsul => 'شراب منفرد';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get registerMyStore => 'سجّل مطعمي';

  @override
  String get sponsored => 'مموّل';

  @override
  String get visitedBefore => 'زرته من قبل';

  @override
  String menuMatch(String menu) {
    return 'القائمة: $menu';
  }

  @override
  String get mapNeedsKey => 'أضف Client ID الخاص بخرائط Naver لتظهر الخريطة هنا.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'وعد الأكل المنفرد';

  @override
  String get soloMenu => 'قائمة لشخص واحد';

  @override
  String get approx => 'نحو ';

  @override
  String get estimateNote => 'الأسعار المسبوقة بـ«نحو» تقديرية ولم يؤكدها المطعم بعد، وقد تختلف الأسعار الفعلية.';

  @override
  String get ourRatings => 'تقييمات الزبائن';

  @override
  String get naverReviews => 'مراجعات Naver';

  @override
  String get directions => 'الاتجاهات';

  @override
  String get didYouVisit => 'هل زرته؟';

  @override
  String get myRating => 'تقييمي (اضغط للتغيير)';

  @override
  String get markVisited => 'تسجيله كمكان زرته';

  @override
  String get markedVisited => 'زرته (اضغط للإزالة)';

  @override
  String get visitedSaved => 'سُجّل كمكان زرته';

  @override
  String get visitedRemoved => 'أُزيلت الزيارة';

  @override
  String get reportButton => 'غير مناسب للأكل المنفرد أو مغلق';

  @override
  String get reportWhat => 'ما المشكلة؟';

  @override
  String reportDone(String reason, int n) {
    return 'تم استلام البلاغ ($reason، $n حتى الآن). سنتحقق ونحدّث.';
  }

  @override
  String get preCertCandidate => 'غير معتمد بعد. يظهر كمرشّح لأن الناس يبحثون عنه بعبارة «الأكل المنفرد». أخبرنا أدناه إن لم يكن كذلك.';

  @override
  String get preCertFranchise => 'غير معتمد بعد، لكن من يأتون وحدهم كثيرون هنا.';

  @override
  String get seat => 'المقعد';

  @override
  String get seatPromise => 'اجلس حيث تشاء';

  @override
  String get meal => 'الوجبة';

  @override
  String get mealPromise => 'وجبة كاملة لشخص واحد';

  @override
  String get sameForSolo => 'طلب الشخص الواحد يُقدَّم بالطريقة نفسها';

  @override
  String get service => 'الخدمة';

  @override
  String get servicePromise => 'بلا إحراج';

  @override
  String get headsUp => 'تنبيه: {note}';

  @override
  String get noRatingsYet => 'لا تقييمات بعد';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n تقييم';
  }

  @override
  String howWasIt(String name) {
    return 'كيف كان $name؟';
  }

  @override
  String get tapOnce => 'ضغطة واحدة فقط. أول تقييم يمنحك 100p.';

  @override
  String get later => 'لاحقًا';

  @override
  String get recTitle => 'أين ستأكل وحدك اليوم؟';

  @override
  String get recSub => 'ضمن 3 كم راعينا نطاق أسعارك المعتاد والمسافة والتقييمات والأماكن التي زرتها.';

  @override
  String get surpriseButton => 'لا أعرف ماذا آكل';

  @override
  String get byScore => 'حسب التقييم';

  @override
  String get all => 'الكل';

  @override
  String recError(String error) {
    return 'تعذّر تحميل الاقتراحات: $error';
  }

  @override
  String get recEmpty => 'لا توجد مطاعم مسجّلة قريبة بعد';

  @override
  String get profileTitle => 'شاهد أين يذهب من يشبهونك (اختياري)';

  @override
  String get similarTooltip => 'اقتراحات ممن يشبهونني';

  @override
  String soloMenuPrice(String price) {
    return 'قائمة لشخص واحد نحو $price';
  }

  @override
  String get myTitle => 'سجلّي للأكل المنفرد';

  @override
  String get points => 'النقاط';

  @override
  String get ratings => 'التقييمات';

  @override
  String get visits => 'الزيارات';

  @override
  String get badge => 'الشارة';

  @override
  String get notYet => 'لا شيء';

  @override
  String get pointsNote => '100p لأول تقييم لكل مطعم، وشارات ومكافآت عند 5 · 20 · 50 تقييمًا.';

  @override
  String get favorites => 'أماكني المفضلة (👍 فأكثر)';

  @override
  String get favoritesEmpty => 'لا شيء بعد. امنح 👍 لمطعم زرته وسيظهر هنا.';

  @override
  String get notAgain => 'لن أعود';

  @override
  String get visitsHeader => 'الزيارات (تلقائيًا عبر GPS)';

  @override
  String get visitsNote => 'تُسجَّل أقرب المطاعم أثناء فتح التطبيق. مكان خاطئ؟ اضغط ✕ — ويُحذف من الخادم أيضًا.';

  @override
  String get auto => 'تلقائي';

  @override
  String get manual => 'يدوي';

  @override
  String get areYouOwner => 'هل أنت صاحب مطعم؟';

  @override
  String get ownerArea => 'صفحة المالك';

  @override
  String get adRequest => 'طلب إعلان';

  @override
  String get registerTitle => 'سجّل مطعمي';

  @override
  String get myRegistrations => 'طلباتي';

  @override
  String get promise3 => 'وعود الأكل المنفرد الثلاثة';

  @override
  String get promise3Body => '① نرحّب بمن يأتي وحده في أي مقعد ② وجبة كاملة لشخص واحد (مع ذكر أي اختلاف مسبقًا) ③ بلا إحراج';

  @override
  String get storeName => 'اسم المطعم';

  @override
  String get phoneOptional => 'الهاتف (اختياري)';

  @override
  String get kind => 'النوع';

  @override
  String get cuisinesMulti => 'المطبخ (يمكن اختيار أكثر من واحد)';

  @override
  String get drinksMulti => 'المشروبات (يمكن اختيار أكثر من واحد)';

  @override
  String get seatQuestion => 'المقاعد — هل قد تطلبون من الزبون المنفرد مشاركة طاولة وقت الزحام؟';

  @override
  String get shareNoteHint => 'متى وأي طاولات (مثلًا: غداء أيام الأسبوع، طاولات 4 أشخاص)';

  @override
  String get soloNoteHint => 'ما الذي يتغير في طلب الشخص الواحد (مثلًا: 4 أطباق جانبية ← 3). اتركه فارغًا إن لم يتغير شيء';

  @override
  String get bizDocRequired => 'صورة شهادة تسجيل النشاط التجاري (مطلوبة)';

  @override
  String get bizDocNote => 'تُرفع الصورة إلى خادمنا وتُقرأ تلقائيًا (رقم التسجيل والاسم التجاري واسم المالك) ثم تُطابق مع بيانات مصلحة الضرائب الوطنية. تُحفظ بشكل خاص وتُستخدم لهذا التحقق فقط، وتُحذف عند حذف حسابك.';

  @override
  String get bizDocUpload => 'رفع الشهادة';

  @override
  String get menuPhotosOptional => 'صور قائمة الطعام (اختياري، عدة صور)';

  @override
  String get menuPhotosNote => 'نقرأ الأطباق والأسعار لـ«قائمة لشخص واحد» وللاقتراحات.';

  @override
  String get submitRegister => 'إرسال الطلب';

  @override
  String get registering => 'جارٍ الرفع…';

  @override
  String get registerFree => 'التسجيل مجاني. وعندما يجمع المطعم عددًا معينًا من التقييمات قد نفرض رسومًا، وسنخبرك بذلك مسبقًا.';

  @override
  String get needNameAndDoc => 'اسم المطعم وصورة شهادة النشاط التجاري مطلوبان';

  @override
  String get accepted => 'تم الاستلام';

  @override
  String get acceptedBody => 'نتحقق من الشهادة، وعادةً يظهر المطعم على الخريطة خلال دقائق. تجد النتيجة في «طلباتي» أدناه.';

  @override
  String registerFailed(String error) {
    return 'تعذّر الإرسال: $error';
  }

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get fromGallery => 'اختيار من المعرض';

  @override
  String get regApproved => 'تمت الموافقة · على الخريطة';

  @override
  String regRejected(String reason) {
    return 'مرفوض · $reason';
  }

  @override
  String get regError => 'قيد التحقق (إعادة المحاولة بعد خطأ)';

  @override
  String get regPending => 'قيد التحقق · عادةً خلال دقائق';

  @override
  String get adTitle => 'طلب إعلان';

  @override
  String get adWhich => 'أي إعلان تريد؟';

  @override
  String get adPlanTopLocal => 'ظهور مشترك في الحي';

  @override
  String get adPlanTopLocalDesc => 'تتناوب 5–10 مطاعم من الحي نفسه في أعلى «ماذا آكل؟» ونتائج البحث. الأرخص.';

  @override
  String get adPlanTopSolo => 'ظهور حصري';

  @override
  String get adPlanTopSoloDesc => 'مطعمك وحده في أعلى البحث و«لك» مع وسم «مموّل».';

  @override
  String get adPlanCoupon => 'قسيمة خصم';

  @override
  String get adPlanCouponDesc => 'قسيمة في صفحة مطعمك يحصل عليها الزبائن بنقاط المراجعات.';

  @override
  String get adPlanInsta => 'إعلانات Instagram محلية';

  @override
  String get adPlanInstaDesc => 'ننشئ لك حملة Instagram موجّهة لمنطقتك وندير تشغيلها.';

  @override
  String get period => 'المدة';

  @override
  String get contact => 'وسيلة التواصل (هاتف أو بريد إلكتروني)';

  @override
  String get noteOptional => 'ملاحظة (اختياري)';

  @override
  String get submit => 'إرسال';

  @override
  String get sending => 'جارٍ الإرسال…';

  @override
  String get adNote => 'تحمل المطاعم المموّلة وسم «مموّل» ولا تُخلط بتقييمات الزبائن أو ترتيب الاعتماد. نخبرك بالسعر عند التواصل.';

  @override
  String get adAccepted => 'تم إرسال الطلب';

  @override
  String get adAcceptedBody => 'سنتواصل معك خلال يوم لتحديد السعر وتاريخ البدء، ونشرح الدفع حينها.';

  @override
  String get adNeedNameContact => 'أدخل اسم المطعم ووسيلة التواصل';

  @override
  String adFailed(String error) {
    return 'تعذّر الإرسال: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'معتمد · $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'علامة شريكة · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind مناسب';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind مرشّح';
  }

  @override
  String get myLocation => 'موقعي';

  @override
  String get locationDenied => 'إذن الموقع متوقف، لذا لا يمكننا تحديد مكانك. فعّله من الإعدادات.';

  @override
  String get locationOff => 'خدمات الموقع متوقفة. شغّلها من الإعدادات.';

  @override
  String get locationFailed => 'تعذّر تحديد موقعك. حاول مجددًا بعد قليل.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get findNearby => 'ابحث عن أماكن قريبة';

  @override
  String get noStoresHint => 'حرّك الخريطة أو قلّل الفلاتر.';

  @override
  String get deleteMyData => 'حذف كل سجلاتي';

  @override
  String get deleteMyDataBody => 'ستُحذف تقييماتك وزياراتك ونقاطك وجنسك وفئتك العمرية من خادمنا ولا يمكن استعادتها.';

  @override
  String get deleteMyDataDone => 'تم حذف كل سجلاتك.';

  @override
  String get loadFailed => 'تعذّر التحميل. تحقّق من اتصالك.';

  @override
  String get ownerSignIn => 'دخول أصحاب المطاعم';

  @override
  String get ownerGate => 'سجّل الدخول لتسجيل مطعمك وإدارته. التسجيل مجاني.';

  @override
  String get agreeTerms => 'أوافق على شروط الاستخدام وسياسة الخصوصية';

  @override
  String get needAgree => 'يرجى الموافقة على الشروط وسياسة الخصوصية.';

  @override
  String get soloMainLegend => '👍 = طبق رئيسي مناسب لشخص واحد';

  @override
  String get noRatingsHint => 'لا تقييمات بعد. إن كنت زرته فاترك أول تقييم.';

  @override
  String get navDefault => 'الخرائط';

  @override
  String get tooMany => 'طلبات كثيرة جدًا. حاول مرة أخرى لاحقًا.';

  @override
  String get tierCertified => 'معتمد';

  @override
  String get tierPartner => 'علامة شريكة';

  @override
  String get tierFranchise => 'مناسب';

  @override
  String get tierCandidate => 'مرشّح';

  @override
  String get kindHonbap => 'أكل منفرد';

  @override
  String get kindHonsul => 'شراب منفرد';

  @override
  String get kindBoth => 'أكل وشراب';

  @override
  String get cuisineKorean => 'كوري';

  @override
  String get cuisineChinese => 'صيني';

  @override
  String get cuisineJapanese => 'ياباني';

  @override
  String get cuisineWestern => 'غربي';

  @override
  String get cuisineSnack => 'وجبات شارع كورية';

  @override
  String get cuisineMeat => 'لحوم ومشاوي';

  @override
  String get cuisineChicken => 'دجاج';

  @override
  String get cuisineBurgerPizza => 'برغر وبيتزا';

  @override
  String get cuisineAsian => 'آسيوي';

  @override
  String get cuisineCafe => 'مقهى وحلويات';

  @override
  String get cuisineBar => 'حانة';

  @override
  String get drinkSoju => 'سوجو';

  @override
  String get drinkBeer => 'بيرة';

  @override
  String get drinkMakgeolli => 'ماكولي';

  @override
  String get drinkWine => 'نبيذ';

  @override
  String get drinkWhisky => 'ويسكي';

  @override
  String get drinkSake => 'ساكي';

  @override
  String get drinkCocktail => 'كوكتيل';

  @override
  String get reportNoSolo => 'غير مناسب للمنفرد';

  @override
  String get reportClosed => 'أُغلق';

  @override
  String get reportMoved => 'انتقل';

  @override
  String get reportOther => 'أخرى';

  @override
  String get shareNever => 'لا مشاركة للطاولات';

  @override
  String get shareBusyHours => 'مشاركة الطاولة وقت الزحام فقط';

  @override
  String get shareSometimes => 'قد تُطلب مشاركة الطاولة';

  @override
  String get rateTwoDown => 'لن أعود';

  @override
  String get rateOneDown => 'فقط إن كنت جائعًا ولا بديل';

  @override
  String get rateOneUp => 'سأصبح زبونًا دائمًا';

  @override
  String get rateTwoUp => 'سأُحضر صديقًا. أماكن كهذه يجب أن تبقى';

  @override
  String get rateTwoDownShort => 'لن أعود';

  @override
  String get rateOneDownShort => 'إن لم يوجد بديل';

  @override
  String get rateOneUpShort => 'زبون دائم';

  @override
  String get rateTwoUpShort => 'مع صديق';

  @override
  String get genderF => 'نساء';

  @override
  String get genderM => 'رجال';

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
