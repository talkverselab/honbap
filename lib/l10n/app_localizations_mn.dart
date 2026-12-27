// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Хайх';

  @override
  String get tabRecommend => 'Танд';

  @override
  String get tabMy => 'Миний тэмдэглэл';

  @override
  String get tabOwner => 'Эзэмшигч';

  @override
  String get language => 'Хэл';

  @override
  String get langSystem => 'Төхөөрөмжийн хэл';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Цуцлах';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Хаах';

  @override
  String get retry => 'Дахин оролдох';

  @override
  String get onboardTitle => 'Ганцаараа ирэхэд таатай газрууд л';

  @override
  String get onboardSub =>
      'Баталгаажсан газрууд эдгээр гурван зүйлийг амласан. Бусад нь ганцаараа хооллоход тохиромжтой харагдах нэр дэвшигчид юм.';

  @override
  String get principleSeatTitle => 'Ямар ч суудал';

  @override
  String get principleSeatBody =>
      'Ганцаараа ирсэн зочин сул байвал 2 эсвэл 4 хүний ширээнд сууж болно. Ширээ хуваалцахыг хүсэж магадгүй газрууд үүнийг урьдчилан хэлдэг.';

  @override
  String get principleMealTitle => 'Бүрэн нэг хүний порц';

  @override
  String get principleMealBody =>
      'Нэг хүний захиалга авна. Хачир цөөн өгдөг газрууд үүнийг урьдчилан хэлдэг.';

  @override
  String get principleRespectTitle => 'Шахалтгүй';

  @override
  String get principleRespectBody =>
      'Хэн ч таныг яаруулахгүй, суудлаа солихыг хүсэхгүй.';

  @override
  String get onboardLocation =>
      'Ойролцоох санал авахын тулд байршлыг зөвшөөрнө үү. Апп нээлттэй үед газрын ойролцоо 10+ минут байвал \"очсон\" гэж тэмдэглэнэ — дурын бичлэгийг Миний тэмдэглэлээс устгаж болно.';

  @override
  String get start => 'Эхлэх';

  @override
  String get roleTitle => 'Аппыг хэрхэн ашиглах вэ?';

  @override
  String get roleCustomer => 'Би зочин';

  @override
  String get roleCustomerBody =>
      'Бүртгүүлэх шаардлагагүй. Үнэлгээ, очсон газрууд манай серверт нэргүй төхөөрөмжийн ID-гаар хадгалагдах бөгөөд Миний тэмдэглэлээс бүгдийг устгаж болно.';

  @override
  String get roleOwner => 'Газрын эзэмшигчээр нэвтрэх';

  @override
  String get roleOwnerBody =>
      'Газраа бизнесийн гэрчилгээгээр бүртгүүлж, ивээн тэтгэх байрлал худалдаж аваарай.';

  @override
  String get ownerLoginTitle => 'Эзэмшигчээр нэвтрэх';

  @override
  String get ownerSignupTitle => 'Эзэмшигчээр бүртгүүлэх';

  @override
  String get email => 'Имэйл';

  @override
  String get password => 'Нууц үг';

  @override
  String get passwordHint => '8-аас дээш тэмдэгт';

  @override
  String get ownerName => 'Нэр эсвэл газрын нэр';

  @override
  String get phone => 'Утас';

  @override
  String get signIn => 'Нэвтрэх';

  @override
  String get signUp => 'Бүртгүүлэх';

  @override
  String get switchToSignup => 'Бүртгэлгүй · Бүртгүүлэх';

  @override
  String get switchToLogin => 'Бүртгэлтэй · Нэвтрэх';

  @override
  String get loginFailed => 'Имэйл эсвэл нууц үг буруу байна';

  @override
  String get emailExists => 'Энэ имэйл аль хэдийн бүртгэгдсэн байна';

  @override
  String authFailed(String error) {
    return 'Нэвтэрч чадсангүй: $error';
  }

  @override
  String get ownerTerms =>
      'Бүртгүүлснээр та бизнесийн мэдээллээ Солонгосын Үндэсний татварын албаар шалгуулахыг зөвшөөрч байна.';

  @override
  String get ownerHomeTitle => 'Эзэмшигч';

  @override
  String get howItWorks =>
      'Газраа бүртгүүлнэ (үнэгүй) → бизнесийн гэрчилгээ автоматаар шалгагдана → батлагдсаны дараа газрын зураг дээр ганцаараа ирэхэд тохиромжтой гэж баталгаажсан газар болж харагдана.';

  @override
  String get myStores => 'Миний газрууд';

  @override
  String get noStores =>
      'Одоогоор газар алга. Бизнесийн гэрчилгээний зургаа оруулбал хэдхэн минутад газрын зураг дээр гарна.';

  @override
  String get registerStore => 'Газар бүртгүүлэх';

  @override
  String get free => 'Үнэгүй';

  @override
  String get sponsorBuy => 'Ивээн тэтгэх байрлал авах';

  @override
  String sponsoredUntil(String date) {
    return '$date хүртэл ивээн тэтгэсэн';
  }

  @override
  String get notSponsored => 'Ивээн тэтгээгүй';

  @override
  String get registrationsHeader => 'Бүртгэлийн хүсэлтүүд';

  @override
  String get ordersHeader => 'Төлбөрүүд';

  @override
  String get orderPaid => 'Төлсөн';

  @override
  String get orderPending => 'Хүлээгдэж буй';

  @override
  String get orderFailed => 'Амжилтгүй';

  @override
  String get deleteAccount => 'Бүртгэл устгах';

  @override
  String get deleteAccountBody =>
      'Таны имэйл, нууц үг, нэр, утасны дугаар, бүртгэлийн хүсэлтүүд (бизнесийн гэрчилгээ, цэсний зураг орно) болон зарын хүсэлтүүд шууд устах бөгөөд сэргээх боломжгүй. Батлагдсан газрууд газрын зураг дээр үлдэх ч энэ бүртгэлтэй холбоогүй болно. Төлбөрийн бүртгэлийг хуульд заасан хугацаанд хадгална.';

  @override
  String get deleteAccountDone => 'Таны бүртгэл устгагдлаа.';

  @override
  String get deleteAccountFailed =>
      'Бүртгэлийг устгаж чадсангүй. Хэсэг хугацааны дараа дахин оролдоно уу.';

  @override
  String get privacyPolicy => 'Нууцлал';

  @override
  String get termsOfUse => 'Нөхцөл';

  @override
  String get support => 'Тусламж';

  @override
  String get signOut => 'Гарах';

  @override
  String get adInquiry => 'Купон ба Instagram зарын лавлагаа';

  @override
  String loggedInAs(String email) {
    return '$email хаягаар нэвтэрсэн';
  }

  @override
  String get payTitle => 'Ивээн тэтгэх байрлал';

  @override
  String get chooseStore => 'Аль газар?';

  @override
  String get chooseProduct => 'Бүтээгдэхүүн';

  @override
  String get duration => 'Хугацаа';

  @override
  String monthsN(int n) {
    return '$n сар';
  }

  @override
  String perMonth(String price) {
    return '$price/сар';
  }

  @override
  String total(String amount) {
    return 'Нийт $amount';
  }

  @override
  String get payNow => 'Төлөх';

  @override
  String get payOpening =>
      'Төлбөрийн хуудас хөтөч дээр нээгдлээ. Дуусмагц энд буцаж ирээрэй.';

  @override
  String get payWaiting => 'Төлбөр хүлээж байна…';

  @override
  String get payDone => 'Төлөгдлөө. Таны ивээн тэтгэх байрлал идэвхжлээ.';

  @override
  String payFailed(String reason) {
    return 'Төлбөр амжилтгүй: $reason';
  }

  @override
  String get payNeedStore => 'Эхлээд газраа бүртгүүлж, батлуулна уу.';

  @override
  String get payTestNote =>
      'Туршилтын төлбөрийн горим — бодит мөнгө суутгахгүй.';

  @override
  String get priceOnRequest => 'Тохиролцоно';

  @override
  String get sponsorExplain =>
      'Ивээн тэтгэсэн газрууд хайлт болон \"Танд\" санал дээр эхэнд гарч, үргэлж \"Ивээн тэтгэсэн\" гэж тэмдэглэгдэнэ. Зочдын үнэлгээтэй хэзээ ч холилдохгүй.';

  @override
  String get searchHint => 'Газар, хоол, бүс эсвэл буудал';

  @override
  String get placesHeader => 'Байршлууд';

  @override
  String get storesHeader => 'Газрууд';

  @override
  String get noStoresYet => 'Одоогоор тохирох газар алга';

  @override
  String searchNothing(String q) {
    return '\"$q\" илэрц олдсонгүй';
  }

  @override
  String get filterHonbap => 'Ганцаараа хооллох';

  @override
  String get filterHonsul => 'Ганцаараа уух';

  @override
  String get reset => 'Цэвэрлэх';

  @override
  String get registerMyStore => 'Газраа бүртгүүлэх';

  @override
  String get sponsored => 'Ивээн тэтгэсэн';

  @override
  String get visitedBefore => 'Очиж байсан';

  @override
  String menuMatch(String menu) {
    return 'Цэс: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Газрын зургийг энд харахын тулд Naver Map Client ID нэмнэ үү.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Ганц зочинд өгөх амлалт';

  @override
  String get soloMenu => 'Нэг хүний цэс';

  @override
  String get approx => 'ойролцоогоор ';

  @override
  String get estimateNote =>
      '\"ойролцоогоор\" гэсэн үнэ нь газар хараахан баталгаажуулаагүй тооцоолсон үнэ. Бодит үнэ өөр байж болно.';

  @override
  String get ourRatings => 'Зочдын үнэлгээ';

  @override
  String get naverReviews => 'Naver сэтгэгдэл';

  @override
  String get directions => 'Чиглэл';

  @override
  String get didYouVisit => 'Энд очсон уу?';

  @override
  String get myRating => 'Миний үнэлгээ (өөрчлөхийн тулд дарна уу)';

  @override
  String get markVisited => 'Очсон гэж тэмдэглэх';

  @override
  String get markedVisited => 'Очсон гэж тэмдэглэсэн (арилгахын тулд дарна уу)';

  @override
  String get visitedSaved => 'Очсон гэж хадгаллаа';

  @override
  String get visitedRemoved => 'Бичлэг устгагдлаа';

  @override
  String get reportButton => 'Ганцаараа очиход тохиромжгүй эсвэл хаагдсан';

  @override
  String get reportWhat => 'Юу буруу байсан бэ?';

  @override
  String reportDone(String reason, int n) {
    return 'Мэдээлэл илгээлээ ($reason, одоогоор $n). Шалгаад шинэчилнэ.';
  }

  @override
  String get preCertCandidate =>
      'Хараахан баталгаажаагүй. Хүмүүс \"ганцаараа хооллох\" гэж хайдаг тул нэр дэвшигчээр харуулж байна. Буруу бол доор мэдэгдээрэй.';

  @override
  String get preCertFranchise =>
      'Хараахан баталгаажаагүй ч энд ганцаараа хооллох нь түгээмэл.';

  @override
  String get seat => 'Суудал';

  @override
  String get seatPromise => 'Хаана ч суугаарай';

  @override
  String get meal => 'Хоол';

  @override
  String get mealPromise => 'Бүрэн нэг хүний порц';

  @override
  String get sameForSolo => 'Нэг хүний захиалгыг ч адилхан үйлчилнэ';

  @override
  String get service => 'Үйлчилгээ';

  @override
  String get servicePromise => 'Шахалтгүй';

  @override
  String headsUp(Object note) {
    return 'Урьдчилан анхааруулга: $note';
  }

  @override
  String get noRatingsYet => 'Үнэлгээ алга';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n үнэлгээ';
  }

  @override
  String howWasIt(String name) {
    return '$name ямар байв?';
  }

  @override
  String get tapOnce => 'Ганцхан дарна уу. Эхний үнэлгээнд 100p.';

  @override
  String get later => 'Дараа';

  @override
  String get recTitle => 'Өнөөдөр ганцаараа хаана хооллох вэ?';

  @override
  String get recSub =>
      '3 км дотор таны ердийн үнийн түвшин, зай, үнэлгээ, очсон газруудыг харгалзана.';

  @override
  String get surpriseButton => 'Гайхшруулаач';

  @override
  String get byScore => 'Оноогоор';

  @override
  String get all => 'Бүгд';

  @override
  String recError(String error) {
    return 'Санал ачаалж чадсангүй: $error';
  }

  @override
  String get recEmpty => 'Ойролцоо бүртгэлтэй газар хараахан алга';

  @override
  String get profileTitle =>
      'Тантай төстэй хүмүүсийн очдог газрыг харах (сонголтоор)';

  @override
  String get similarTooltip => 'Надтай төстэй хүмүүсийн санал';

  @override
  String soloMenuPrice(String price) {
    return 'нэг хүний цэс ойролцоогоор $price';
  }

  @override
  String get myTitle => 'Ганцаараа хооллосон тэмдэглэл';

  @override
  String get points => 'Оноо';

  @override
  String get ratings => 'Үнэлгээ';

  @override
  String get visits => 'Очсон';

  @override
  String get badge => 'Тэмдэг';

  @override
  String get notYet => 'алга';

  @override
  String get pointsNote =>
      'Газар бүрийн эхний үнэлгээнд 100p, 5 · 20 · 50 үнэлгээнд тэмдэг ба урамшуулал.';

  @override
  String get favorites => 'Байнга очдог газрууд (👍 ба түүнээс дээш)';

  @override
  String get favoritesEmpty =>
      'Одоогоор хоосон. Очсон газартаа 👍 өгвөл энд гарч ирнэ.';

  @override
  String get notAgain => 'Дахин очихгүй';

  @override
  String get visitsHeader => 'Очсон (GPS-ээр автоматаар)';

  @override
  String get visitsNote =>
      'Апп нээлттэй үед хамгийн ойрын газраар тэмдэглэнэ. Буруу газар уу? ✕ дарна уу — серверээс ч устгагдана.';

  @override
  String get auto => 'авто';

  @override
  String get manual => 'гараар';

  @override
  String get areYouOwner => 'Та газрын эзэмшигч үү?';

  @override
  String get ownerArea => 'Эзэмшигчийн хуудас';

  @override
  String get adRequest => 'Зар захиалах';

  @override
  String get registerTitle => 'Газраа бүртгүүлэх';

  @override
  String get myRegistrations => 'Миний хүсэлтүүд';

  @override
  String get promise3 => 'Ганц зочинд өгөх гурван амлалт';

  @override
  String get promise3Body =>
      '① Ганц зочныг ямар ч суудалд угтана ② Бүрэн нэг хүний порц (өөрчлөлтийг урьдчилан хэлнэ) ③ Шахалтгүй';

  @override
  String get storeName => 'Газрын нэр';

  @override
  String get phoneOptional => 'Утас (сонголтоор)';

  @override
  String get kind => 'Төрөл';

  @override
  String get cuisinesMulti => 'Хоолны төрөл (хэд хэдийг сонгоно)';

  @override
  String get drinksMulti => 'Ундаа (хэд хэдийг сонгоно)';

  @override
  String get seatQuestion =>
      'Суудал — завгүй үед ганц зочноос ширээ хуваалцахыг хүсэж магадгүй юу?';

  @override
  String get shareNoteHint =>
      'Хэзээ, аль ширээ (жишээ нь, ажлын өдрийн өдрийн хоол, 4 хүний ширээ)';

  @override
  String get soloNoteHint =>
      'Нэг хүний захиалгад юу өөрчлөгдөх вэ (жишээ нь, 4 хачир → 3). Юу ч өөрчлөгдөхгүй бол хоосон үлдээнэ үү';

  @override
  String get bizDocRequired => 'Бизнесийн гэрчилгээний зураг (заавал)';

  @override
  String get bizDocNote =>
      'Зургийг манай серверт байршуулж автоматаар уншина (бүртгэлийн дугаар, нэр, эзэмшигч), дараа нь Үндэсний татварын албаны мэдээлэлтэй тулгана. Нууцаар хадгалж, зөвхөн энэ шалгалтад ашиглах бөгөөд бүртгэлээ устгахад хамт устгагдана.';

  @override
  String get bizDocUpload => 'Бизнесийн гэрчилгээ оруулах';

  @override
  String get menuPhotosOptional => 'Цэсний зураг (сонголтоор, хэд хэд)';

  @override
  String get menuPhotosNote =>
      '\"Нэг хүний цэс\" болон саналд зориулж хоолны нэр, үнийг уншина.';

  @override
  String get submitRegister => 'Илгээх';

  @override
  String get registering => 'Байршуулж байна…';

  @override
  String get registerFree =>
      'Бүртгэл үнэгүй. Газар тодорхой тооны үнэлгээ цуглуулсны дараа төлбөр нэвтрүүлж магадгүй — энэ тухай урьдчилан мэдэгдэнэ.';

  @override
  String get needNameAndDoc =>
      'Газрын нэр болон бизнесийн гэрчилгээний зураг заавал шаардлагатай';

  @override
  String get accepted => 'Хүлээн авлаа';

  @override
  String get acceptedBody =>
      'Бизнесийн гэрчилгээг шалгах бөгөөд газар ихэвчлэн хэдхэн минутад газрын зураг дээр гарна. Үр дүнг доорх \"Миний хүсэлтүүд\" хэсгээс харна уу.';

  @override
  String registerFailed(String error) {
    return 'Илгээж чадсангүй: $error';
  }

  @override
  String get takePhoto => 'Зураг авах';

  @override
  String get fromGallery => 'Галерейгаас сонгох';

  @override
  String get regApproved => 'Батлагдсан · газрын зураг дээр';

  @override
  String regRejected(String reason) {
    return 'Татгалзсан · $reason';
  }

  @override
  String get regError => 'Шалгаж байна (алдааны дараа дахин оролдож байна)';

  @override
  String get regPending => 'Шалгаж байна · ихэвчлэн хэдхэн минут';

  @override
  String get adTitle => 'Зар захиалах';

  @override
  String get adWhich => 'Ямар зар хүсэж байна вэ?';

  @override
  String get adPlanTopLocal => 'Хорооллын ивээн тэтгэх байрлал';

  @override
  String get adPlanTopLocalDesc =>
      'Ойролцоох 5–10 газар \"Юу идэх вэ?\" болон хайлтын үр дүнгийн дээд хэсэгт ээлжлэн гарна. Хамгийн хямд.';

  @override
  String get adPlanTopSolo => 'Дангаар ивээн тэтгэх байрлал';

  @override
  String get adPlanTopSoloDesc =>
      'Хайлт болон \"Танд\" саналын дээд хэсэгт зөвхөн таны газар, \"Ивээн тэтгэсэн\" тэмдэгтэй.';

  @override
  String get adPlanCoupon => 'Хөнгөлөлтийн купон';

  @override
  String get adPlanCouponDesc =>
      'Газрын хуудсанд купон байрлуулж, зочид сэтгэгдлийн оноогоор авна.';

  @override
  String get adPlanInsta => 'Instagram орон нутгийн зар';

  @override
  String get adPlanInstaDesc =>
      'Танд зориулж бүс нутагт чиглэсэн Instagram зар бэлтгэж, явуулна.';

  @override
  String get period => 'Хугацаа';

  @override
  String get contact => 'Холбоо барих (утас эсвэл имэйл)';

  @override
  String get noteOptional => 'Тэмдэглэл (сонголтоор)';

  @override
  String get submit => 'Илгээх';

  @override
  String get sending => 'Илгээж байна…';

  @override
  String get adNote =>
      'Ивээн тэтгэсэн газрууд \"Ивээн тэтгэсэн\" гэж тэмдэглэгдэх бөгөөд зочдын үнэлгээ, баталгаажуулалтын эрэмбэтэй хэзээ ч холилдохгүй. Үнийг утсаар ярихдаа хэлнэ.';

  @override
  String get adAccepted => 'Хүсэлт илгээлээ';

  @override
  String get adAcceptedBody =>
      'Нэг өдрийн дотор холбогдож үнэ, эхлэх өдрийг тохирч, төлбөрийн талаар тэр үед тайлбарлана.';

  @override
  String get adNeedNameContact =>
      'Газрын нэр болон холбоо барих мэдээллээ оруулна уу';

  @override
  String adFailed(String error) {
    return 'Илгээж чадсангүй: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind баталгаажсан';
  }

  @override
  String badgePartner(String kind) {
    return 'Хамтрагч брэнд · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Ганцаараа очиход тохиромжтой';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Баталгаажаагүй';
  }

  @override
  String get myLocation => 'Миний байршил';

  @override
  String get locationDenied =>
      'Байршлын зөвшөөрөл унтраалттай тул таны байршлыг тодорхойлж чадахгүй. Тохиргооноос зөвшөөрнө үү.';

  @override
  String get locationOff =>
      'Байршлын үйлчилгээ унтраалттай байна. Тохиргооноос асаана уу.';

  @override
  String get locationFailed =>
      'Таны байршлыг тодорхойлж чадсангүй. Хэсэг хугацааны дараа дахин оролдоно уу.';

  @override
  String get openSettings => 'Тохиргоо нээх';

  @override
  String get findNearby => 'Ойролцоо хайх';

  @override
  String get noStoresHint =>
      'Газрын зургийг хөдөлгөх эсвэл шүүлтүүрээ цөөлж үзээрэй.';

  @override
  String get deleteMyData => 'Бүх бичлэгээ устгах';

  @override
  String get deleteMyDataBody =>
      'Таны үнэлгээ, очсон газар, оноо, хүйс, насны бүлэг манай серверээс устах бөгөөд сэргээх боломжгүй.';

  @override
  String get deleteMyDataDone => 'Таны бүх бичлэг устгагдлаа.';

  @override
  String get loadFailed => 'Ачаалж чадсангүй. Интернэт холболтоо шалгана уу.';

  @override
  String get ownerSignIn => 'Эзэмшигчээр нэвтрэх';

  @override
  String get ownerGate =>
      'Газраа бүртгүүлж, удирдахын тулд нэвтэрнэ үү. Бүртгэл үнэгүй.';

  @override
  String get agreeTerms =>
      'Үйлчилгээний нөхцөл болон Нууцлалын бодлогыг зөвшөөрч байна';

  @override
  String get needAgree => 'Нөхцөл болон Нууцлалын бодлогыг зөвшөөрнө үү.';

  @override
  String get soloMainLegend => '👍 = нэг хүнд тохиромжтой үндсэн хоол';

  @override
  String get noRatingsHint =>
      'Үнэлгээ алга. Энд очсон бол эхний үнэлгээг үлдээгээрэй.';

  @override
  String get navDefault => 'Газрын зураг';

  @override
  String get tooMany => 'Хэт олон хүсэлт ирлээ. Дараа дахин оролдоно уу.';

  @override
  String get reachWalk => 'Явганаар';

  @override
  String reachCar(int n) {
    return 'Машинаар $n мин';
  }

  @override
  String get reachCarHour => 'Машинаар 1 цаг';

  @override
  String etaCar(int n) {
    return 'Машинаар ~$n мин';
  }

  @override
  String etaWalk(int n) {
    return 'Явганаар ~$n мин';
  }

  @override
  String get navTransit => 'Нийтийн тээвэр ба явган';

  @override
  String get navCar => 'Машинаар (навигаци)';

  @override
  String get partnerRequest => 'Хамтын ажиллагаа хүсэх';

  @override
  String get partnerTitle => 'Хамтын ажиллагааны хүсэлт';

  @override
  String get partnerIntro =>
      'Гурван зарчмыг амласан газрууд \"Ганцаараа ирэхэд тохиромжтой гэж баталгаажсан\" тэмдэг болон хаалганы наалт авна. Одоогоор үнэгүй. Шаардлагатай цорын ганц баримт бол бизнесийн бүртгэлийн гэрчилгээний зураг. Газрын нэр, хаягийг тэндээс уншина.';

  @override
  String get partnerP1 =>
      'Суудал — ганц зочин ямар ч сул суудалд сууж болно. Ширээ хуваалцахыг хүсэж магадгүй бол урьдчилан хэлнэ.';

  @override
  String get partnerP2 =>
      'Порц — нэг хүний захиалга авна. Ялгаатай зүйлийг цэс болон аппад тусгана.';

  @override
  String get partnerP3 =>
      'Үйлчилгээ — шахалтгүй, яаруулахгүй, бүгдийг адилхан угтана.';

  @override
  String get partnerPhone => 'Утас';

  @override
  String get partnerContact => 'Хариуцагчийн нэр';

  @override
  String get partnerNote => 'Тэмдэглэл (сонголтоор)';

  @override
  String get partnerSubmit => 'Хүсэлт илгээх';

  @override
  String get partnerNeedAgree => 'Гурван зарчмыг бүгдийг зөвшөөрнө үү.';

  @override
  String partnerDone(String no) {
    return 'Хүсэлтийн дугаар $no\nМанай баг хянаж баталгаажуулна. Холбогдохдоо энэ дугаарыг хэлээрэй.';
  }

  @override
  String get partnersHeader => 'Хамтын ажиллагааны хүсэлтүүд';

  @override
  String get partnerPending => 'Хянаж байна';

  @override
  String get partnerApproved => 'Батлагдсан';

  @override
  String partnerRejected(String reason) {
    return 'Түр зогсоосон: $reason';
  }

  @override
  String get partnerFailed =>
      'Хүсэлт илгээж чадсангүй. Хэсэг хугацааны дараа дахин оролдоно уу.';

  @override
  String get partnerBizDoc => 'Бизнесийн бүртгэлийн гэрчилгээ';

  @override
  String get partnerBizHint =>
      'Бичиг тод харагдахаар урдаас нь шулуун авна уу.';

  @override
  String get partnerNeedDoc =>
      'Гэрчилгээний зураг болон утасны дугаараа нэмнэ үү.';

  @override
  String get qrLink => 'QR наалт холбох';

  @override
  String get qrIntro =>
      'Наалтаа наагаад энд уншуулж энэ газартай холбоно уу. Ширээний наалтын хувьд эхлээд дугаараа сонгоно уу; уншуулах бүрд нэгээр нэмэгдэнэ.';

  @override
  String get qrDoor => 'Хаалга';

  @override
  String get qrTable => 'Ширээ';

  @override
  String get qrCodeHint => '6 тэмдэгттэй наалтын код (камер ажиллахгүй бол)';

  @override
  String get qrLinkManual => 'Кодоор холбох';

  @override
  String get qrNone => 'Холбосон наалт алга.';

  @override
  String get qrFail => 'Холбож чадсангүй. Наалтын кодоо шалгана уу.';

  @override
  String qrLinked(String where, String code) {
    return 'Холбогдлоо: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Ширээ $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n уншуулалт · 30 хоногт $m';
  }

  @override
  String get travelerMode => 'Аялагчийн горим';

  @override
  String get travelerHint =>
      'Эхлээд тухайн нутгийн алдартай хоол, дараа нь хоолны блогуудад хамгийн их дурдагдсан солонгос хоол.';

  @override
  String get googleReviews => 'Google Maps сэтгэгдэл';

  @override
  String get countryLabel => 'Та хаанаас ирсэн бэ? (сонголтоор)';

  @override
  String get ratingsByCountry => 'Иргэншлээр үнэлгээ';

  @override
  String dishFind(String name) {
    return '$name байдаг газар хайх';
  }

  @override
  String get dishKnownFor => 'Алдартай хоол';

  @override
  String get dishKoreanName => 'Солонгос нэр';

  @override
  String get dishGuess =>
      'Газрын нэр, төрлөөс таамагласан тул бодит цэс өөр байж болно.';

  @override
  String get partnerStoreName => 'Заведенийн нэр';

  @override
  String get partnerBizLater =>
      'Бизнесийн гэрчилгээг одоо оруулахгүй байж болно. Дараа нэмж болно.';

  @override
  String get partnerNeedName =>
      'Заведенийн нэр болон утасны дугаараа оруулна уу.';

  @override
  String get partnerAddBiz => 'Бизнесийн гэрчилгээ оруулах';

  @override
  String get partnerAddMenu => 'Цэсний зураг оруулах';

  @override
  String get partnerAttached => 'Оруулсан.';

  @override
  String get closedNow => 'Одоо хаалттай';

  @override
  String get openOnly => 'Зөвхөн нээлттэй газруудыг харуулах';

  @override
  String showClosed(int n) {
    return 'Хаалттай $n газрыг мөн харуулах';
  }

  @override
  String continueWith(String name) {
    return '$name-аар үргэлжлүүлэх';
  }

  @override
  String get orEmail => 'эсвэл имэйлээр';

  @override
  String get socialAgree =>
      'Үргэлжлүүлснээр та Үйлчилгээний нөхцөл болон Нууцлалын бодлогыг зөвшөөрнө.';

  @override
  String get loginCancelled => 'Нэвтрэлт цуцлагдлаа.';

  @override
  String get viewAsGuest => 'Үйлчлүүлэгчид харах дэлгэцийг үзэх';

  @override
  String get ownerAlsoGuest =>
      'Эзэмшигчийн бүртгэл үйлчлүүлэгчийн бүртгэл болж ч ажиллана — Хайх, Санал болгох, Миний тэмдэглэл табуудыг ашиглаарай.';

  @override
  String get menuManage => 'Цэс ба орчуулга';

  @override
  String get menuIntro =>
      'Хоол, үнээ нэмнэ үү. Бид нэр бүрийг хоолны толь бичгээс хайж, зочдод 30 хэлээр харуулна.';

  @override
  String get menuAdd => 'Хоол нэмэх';

  @override
  String get menuEdit => 'Хоол засах';

  @override
  String get menuName => 'Нэр (солонгосоор)';

  @override
  String get menuPrice => 'Үнэ (вон)';

  @override
  String get menuEnName => 'Англи нэр (заавал биш)';

  @override
  String get menuEnHint => 'Орчуулга буруу эсвэл байхгүй бол бөглөнө үү.';

  @override
  String get menuSolo => 'Ганцаараа захиалж болно';

  @override
  String get menuSide => 'Хачир эсвэл ундаа';

  @override
  String get menuSave => 'Хадгалаад орчуулах';

  @override
  String get menuSaved => 'Хадгаллаа.';

  @override
  String get menuUnsaved => 'Хадгалаагүй өөрчлөлт байна.';

  @override
  String get menuEmpty => 'Одоогоор хоол алга. Эхний хоолоо нэмнэ үү.';

  @override
  String get menuPreviewLang => 'Урьдчилан харах хэл';

  @override
  String get menuHowDict => 'Толь бичиг';

  @override
  String get menuHowPart => 'Шалгана уу';

  @override
  String get menuHowOwner => 'Таны бичсэн';

  @override
  String get menuHowRoman => 'Зөвхөн дуудлага';

  @override
  String get menuHowHelp =>
      '«Шалгана уу» эсвэл «Зөвхөн дуудлага» гэсэн тэмдэгтэй хоол толь бичгээс яг таг олдоогүй. Хоол дээр дарж англи нэрийг нь нэмнэ үү.';

  @override
  String get menuOpenGuest => 'Зочны цэс';

  @override
  String get menuOpenPrint => 'Цэс хэвлэх (PDF)';

  @override
  String get menuNeedQr =>
      'Эхлээд QR үүсгэнэ үү — цэс түүний холбоосоор нээгдэнэ.';

  @override
  String get menuBadInput => 'Нэр, үнээ оруулна уу.';

  @override
  String menuSaveFail(String reason) {
    return 'Хадгалж чадсангүй. $reason';
  }

  @override
  String get menuDelete => 'Устгах';

  @override
  String get menuDone => 'Болсон';

  @override
  String get qrMake => 'QR үүсгэх';

  @override
  String get qrMakeIntro =>
      'Хаалга эсвэл ширээ бүрд QR үүсгээд өөрөө хэвлээрэй. Зочид уншуулаад цэсийг өөрийн хэлээр уншина.';

  @override
  String qrMakeButton(String where) {
    return '$where-д QR үүсгэх';
  }

  @override
  String get qrMadeNone => 'Одоогоор QR алга.';

  @override
  String get qrOpenImage => 'QR зургийг нээх';

  @override
  String get qrCopy => 'Холбоос хуулах';

  @override
  String get qrCopied => 'Хууллаа.';

  @override
  String get qrMakeFail => 'QR үүсгэж чадсангүй. Дахин оролдоно уу.';
}
