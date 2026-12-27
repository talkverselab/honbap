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
  String get onboardTitle => 'أماكن ترحّب فقط بمن يأتي بمفرده';

  @override
  String get onboardSub =>
      'المطاعم المعتمدة تعهّدت بهذه الأمور الثلاثة. أما البقية فهي مرشّحة تبدو مناسبة للأكل بمفردك.';

  @override
  String get principleSeatTitle => 'أي مقعد';

  @override
  String get principleSeatBody =>
      'يمكن لمن يأتي بمفرده الجلوس إلى طاولة لشخصين أو أربعة إن كانت شاغرة. والمطاعم التي قد تطلب مشاركة الطاولة تُعلن ذلك مسبقًا.';

  @override
  String get principleMealTitle => 'حصة فردية كاملة';

  @override
  String get principleMealBody =>
      'الطلب لشخص واحد مرحّب به. والمطاعم التي تقدّم أطباقًا جانبية أقل تُعلن ذلك مسبقًا.';

  @override
  String get principleRespectTitle => 'بلا ضغط';

  @override
  String get principleRespectBody => 'لن يستعجلك أحد ولن يطلب منك تغيير مكانك.';

  @override
  String get onboardLocation =>
      'اسمح بالوصول إلى الموقع لتحصل على اقتراحات قريبة. أثناء فتح التطبيق، إذا بقيت أكثر من 10 دقائق قرب مطعم يُسجَّل «زرته» — ويمكنك حذف أي زيارة من سجلّي.';

  @override
  String get start => 'ابدأ';

  @override
  String get roleTitle => 'كيف ستستخدم التطبيق؟';

  @override
  String get roleCustomer => 'أنا زبون';

  @override
  String get roleCustomerBody =>
      'بلا تسجيل. تُحفظ التقييمات والزيارات على خادمنا بمعرّف جهاز مجهول، ويمكنك حذفها كلها من سجلّي.';

  @override
  String get roleOwner => 'دخول أصحاب المطاعم';

  @override
  String get roleOwnerBody =>
      'سجّل مطعمك بالرخصة التجارية وأدِر قائمة الطعام ورموز QR.';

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
  String get ownerTerms =>
      'بإنشاء الحساب توافق على التحقق من بيانات نشاطك التجاري لدى مصلحة الضرائب الوطنية الكورية.';

  @override
  String get ownerHomeTitle => 'المالك';

  @override
  String get howItWorks =>
      'سجّل مطعمك (مجانًا) ← يُتحقّق من شهادة النشاط تلقائيًا ← بعد الموافقة يظهر على الخريطة كمطعم «معتمد لمن يأكل بمفرده».';

  @override
  String get myStores => 'مطاعمي';

  @override
  String get noStores =>
      'لا توجد مطاعم بعد. ارفع صورة الرخصة التجارية وستظهر على الخريطة خلال دقائق.';

  @override
  String get registerStore => 'تسجيل مطعم';

  @override
  String get free => 'مجاني';

  @override
  String get sponsorBuy => 'شراء مكان مموّل';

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
  String get orderPending => 'قيد الانتظار';

  @override
  String get orderFailed => 'فشل';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountBody =>
      'سيُحذف بريدك الإلكتروني وكلمة المرور والاسم ورقم الهاتف وطلبات التسجيل (بما فيها صور الشهادة وقائمة الطعام) وطلبات الإعلان فورًا ولا يمكن استعادتها. تبقى المطاعم المعتمدة على الخريطة لكنها لن ترتبط بهذا الحساب بعد الآن. تُحفظ سجلات الدفع للمدة التي يفرضها القانون.';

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
  String get adInquiry => 'استفسار عن القسائم وإعلانات Instagram';

  @override
  String loggedInAs(String email) {
    return 'مسجّل الدخول باسم $email';
  }

  @override
  String get payTitle => 'مكان مموّل';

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
    return '$price/شهريًا';
  }

  @override
  String total(String amount) {
    return 'الإجمالي $amount';
  }

  @override
  String get payNow => 'ادفع';

  @override
  String get payOpening =>
      'فُتحت صفحة الدفع في المتصفح. عُد إلى هنا عند الانتهاء.';

  @override
  String get payWaiting => 'بانتظار الدفع…';

  @override
  String get payDone => 'تم الدفع. مكانك المموّل فعّال الآن.';

  @override
  String payFailed(String reason) {
    return 'فشل الدفع: $reason';
  }

  @override
  String get payNeedStore => 'سجّل مطعمًا واحصل على الموافقة أولًا.';

  @override
  String get payTestNote => 'وضع دفع تجريبي — لا يوجد خصم فعلي.';

  @override
  String get priceOnRequest => 'عند الطلب';

  @override
  String get sponsorExplain =>
      'تظهر المطاعم المموّلة أولًا في البحث وفي اقتراحات «لك»، ودائمًا بعلامة «مموّل». ولا تُخلط أبدًا بتقييمات الزبائن.';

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
    return 'لا نتائج لـ «$q»';
  }

  @override
  String get filterHonbap => 'أكل بمفردك';

  @override
  String get filterHonsul => 'شرب بمفردك';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get registerMyStore => 'تسجيل مطعمي';

  @override
  String get sponsored => 'مموّل';

  @override
  String get visitedBefore => 'زرته';

  @override
  String menuMatch(String menu) {
    return 'القائمة: $menu';
  }

  @override
  String get mapNeedsKey =>
      'أضف Client ID لخرائط Naver لتظهر الخريطة هنا.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'تعهّد الزبون الفردي';

  @override
  String get soloMenu => 'قائمة لشخص واحد';

  @override
  String get approx => 'حوالي ';

  @override
  String get estimateNote =>
      'الأسعار المعلّمة بـ «حوالي» تقديرية ولم يؤكّدها المطعم بعد. قد تختلف الأسعار الفعلية.';

  @override
  String get ourRatings => 'تقييمات الزبائن';

  @override
  String get naverReviews => 'مراجعات Naver';

  @override
  String get directions => 'الاتجاهات';

  @override
  String get didYouVisit => 'هل زرته؟';

  @override
  String get myRating => 'تقييمي (انقر للتغيير)';

  @override
  String get markVisited => 'تسجيل كزيارة';

  @override
  String get markedVisited => 'سُجّلت الزيارة (انقر للإزالة)';

  @override
  String get visitedSaved => 'حُفظت كزيارة';

  @override
  String get visitedRemoved => 'أُزيلت الزيارة';

  @override
  String get reportButton => 'غير مناسب لشخص واحد أو مغلق';

  @override
  String get reportWhat => 'ما المشكلة؟';

  @override
  String reportDone(String reason, int n) {
    return 'تم الإبلاغ ($reason، $n حتى الآن). سنتحقّق ونحدّث المعلومات.';
  }

  @override
  String get preCertCandidate =>
      'غير معتمد بعد. يظهر كمرشّح لأن الناس يبحثون عنه بعبارة «الأكل بمفردك». أخبرنا أدناه إن لم يكن كذلك.';

  @override
  String get preCertFranchise =>
      'غير معتمد بعد، لكن الأكل بمفردك أمر شائع هنا.';

  @override
  String get seat => 'المقعد';

  @override
  String get seatPromise => 'اجلس أينما شئت';

  @override
  String get meal => 'الوجبة';

  @override
  String get mealPromise => 'حصة فردية كاملة';

  @override
  String get sameForSolo => 'الطلب الفردي يُقدَّم بالطريقة نفسها';

  @override
  String get service => 'الخدمة';

  @override
  String get servicePromise => 'بلا ضغط';

  @override
  String headsUp(Object note) {
    return 'تنبيه: $note';
  }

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
  String get tapOnce => 'نقرة واحدة فقط. أول تقييم يمنحك 100p.';

  @override
  String get later => 'لاحقًا';

  @override
  String get recTitle => 'أين ستأكل بمفردك اليوم؟';

  @override
  String get recSub =>
      'ضمن 3 كم نأخذ في الحسبان نطاق أسعارك المعتاد والمسافة والتقييمات والأماكن التي زرتها.';

  @override
  String get surpriseButton => 'فاجئني';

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
  String get profileTitle => 'شاهد أين يذهب أشخاص مثلك (اختياري)';

  @override
  String get similarTooltip => 'اقتراحات من أشخاص مثلي';

  @override
  String soloMenuPrice(String price) {
    return 'قائمة لشخص واحد حوالي $price';
  }

  @override
  String get myTitle => 'سجلّ أكلي بمفردي';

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
  String get pointsNote =>
      '100p لأول تقييم لكل مطعم، وشارات ومكافآت عند 5 · 20 · 50 تقييمًا.';

  @override
  String get favorites => 'أماكني المفضّلة (👍 فأعلى)';

  @override
  String get favoritesEmpty => 'لا شيء بعد. امنح 👍 لمطعم زرته وسيظهر هنا.';

  @override
  String get notAgain => 'لن أعود';

  @override
  String get visitsHeader => 'الزيارات (تلقائيًا عبر GPS)';

  @override
  String get visitsNote =>
      'تُسجَّل أثناء فتح التطبيق بحسب أقرب مطعم. المكان خاطئ؟ انقر ✕ — ويُحذف من الخادم أيضًا.';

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
  String get registerTitle => 'تسجيل مطعمي';

  @override
  String get myRegistrations => 'طلباتي';

  @override
  String get promise3 => 'التعهّدات الثلاثة للزبون الفردي';

  @override
  String get promise3Body =>
      '① مرحبًا بمن يأتي بمفرده في أي مقعد ② حصة فردية كاملة (مع الإعلان مسبقًا عن أي اختلاف) ③ بلا ضغط';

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
  String get seatQuestion =>
      'المقاعد — هل قد تطلب ممن يأتي بمفرده مشاركة طاولة وقت الازدحام؟';

  @override
  String get shareNoteHint =>
      'متى وأي طاولات (مثلًا: غداء أيام الأسبوع، طاولات لأربعة)';

  @override
  String get soloNoteHint =>
      'ما الذي يتغيّر في الطلب الفردي (مثلًا: 4 أطباق جانبية ← 3). اتركه فارغًا إن لم يتغيّر شيء';

  @override
  String get bizDocRequired => 'صورة الرخصة التجارية (مطلوبة)';

  @override
  String get bizDocNote =>
      'تُرفع الصورة وتُقرأ تلقائيًا على خادمنا (رقم التسجيل، الاسم، المالك)، ثم تُطابق مع بيانات مصلحة الضرائب الوطنية الكورية. تُحفظ بشكل خاص وتُستخدم لهذا التحقق فقط، وتُحذف عند حذف حسابك.';

  @override
  String get bizDocUpload => 'رفع الرخصة التجارية';

  @override
  String get menuPhotosOptional => 'صور قائمة الطعام (اختياري، عدة صور)';

  @override
  String get menuPhotosNote =>
      'نقرأ أسماء الأطباق وأسعارها من أجل «قائمة لشخص واحد» والاقتراحات.';

  @override
  String get submitRegister => 'إرسال';

  @override
  String get registering => 'جارٍ الرفع…';

  @override
  String get registerFree =>
      'التسجيل مجاني. عندما يجمع المطعم عددًا معيّنًا من التقييمات قد نفرض رسومًا — وسنخبرك مسبقًا.';

  @override
  String get needNameAndDoc => 'اسم المطعم وصورة الرخصة التجارية مطلوبان';

  @override
  String get accepted => 'تم الاستلام';

  @override
  String get acceptedBody =>
      'نتحقّق من الرخصة التجارية وعادةً يظهر المطعم خلال دقائق. اطّلع على النتيجة أدناه في «طلباتي».';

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
  String get regError => 'جارٍ التحقق (إعادة محاولة بعد خطأ)';

  @override
  String get regPending => 'جارٍ التحقق · يكتمل عادةً خلال دقائق';

  @override
  String get adTitle => 'طلب إعلان';

  @override
  String get adWhich => 'أي إعلان تريد؟';

  @override
  String get adPlanTopLocal => 'مكان مموّل للحي';

  @override
  String get adPlanTopLocalDesc =>
      'تتناوب 5–10 مطاعم قريبة على أعلى «ماذا آكل؟» والبحث. الخيار الأرخص.';

  @override
  String get adPlanTopSolo => 'مكان مموّل حصري';

  @override
  String get adPlanTopSoloDesc =>
      'مطعمك وحده في أعلى البحث واقتراحات «لك»، بعلامة «مموّل».';

  @override
  String get adPlanCoupon => 'قسيمة خصم';

  @override
  String get adPlanCouponDesc =>
      'قسيمة في صفحة مطعمك يستبدلها الزبائن بنقاط المراجعات.';

  @override
  String get adPlanInsta => 'إعلانات Instagram محلية';

  @override
  String get adPlanInstaDesc =>
      'نصمّم لك حملة Instagram موجّهة جغرافيًا ونديرها.';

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
  String get adNote =>
      'تُعلَّم المطاعم المموّلة بـ «مموّل» ولا تُخلط أبدًا بتقييمات الزبائن أو ترتيب الاعتماد. سنخبرك بالسعر عند الاتصال.';

  @override
  String get adAccepted => 'تم إرسال الطلب';

  @override
  String get adAcceptedBody =>
      'سنتواصل معك خلال يوم لتحديد السعر وتاريخ البدء، ونشرح لك طريقة الدفع حينها.';

  @override
  String get adNeedNameContact => 'يرجى إدخال اسم المطعم ووسيلة تواصل';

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
    return 'مناسب للفرد';
  }

  @override
  String badgeCandidate(String kind) {
    return 'غير موثّق';
  }

  @override
  String get myLocation => 'موقعي';

  @override
  String get locationDenied =>
      'إذن الموقع مُعطَّل، لذا لا يمكننا تحديد مكانك. فعّله من الإعدادات.';

  @override
  String get locationOff => 'خدمات الموقع مُعطَّلة. فعّلها من الإعدادات.';

  @override
  String get locationFailed => 'تعذّر تحديد موقعك. حاول مرة أخرى بعد قليل.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get findNearby => 'ابحث عن أماكن قريبة';

  @override
  String get noStoresHint => 'جرّب تحريك الخريطة أو تقليل عوامل التصفية.';

  @override
  String get deleteMyData => 'حذف كل سجلاتي';

  @override
  String get deleteMyDataBody =>
      'ستُحذف تقييماتك وزياراتك ونقاطك وجنسك وفئتك العمرية من خادمنا ولا يمكن استعادتها.';

  @override
  String get deleteMyDataDone => 'تم حذف جميع سجلاتك.';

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
  String get noRatingsHint =>
      'لا تقييمات بعد. إن كنت قد زرته، فاترك أول تقييم.';

  @override
  String get navDefault => 'الخرائط';

  @override
  String get tooMany => 'طلبات كثيرة جدًا. حاول لاحقًا.';

  @override
  String get reachWalk => 'مشيًا';

  @override
  String reachCar(int n) {
    return '$n دقيقة بالسيارة';
  }

  @override
  String get reachCarHour => 'ساعة بالسيارة';

  @override
  String etaCar(int n) {
    return '~$n دقيقة بالسيارة';
  }

  @override
  String etaWalk(int n) {
    return '~$n دقيقة مشيًا';
  }

  @override
  String get navTransit => 'المواصلات والمشي';

  @override
  String get navCar => 'بالسيارة (ملاحة)';

  @override
  String get partnerRequest => 'طلب شراكة';

  @override
  String get partnerTitle => 'طلب شراكة';

  @override
  String get partnerIntro =>
      'المطاعم التي تتعهّد بالمبادئ الثلاثة تحصل على علامة «معتمد لمن يأكل بمفرده» وملصق للباب. الخدمة مجانية حاليًا. المستند الوحيد المطلوب صورة شهادة تسجيل النشاط التجاري، ومنها نقرأ اسم المطعم وعنوانه.';

  @override
  String get partnerP1 =>
      'المقاعد — يمكن لمن يأتي بمفرده الجلوس في أي مقعد شاغر. وإن كنا قد نطلب مشاركة طاولة، نُعلن ذلك مسبقًا.';

  @override
  String get partnerP2 =>
      'الحصص — نقبل الطلب لشخص واحد. وأي اختلاف مذكور في قائمة الطعام وفي التطبيق.';

  @override
  String get partnerP3 => 'الخدمة — بلا ضغط ولا استعجال، والترحيب نفسه للجميع.';

  @override
  String get partnerPhone => 'الهاتف';

  @override
  String get partnerContact => 'اسم المسؤول';

  @override
  String get partnerNote => 'ملاحظة (اختياري)';

  @override
  String get partnerSubmit => 'إرسال الطلب';

  @override
  String get partnerNeedAgree => 'يرجى الموافقة على المبادئ الثلاثة كلها.';

  @override
  String partnerDone(String no) {
    return 'رقم الطلب $no\nسيراجعه فريقنا ويوافق عليه. اذكر هذا الرقم عند التواصل معنا.';
  }

  @override
  String get partnersHeader => 'طلبات الشراكة';

  @override
  String get partnerPending => 'قيد المراجعة';

  @override
  String get partnerApproved => 'تمت الموافقة';

  @override
  String partnerRejected(String reason) {
    return 'معلّق: $reason';
  }

  @override
  String get partnerFailed => 'تعذّر إرسال الطلب. حاول مرة أخرى بعد قليل.';

  @override
  String get partnerBizDoc => 'شهادة تسجيل النشاط التجاري';

  @override
  String get partnerBizHint => 'صوّرها من الأمام مباشرةً ليكون النص واضحًا.';

  @override
  String get partnerNeedDoc => 'يرجى إضافة صورة الشهادة ورقم هاتف.';

  @override
  String get qrLink => 'ربط ملصقات QR';

  @override
  String get qrIntro =>
      'ألصق الملصق ثم امسحه هنا لربطه بهذا المطعم. لملصقات الطاولات اختر الرقم أولًا؛ ويزيد بواحد بعد كل مسح.';

  @override
  String get qrDoor => 'الباب';

  @override
  String get qrTable => 'طاولة';

  @override
  String get qrCodeHint =>
      'رمز الملصق المكوّن من 6 خانات (إن لم تعمل الكاميرا)';

  @override
  String get qrLinkManual => 'ربط بالرمز';

  @override
  String get qrNone => 'لا توجد ملصقات مربوطة بعد.';

  @override
  String get qrFail => 'تعذّر الربط. تحقّق من رمز الملصق.';

  @override
  String qrLinked(String where, String code) {
    return 'تم الربط بـ $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'طاولة $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n مسح · $m خلال 30 يومًا';
  }

  @override
  String get travelerMode => 'وضع المسافر';

  @override
  String get travelerHint =>
      'الأطباق المحلية الشهيرة أولًا، ثم الأطباق الكورية الأكثر ظهورًا في مدوّنات الطعام.';

  @override
  String get googleReviews => 'مراجعات خرائط Google';

  @override
  String get countryLabel => 'من أين أنت؟ (اختياري)';

  @override
  String get ratingsByCountry => 'التقييمات حسب الجنسية';

  @override
  String dishFind(String name) {
    return 'ابحث عن أماكن تقدّم $name';
  }

  @override
  String get dishKnownFor => 'يشتهر بـ';

  @override
  String get dishKoreanName => 'الاسم الكوري';

  @override
  String get dishGuess =>
      'تقدير مبني على اسم المطعم وفئته، لذا قد تختلف القائمة الفعلية.';

  @override
  String get partnerStoreName => 'اسم المطعم';

  @override
  String get partnerBizLater =>
      'لا تحتاج إلى السجل التجاري الآن، يمكنك رفعه لاحقًا.';

  @override
  String get partnerNeedName => 'يرجى إدخال اسم المطعم ورقم الهاتف.';

  @override
  String get partnerAddBiz => 'رفع السجل التجاري';

  @override
  String get partnerAddMenu => 'رفع صور القائمة';

  @override
  String get partnerAttached => 'تم الرفع.';

  @override
  String get closedNow => 'مغلق الآن';

  @override
  String get openOnly => 'عرض الأماكن المفتوحة فقط';

  @override
  String showClosed(int n) {
    return 'عرض $n أماكن مغلقة أيضًا';
  }

  @override
  String continueWith(String name) {
    return 'المتابعة عبر $name';
  }

  @override
  String get orEmail => 'أو استخدم البريد الإلكتروني';

  @override
  String get socialAgree =>
      'بالمتابعة فإنك توافق على شروط الاستخدام وسياسة الخصوصية.';

  @override
  String get loginCancelled => 'تم إلغاء تسجيل الدخول.';

  @override
  String get viewAsGuest => 'شاهد ما يراه الزبائن';

  @override
  String get ownerAlsoGuest =>
      'حساب صاحب المطعم يعمل أيضًا كحساب زبون، فتصفح تبويبات البحث والاقتراحات وسجلي كأي زبون.';

  @override
  String get menuManage => 'القائمة والترجمة';

  @override
  String get menuIntro =>
      'أضف أطباقك وأسعارها. نبحث عن كل اسم في قاموس الطعام ونعرضه للضيوف بـ 30 لغة.';

  @override
  String get menuAdd => 'إضافة صنف';

  @override
  String get menuEdit => 'تعديل الصنف';

  @override
  String get menuName => 'الاسم (بالكورية)';

  @override
  String get menuPrice => 'السعر (وون)';

  @override
  String get menuEnName => 'الاسم بالإنجليزية (اختياري)';

  @override
  String get menuEnHint =>
      'املأ هذا الحقل إذا كانت الترجمة خاطئة أو غير موجودة.';

  @override
  String get menuSolo => 'يصلح لشخص واحد';

  @override
  String get menuSide => 'طبق جانبي أو مشروب';

  @override
  String get menuSave => 'حفظ وترجمة';

  @override
  String get menuSaved => 'تم الحفظ.';

  @override
  String get menuUnsaved => 'لديك تغييرات لم تُحفظ بعد.';

  @override
  String get menuEmpty => 'لا توجد أصناف بعد. أضف طبقك الأول.';

  @override
  String get menuPreviewLang => 'لغة المعاينة';

  @override
  String get menuHowDict => 'القاموس';

  @override
  String get menuHowPart => 'يُرجى التحقق';

  @override
  String get menuHowOwner => 'صياغتك';

  @override
  String get menuHowRoman => 'النطق فقط';

  @override
  String get menuHowHelp =>
      'الأصناف التي عليها «يُرجى التحقق» أو «النطق فقط» لم يُعثر عليها بدقة في القاموس. اضغط على الصنف وأضف اسمًا بالإنجليزية.';

  @override
  String get menuOpenGuest => 'قائمة الضيوف';

  @override
  String get menuOpenPrint => 'طباعة القائمة (PDF)';

  @override
  String get menuNeedQr => 'أنشئ QR أولًا، فالقائمة تُفتح من رابطه.';

  @override
  String get menuBadInput => 'أدخل الاسم والسعر.';

  @override
  String menuSaveFail(String reason) {
    return 'تعذّر الحفظ. $reason';
  }

  @override
  String get menuDelete => 'حذف';

  @override
  String get menuDone => 'تم';

  @override
  String get qrMake => 'إنشاء QR';

  @override
  String get qrMakeIntro =>
      'أنشئ QR للباب أو لكل طاولة واطبعه بنفسك. يمسحه الضيوف لقراءة قائمتك بلغتهم.';

  @override
  String qrMakeButton(String where) {
    return 'إنشاء QR لـ $where';
  }

  @override
  String get qrMadeNone => 'لا يوجد QR بعد.';

  @override
  String get qrOpenImage => 'فتح صورة QR';

  @override
  String get qrCopy => 'نسخ الرابط';

  @override
  String get qrCopied => 'تم النسخ.';

  @override
  String get qrMakeFail => 'تعذّر إنشاء QR. حاول مرة أخرى.';
}
