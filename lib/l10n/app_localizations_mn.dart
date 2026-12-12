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
  String get tabOwner => 'Эзэн';

  @override
  String get language => 'Хэл';

  @override
  String get langSystem => 'Төхөөрөмжийн тохиргоо';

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
  String get onboardTitle => 'Ганцаараа очиход тухтай газрууд л';

  @override
  String get onboardSub => 'Баталгаажсан газрууд эдгээр гурван зүйлийг амласан. Бусад нь ганцаараа очиход тохиромжтой харагдах нэр дэвшигчид.';

  @override
  String get principleSeatTitle => 'Аль ч суудал';

  @override
  String get principleSeatBody => 'Ганц зочин ч сул байвал 2 эсвэл 4 хүний ширээнд сууж болно. Ширээ хуваалцахыг хүсч магадгүй газрууд үүнийг урьдчилан хэлнэ.';

  @override
  String get principleMealTitle => 'Нэг порц ч бүрэн';

  @override
  String get principleMealBody => 'Нэг порцын захиалга авна. Хачир цөөн өгдөг газрууд үүнийг урьдчилан хэлнэ.';

  @override
  String get principleRespectTitle => 'Эвгүй байдалгүй';

  @override
  String get principleRespectBody => 'Хэн ч яаруулахгүй, өөр суудал руу шилжихийг хүсэхгүй.';

  @override
  String get onboardLocation => 'Байршлын зөвшөөрөл өгвөл ойролцоох газруудыг санал болгоно. Апп нээлттэй байхад нэг газрын дэргэд 10 минутаас удаан байвал «очсон газар» гэж автоматаар бүртгэнэ. Бүртгэлийг Миний тэмдэглэлээс хүссэн үедээ устгаж болно.';

  @override
  String get start => 'Эхлэх';

  @override
  String get roleTitle => 'Аппыг хэрхэн ашиглах вэ?';

  @override
  String get roleCustomer => 'Зочноор эхлэх';

  @override
  String get roleCustomerBody => 'Бүртгүүлэхгүйгээр шууд. Үнэлгээ, очсон газар серверт зөвхөн нэргүй төхөөрөмжийн дугаараар хадгалагдах ба бүгдийг Миний тэмдэглэлээс устгаж болно.';

  @override
  String get roleOwner => 'Эзэн: нэвтрэх, бүртгүүлэх';

  @override
  String get roleOwnerBody => 'Аж ахуйн нэгжийн бүртгэлийн гэрчилгээгээр газраа бүртгүүлж, ивээн тэтгэх байршилд төлбөр төлнө.';

  @override
  String get ownerLoginTitle => 'Эзэн нэвтрэх';

  @override
  String get ownerSignupTitle => 'Эзэн бүртгүүлэх';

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
  String get ownerTerms => 'Бүртгүүлснээр бизнесийн мэдээллээ Солонгосын Үндэсний татварын албаар шалгуулахыг зөвшөөрсөнд тооцно.';

  @override
  String get ownerHomeTitle => 'Эзэн';

  @override
  String get howItWorks => 'Газраа бүртгүүлэх (үнэгүй) → бүртгэлийн гэрчилгээ автоматаар шалгагдана → батлагдмагц газрын зураг дээр «Ганцаараа хооллоход баталгаажсан» газар болж харагдана.';

  @override
  String get myStores => 'Миний газрууд';

  @override
  String get noStores => 'Бүртгэлтэй газар алга. Бүртгэлийн гэрчилгээний зургаа оруулахад хэдхэн минутад газрын зураг дээр гарна.';

  @override
  String get registerStore => 'Газар бүртгүүлэх';

  @override
  String get free => 'Үнэгүй';

  @override
  String get sponsorBuy => 'Ивээн тэтгэх байршил худалдан авах';

  @override
  String sponsoredUntil(String date) {
    return 'Ивээн тэтгэлэг $date хүртэл';
  }

  @override
  String get notSponsored => 'Ивээн тэтгэлэггүй';

  @override
  String get registrationsHeader => 'Бүртгэлийн хүсэлтүүд';

  @override
  String get ordersHeader => 'Төлбөрүүд';

  @override
  String get orderPaid => 'Төлсөн';

  @override
  String get orderPending => 'Төлөөгүй';

  @override
  String get orderFailed => 'Амжилтгүй';

  @override
  String get deleteAccount => 'Бүртгэл устгах';

  @override
  String get deleteAccountBody => 'Имэйл, нууц үг, нэр, утасны дугаар, бүртгэлийн хүсэлтүүд (бүртгэлийн гэрчилгээ, цэсний зураг орно), зар сурталчилгааны хүсэлтүүд даруй устах ба сэргээх боломжгүй. Батлагдаж газрын зураг дээр гарсан газрууд үлдэх боловч энэ бүртгэлтэй холбоо нь тасарна. Төлбөрийн түүх хуулиар тогтоосон хугацаанд хадгалагдана.';

  @override
  String get deleteAccountDone => 'Бүртгэлийг устгалаа.';

  @override
  String get deleteAccountFailed => 'Устгаж чадсангүй. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String get privacyPolicy => 'Нууцлалын бодлого';

  @override
  String get termsOfUse => 'Үйлчилгээний нөхцөл';

  @override
  String get support => 'Тусламж';

  @override
  String get signOut => 'Гарах';

  @override
  String get adInquiry => 'Купон, Instagram зар сурталчилгааны зөвлөгөө';

  @override
  String loggedInAs(String email) {
    return '$email хаягаар нэвтэрсэн';
  }

  @override
  String get payTitle => 'Ивээн тэтгэх байршил';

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
    return 'Сард $price';
  }

  @override
  String total(String amount) {
    return 'Нийт $amount';
  }

  @override
  String get payNow => 'Төлөх';

  @override
  String get payOpening => 'Төлбөрийн хуудас хөтөч дээр нээгдлээ. Төлж дуусаад энд буцаж ирээрэй.';

  @override
  String get payWaiting => 'Төлбөрийг шалгаж байна…';

  @override
  String get payDone => 'Төлбөр төлөгдлөө. Ивээн тэтгэх байршил эхэллээ.';

  @override
  String payFailed(String reason) {
    return 'Төлбөр амжилтгүй: $reason';
  }

  @override
  String get payNeedStore => 'Эхлээд газраа бүртгүүлж, батлуулах шаардлагатай.';

  @override
  String get payTestNote => 'Одоо туршилтын төлбөрийн горимд байна (бодит мөнгө суутгахгүй).';

  @override
  String get priceOnRequest => 'Тохиролцсоноор';

  @override
  String get sponsorExplain => 'Ивээн тэтгэсэн газрууд хайлт болон «Танд» зөвлөмжид эхэнд гарч, үргэлж «Ивээн тэтгэсэн» гэж тэмдэглэгдэнэ. Зочдын үнэлгээний эрэмбэтэй холихгүй.';

  @override
  String get searchHint => 'Газар, цэс, бүс эсвэл буудлын нэр';

  @override
  String get placesHeader => 'Байршил';

  @override
  String get storesHeader => 'Газрууд';

  @override
  String get noStoresYet => 'Нөхцөлд тохирох газар одоохондоо алга';

  @override
  String searchNothing(String q) {
    return '«$q» гэсэн илэрц алга';
  }

  @override
  String get filterHonbap => 'Ганц хоол';

  @override
  String get filterHonsul => 'Ганц ундаа';

  @override
  String get reset => 'Шинэчлэх';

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
  String get mapNeedsKey => 'Naver газрын зургийн Client ID оруулбал энд газрын зураг харагдана.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Ганц зочинд өгөх амлалт';

  @override
  String get soloMenu => 'Нэг хүний цэс';

  @override
  String get approx => 'ойр. ';

  @override
  String get estimateNote => '«ойр.» гэсэн үнэ нь газраас баталгаажаагүй таамаг үнэ. Бодит үнэ өөр байж болно.';

  @override
  String get ourRatings => 'Манай зочдын үнэлгээ';

  @override
  String get naverReviews => 'Naver сэтгэгдэл';

  @override
  String get directions => 'Чиглэл';

  @override
  String get didYouVisit => 'Очиж ирэв үү?';

  @override
  String get myRating => 'Миний үнэлгээ (дарж өөрчилнө)';

  @override
  String get markVisited => 'Очсон газар гэж тэмдэглэх';

  @override
  String get markedVisited => 'Очсон гэж тэмдэглэсэн (дарж устгана)';

  @override
  String get visitedSaved => 'Очсон газраар хадгаллаа';

  @override
  String get visitedRemoved => 'Тэмдэглэлийг устгалаа';

  @override
  String get reportButton => 'Ганцаараа очих боломжгүй эсвэл хаагдсан';

  @override
  String get reportWhat => 'Ямар асуудал байсан бэ?';

  @override
  String reportDone(String reason, int n) {
    return 'Мэдэгдэл хүлээн авлаа ($reason, нийт $n). Шалгаад шинэчилнэ.';
  }

  @override
  String get preCertCandidate => 'Одоохондоо баталгаажаагүй. «Ганцаараа хооллох/уух» гэж хайгддаг тул нэр дэвшигчээр харуулж байна. Буруу бол доор мэдэгдээрэй.';

  @override
  String get preCertFranchise => 'Одоохондоо баталгаажаагүй ч энд ганц зочид олон ирдэг.';

  @override
  String get seat => 'Суудал';

  @override
  String get seatPromise => 'Аль ч суудалд сууж болно';

  @override
  String get meal => 'Хоол';

  @override
  String get mealPromise => 'Нэг порц ч бүрэн засна';

  @override
  String get sameForSolo => 'Нэг хүний захиалга ч яг адилхан';

  @override
  String get service => 'Үйлчилгээ';

  @override
  String get servicePromise => 'Эвгүй байдалд оруулахгүй';

  @override
  String get headsUp => 'Анхааруулга: {note}';

  @override
  String get noRatingsYet => 'Үнэлгээ алга';

  @override
  String ratingLine(String avg, int n) {
    return '$avg оноо · $n үнэлгээ';
  }

  @override
  String howWasIt(String name) {
    return '$name ямар байсан бэ?';
  }

  @override
  String get tapOnce => 'Ганц удаа дараарай. Анхны үнэлгээнд 100p.';

  @override
  String get later => 'Дараа';

  @override
  String get recTitle => 'Өнөөдөр хаана ганцаараа хооллох вэ?';

  @override
  String get recSub => '3 км дотор таны ердийн үнийн түвшин, зай, үнэлгээ, очсон газруудыг харгалзсан.';

  @override
  String get surpriseButton => 'Юу идэхээ мэдэхгүй байна';

  @override
  String get byScore => 'Оноогоор';

  @override
  String get all => 'Бүгд';

  @override
  String recError(String error) {
    return 'Зөвлөмжийг ачаалж чадсангүй: $error';
  }

  @override
  String get recEmpty => 'Ойролцоо бүртгэлтэй газар одоохондоо алга';

  @override
  String get profileTitle => 'Тантай төстэй хүмүүсийн очдог газрыг харах (заавал биш)';

  @override
  String get similarTooltip => 'Надтай төстэй хүмүүсийн зөвлөмж';

  @override
  String soloMenuPrice(String price) {
    return 'нэг хүний цэс ойр. $price';
  }

  @override
  String get myTitle => 'Миний ганц хоолны тэмдэглэл';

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
  String get pointsNote => 'Газар бүрийн анхны үнэлгээнд 100p, 5 · 20 · 50 үнэлгээнд тэмдэг ба урамшуулал.';

  @override
  String get favorites => 'Байнгын газрууд (👍 ба түүнээс дээш)';

  @override
  String get favoritesEmpty => 'Одоохондоо алга. Очсон газартаа 👍 өгвөл энд хуримтлагдана.';

  @override
  String get notAgain => 'Дахиж очихгүй';

  @override
  String get visitsHeader => 'Очсон газрууд (GPS-ээр автомат)';

  @override
  String get visitsNote => 'Апп нээлттэй үед хамгийн ойрын газрыг бүртгэнэ. Буруу бол ✕ дарж устгаарай — серверээс ч устана.';

  @override
  String get auto => 'автомат';

  @override
  String get manual => 'гараар';

  @override
  String get areYouOwner => 'Та газрын эзэн үү?';

  @override
  String get ownerArea => 'Эзний хуудас';

  @override
  String get adRequest => 'Зар хүсэх';

  @override
  String get registerTitle => 'Газраа бүртгүүлэх';

  @override
  String get myRegistrations => 'Миний хүсэлтүүд';

  @override
  String get promise3 => 'Ганц зочинд өгөх 3 амлалт';

  @override
  String get promise3Body => '① Ганц зочныг аль ч суудалд урьж авна ② Нэг порц ч бүрэн (өөрчлөлтийг урьдчилан хэлнэ) ③ Эвгүй байдалд оруулахгүй';

  @override
  String get storeName => 'Газрын нэр';

  @override
  String get phoneOptional => 'Утас (заавал биш)';

  @override
  String get kind => 'Төрөл';

  @override
  String get cuisinesMulti => 'Хоолны төрөл (хэд хэдийг сонгож болно)';

  @override
  String get drinksMulti => 'Ундаа (хэд хэдийг сонгож болно)';

  @override
  String get seatQuestion => 'Суудал — хөл хөдөлгөөн ихтэй үед ганц зочноос ширээ хуваалцахыг хүсч магадгүй юу?';

  @override
  String get shareNoteHint => 'Хэзээ, аль ширээ (жишээ нь: ажлын өдрийн үдэд 4 хүний ширээ)';

  @override
  String get soloNoteHint => 'Нэг хүний захиалгад юу өөрчлөгдөх (жишээ нь: 4 хачир → 3). Байхгүй бол хоосон үлдээгээрэй';

  @override
  String get bizDocRequired => 'Бүртгэлийн гэрчилгээний зураг (заавал)';

  @override
  String get bizDocNote => 'Зураг серверт байршиж, сервер бүртгэлийн дугаар, нэр, захирлыг автоматаар уншин, Солонгосын Үндэсний татварын албаны мэдээлэлтэй тулгасны дараа батална. Зургийг нууцаар хадгалж, зөвхөн шалгахад ашиглах ба бүртгэлээ устгахад хамт устана.';

  @override
  String get bizDocUpload => 'Бүртгэлийн гэрчилгээ оруулах';

  @override
  String get menuPhotosOptional => 'Цэсний зураг (заавал биш, хэд хэдэн)';

  @override
  String get menuPhotosNote => 'Хоолны нэр, үнийг уншиж «нэг хүний цэс» болон зөвлөмжид ашиглана.';

  @override
  String get submitRegister => 'Хүсэлт илгээх';

  @override
  String get registering => 'Байршуулж байна…';

  @override
  String get registerFree => 'Бүртгэл үнэгүй. Зочдын үнэлгээ тодорхой хэмжээнд хүрвэл гишүүнчлэлийн төлбөр нэвтрүүлж магадгүй — энэ тухай урьдчилан мэдэгдэнэ.';

  @override
  String get needNameAndDoc => 'Газрын нэр болон бүртгэлийн гэрчилгээний зураг заавал хэрэгтэй';

  @override
  String get accepted => 'Хүлээн авлаа';

  @override
  String get acceptedBody => 'Бүртгэлийн гэрчилгээг шалгаад ихэвчлэн хэдхэн минутад газрын зураг дээр гарна. Үр дүнг доорх «Миний хүсэлтүүд»-ээс харна уу.';

  @override
  String registerFailed(String error) {
    return 'Илгээж чадсангүй: $error';
  }

  @override
  String get takePhoto => 'Зураг авах';

  @override
  String get fromGallery => 'Цомгоос сонгох';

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
  String get adTitle => 'Зар хүсэх';

  @override
  String get adWhich => 'Ямар зар хүсэж байна вэ?';

  @override
  String get adPlanTopLocal => 'Хорооллын хамтын дээд байршил';

  @override
  String get adPlanTopLocalDesc => 'Нэг хорооллын 5–10 газар «Юу идэх вэ?» болон хайлтын үр дүнгийн дээр ээлжлэн гарна. Хамгийн хямд.';

  @override
  String get adPlanTopSolo => 'Ганцаарчилсан дээд байршил';

  @override
  String get adPlanTopSoloDesc => 'Зөвхөн таны газар хайлт болон «Танд» зөвлөмжийн дээр «Ивээн тэтгэсэн» тэмдэгтэй.';

  @override
  String get adPlanCoupon => 'Хөнгөлөлтийн купон';

  @override
  String get adPlanCouponDesc => 'Газрын хуудсанд купон байршуулж, зочид сэтгэгдлийн оноогоороо авна.';

  @override
  String get adPlanInsta => 'Instagram бүсийн зар';

  @override
  String get adPlanInstaDesc => '«○○ хорооллын ганц хоолны газрууд» мэт бүсэд чиглэсэн зарыг таны өмнөөс бэлтгэж явуулна.';

  @override
  String get period => 'Хугацаа';

  @override
  String get contact => 'Холбоо барих (утас эсвэл имэйл)';

  @override
  String get noteOptional => 'Тэмдэглэл (заавал биш)';

  @override
  String get submit => 'Илгээх';

  @override
  String get sending => 'Илгээж байна…';

  @override
  String get adNote => 'Ивээн тэтгэсэн газрууд «Ивээн тэтгэсэн» гэж тэмдэглэгдэх ба зочдын үнэлгээ, баталгаажуулалтын эрэмбэтэй холигдохгүй. Үнийг холбогдохдоо хэлнэ.';

  @override
  String get adAccepted => 'Хүсэлт илгээгдлээ';

  @override
  String get adAcceptedBody => 'Нэг өдрийн дотор холбогдож үнэ, эхлэх өдрийг тохирох ба төлбөрийн талаар тэр үед хэлнэ.';

  @override
  String get adNeedNameContact => 'Газрын нэр болон холбоо барих мэдээллээ оруулна уу';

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
    return 'Түнш брэнд · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind нэр дэвшигч';
  }

  @override
  String get myLocation => 'Миний байршил';

  @override
  String get locationDenied => 'Байршлын зөвшөөрөл унтраалттай тул одоогийн байршлыг ашиглах боломжгүй. Тохиргооноос зөвшөөрнө үү.';

  @override
  String get locationOff => 'Байршлын үйлчилгээ унтраалттай байна. Тохиргооноос асаана уу.';

  @override
  String get locationFailed => 'Байршлыг олж чадсангүй. Түр хүлээгээд дахин дарна уу.';

  @override
  String get openSettings => 'Тохиргоо нээх';

  @override
  String get findNearby => 'Ойролцоох газар хайх';

  @override
  String get noStoresHint => 'Газрын зургийг хөдөлгөх эсвэл шүүлтүүрийг багасгаж үзээрэй.';

  @override
  String get deleteMyData => 'Бүх тэмдэглэлээ устгах';

  @override
  String get deleteMyDataBody => 'Таны үнэлгээ, очсон газар, оноо, хүйс, насны бүлэг серверээс бүрэн устах ба сэргээх боломжгүй.';

  @override
  String get deleteMyDataDone => 'Бүх тэмдэглэлийг устгалаа.';

  @override
  String get loadFailed => 'Ачаалж чадсангүй. Холболтоо шалгана уу.';

  @override
  String get ownerSignIn => 'Эзэн: нэвтрэх, бүртгүүлэх';

  @override
  String get ownerGate => 'Газраа бүртгүүлж, удирдахын тулд нэвтэрнэ үү. Бүртгэл үнэгүй.';

  @override
  String get agreeTerms => 'Үйлчилгээний нөхцөл болон Нууцлалын бодлогыг зөвшөөрч байна';

  @override
  String get needAgree => 'Нөхцөл болон Нууцлалын бодлогыг зөвшөөрнө үү.';

  @override
  String get soloMainLegend => '👍 = ганцаараа идэхэд тохирох гол хоол';

  @override
  String get noRatingsHint => 'Үнэлгээ алга. Очиж байсан бол анхны үнэлгээг үлдээгээрэй.';

  @override
  String get navDefault => 'Газрын зураг';

  @override
  String get tooMany => 'Хүсэлт хэт олон байна. Түр хүлээгээд дахин оролдоно уу.';

  @override
  String get tierCertified => 'Баталгаажсан';

  @override
  String get tierPartner => 'Түнш брэнд';

  @override
  String get tierFranchise => 'Ганцаарт OK';

  @override
  String get tierCandidate => 'Нэр дэвшигч';

  @override
  String get kindHonbap => 'Ганц хоол';

  @override
  String get kindHonsul => 'Ганц ундаа';

  @override
  String get kindBoth => 'Хоол ба ундаа';

  @override
  String get cuisineKorean => 'Солонгос';

  @override
  String get cuisineChinese => 'Хятад';

  @override
  String get cuisineJapanese => 'Япон';

  @override
  String get cuisineWestern => 'Европ';

  @override
  String get cuisineSnack => 'Гудамжны хоол';

  @override
  String get cuisineMeat => 'Шарсан мах';

  @override
  String get cuisineChicken => 'Тахиа';

  @override
  String get cuisineBurgerPizza => 'Бургер, пицца';

  @override
  String get cuisineAsian => 'Ази';

  @override
  String get cuisineCafe => 'Кафе, амттан';

  @override
  String get cuisineBar => 'Баар';

  @override
  String get drinkSoju => 'Сожу';

  @override
  String get drinkBeer => 'Пиво';

  @override
  String get drinkMakgeolli => 'Макколли';

  @override
  String get drinkWine => 'Дарс';

  @override
  String get drinkWhisky => 'Виски';

  @override
  String get drinkSake => 'Саке';

  @override
  String get drinkCocktail => 'Коктейль';

  @override
  String get reportNoSolo => 'Ганцаарт тохирохгүй';

  @override
  String get reportClosed => 'Хаагдсан';

  @override
  String get reportMoved => 'Нүүсэн';

  @override
  String get reportOther => 'Бусад';

  @override
  String get shareNever => 'Ширээ хуваалцуулахгүй';

  @override
  String get shareBusyHours => 'Ачаалалтай үед ширээ хуваалцуулж магадгүй';

  @override
  String get shareSometimes => 'Ширээ хуваалцуулж магадгүй';

  @override
  String get rateTwoDown => 'Дахиж очихгүй';

  @override
  String get rateOneDown => 'Өлсөөд өөр сонголтгүй бол л';

  @override
  String get rateOneUp => 'Байнгын зочин болно';

  @override
  String get rateTwoUp => 'Найзаа дагуулж ирнэ. Ийм газар үргэлжлэх ёстой';

  @override
  String get rateTwoDownShort => 'Очихгүй';

  @override
  String get rateOneDownShort => 'Өөр аргагүй бол';

  @override
  String get rateOneUpShort => 'Байнгын газар';

  @override
  String get rateTwoUpShort => 'Найзтайгаа';

  @override
  String get genderF => 'Эмэгтэй';

  @override
  String get genderM => 'Эрэгтэй';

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
