// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'ค้นหา';

  @override
  String get tabRecommend => 'แนะนำให้คุณ';

  @override
  String get tabMy => 'บันทึกของฉัน';

  @override
  String get tabOwner => 'เจ้าของร้าน';

  @override
  String get language => 'ภาษา';

  @override
  String get langSystem => 'ตามอุปกรณ์';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'ยกเลิก';

  @override
  String get confirm => 'ตกลง';

  @override
  String get close => 'ปิด';

  @override
  String get retry => 'ลองอีกครั้ง';

  @override
  String get onboardTitle => 'เฉพาะร้านที่ไปคนเดียวได้สบายใจ';

  @override
  String get onboardSub => 'ร้านที่ได้รับการรับรองสัญญาไว้ 3 ข้อนี้ ร้านอื่นๆ เป็นร้านที่น่าจะไปคนเดียวได้ดี';

  @override
  String get principleSeatTitle => 'นั่งได้ทุกที่';

  @override
  String get principleSeatBody => 'ลูกค้าคนเดียวนั่งโต๊ะ 2 หรือ 4 ที่ได้ถ้าว่าง ร้านที่อาจขอให้นั่งร่วมโต๊ะจะแจ้งไว้ก่อน';

  @override
  String get principleMealTitle => 'สั่ง 1 ที่ก็จัดเต็ม';

  @override
  String get principleMealBody => 'รับออร์เดอร์ 1 ที่ ร้านที่ให้เครื่องเคียงน้อยลงจะแจ้งไว้ก่อน';

  @override
  String get principleRespectTitle => 'ไม่ต้องเกรงใจ';

  @override
  String get principleRespectBody => 'ไม่มีใครเร่งหรือขอให้คุณย้ายที่';

  @override
  String get onboardLocation => 'อนุญาตตำแหน่งเพื่อรับคำแนะนำร้านใกล้ๆ ขณะเปิดแอป หากอยู่ใกล้ร้านเกิน 10 นาที จะบันทึกเป็น \"ไปแล้ว\" อัตโนมัติ ลบได้ทุกเมื่อในบันทึกของฉัน';

  @override
  String get start => 'เริ่มต้น';

  @override
  String get roleTitle => 'คุณจะใช้แอปแบบไหน?';

  @override
  String get roleCustomer => 'เริ่มในฐานะลูกค้า';

  @override
  String get roleCustomerBody => 'ไม่ต้องสมัคร คะแนนและบันทึกเก็บบนเซิร์ฟเวอร์ด้วยรหัสอุปกรณ์แบบไม่ระบุชื่อ และลบทั้งหมดได้ในบันทึกของฉัน';

  @override
  String get roleOwner => 'เข้าสู่ระบบ/สมัครสำหรับเจ้าของร้าน';

  @override
  String get roleOwnerBody => 'ลงทะเบียนร้านด้วยใบทะเบียนพาณิชย์ และซื้อตำแหน่งผู้สนับสนุน';

  @override
  String get ownerLoginTitle => 'เข้าสู่ระบบเจ้าของร้าน';

  @override
  String get ownerSignupTitle => 'สมัครเจ้าของร้าน';

  @override
  String get email => 'อีเมล';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get passwordHint => 'อย่างน้อย 8 ตัวอักษร';

  @override
  String get ownerName => 'ชื่อหรือชื่อร้าน';

  @override
  String get phone => 'เบอร์โทร';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get signUp => 'สมัคร';

  @override
  String get switchToSignup => 'ยังไม่มีบัญชี · สมัคร';

  @override
  String get switchToLogin => 'มีบัญชีแล้ว · เข้าสู่ระบบ';

  @override
  String get loginFailed => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get emailExists => 'อีเมลนี้ลงทะเบียนแล้ว';

  @override
  String authFailed(String error) {
    return 'เข้าสู่ระบบไม่ได้: $error';
  }

  @override
  String get ownerTerms => 'เมื่อสมัคร ถือว่าคุณยินยอมให้ตรวจสอบข้อมูลธุรกิจกับกรมสรรพากรเกาหลี';

  @override
  String get ownerHomeTitle => 'เจ้าของร้าน';

  @override
  String get howItWorks => 'ลงทะเบียนร้าน (ฟรี) → ตรวจใบทะเบียนพาณิชย์อัตโนมัติ → เมื่ออนุมัติแล้ว ร้านจะขึ้นบนแผนที่เป็นร้าน \"รับรองกินคนเดียว\"';

  @override
  String get myStores => 'ร้านของฉัน';

  @override
  String get noStores => 'ยังไม่มีร้านที่ลงทะเบียน แค่อัปโหลดรูปใบทะเบียนพาณิชย์ ร้านจะขึ้นแผนที่ภายในไม่กี่นาที';

  @override
  String get registerStore => 'ลงทะเบียนร้าน';

  @override
  String get free => 'ฟรี';

  @override
  String get sponsorBuy => 'ซื้อตำแหน่งผู้สนับสนุน';

  @override
  String sponsoredUntil(String date) {
    return 'ผู้สนับสนุนถึง $date';
  }

  @override
  String get notSponsored => 'ไม่ใช่ผู้สนับสนุน';

  @override
  String get registrationsHeader => 'คำขอลงทะเบียน';

  @override
  String get ordersHeader => 'ประวัติการชำระเงิน';

  @override
  String get orderPaid => 'ชำระแล้ว';

  @override
  String get orderPending => 'ยังไม่ชำระ';

  @override
  String get orderFailed => 'ล้มเหลว';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String get deleteAccountBody => 'อีเมล รหัสผ่าน ชื่อ เบอร์โทร คำขอลงทะเบียน (รวมรูปใบทะเบียนพาณิชย์และเมนู) และคำขอโฆษณาจะถูกลบทันทีและกู้คืนไม่ได้ ร้านที่อนุมัติแล้วยังอยู่บนแผนที่ แต่จะไม่เชื่อมกับบัญชีนี้อีก ประวัติการชำระเงินจะเก็บไว้ตามระยะเวลาที่กฎหมายกำหนด';

  @override
  String get deleteAccountDone => 'ลบบัญชีแล้ว';

  @override
  String get deleteAccountFailed => 'ลบไม่สำเร็จ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get termsOfUse => 'ข้อกำหนดการใช้งาน';

  @override
  String get support => 'ติดต่อเรา';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get adInquiry => 'ปรึกษาโฆษณาคูปองและ Instagram';

  @override
  String loggedInAs(String email) {
    return 'เข้าสู่ระบบเป็น $email';
  }

  @override
  String get payTitle => 'ซื้อตำแหน่งผู้สนับสนุน';

  @override
  String get chooseStore => 'ร้านไหน?';

  @override
  String get chooseProduct => 'แพ็กเกจ';

  @override
  String get duration => 'ระยะเวลา';

  @override
  String monthsN(int n) {
    return '$n เดือน';
  }

  @override
  String perMonth(String price) {
    return '$price/เดือน';
  }

  @override
  String total(String amount) {
    return 'ยอดชำระ $amount';
  }

  @override
  String get payNow => 'ชำระเงิน';

  @override
  String get payOpening => 'เปิดหน้าชำระเงินในเบราว์เซอร์แล้ว ชำระเสร็จแล้วกลับมาที่นี่';

  @override
  String get payWaiting => 'กำลังตรวจสอบการชำระเงิน…';

  @override
  String get payDone => 'ชำระเงินเรียบร้อย ตำแหน่งผู้สนับสนุนเริ่มแสดงแล้ว';

  @override
  String payFailed(String reason) {
    return 'ชำระเงินไม่สำเร็จ: $reason';
  }

  @override
  String get payNeedStore => 'ต้องลงทะเบียนร้านและได้รับอนุมัติก่อน';

  @override
  String get payTestNote => 'ตอนนี้เป็นโหมดทดสอบ (ไม่มีการเรียกเก็บเงินจริง)';

  @override
  String get priceOnRequest => 'สอบถามราคา';

  @override
  String get sponsorExplain => 'ร้านผู้สนับสนุนจะแสดงก่อนในการค้นหาและคำแนะนำ และมีป้าย \"ผู้สนับสนุน\" เสมอ ไม่ปะปนกับอันดับคะแนนของลูกค้า';

  @override
  String get searchHint => 'ค้นหาร้าน เมนู ย่าน หรือสถานี';

  @override
  String get placesHeader => 'สถานที่';

  @override
  String get storesHeader => 'ร้าน';

  @override
  String get noStoresYet => 'ยังไม่มีร้านที่ตรงเงื่อนไข';

  @override
  String searchNothing(String q) {
    return 'ไม่พบผลลัพธ์สำหรับ \"$q\"';
  }

  @override
  String get filterHonbap => 'กินคนเดียว';

  @override
  String get filterHonsul => 'ดื่มคนเดียว';

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get registerMyStore => 'ลงทะเบียนร้านของเรา';

  @override
  String get sponsored => 'ผู้สนับสนุน';

  @override
  String get visitedBefore => 'เคยไปแล้ว';

  @override
  String menuMatch(String menu) {
    return 'เมนู: $menu';
  }

  @override
  String get mapNeedsKey => 'ใส่ Naver Map Client ID เพื่อแสดงแผนที่ที่นี่\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'คำสัญญากินคนเดียว';

  @override
  String get soloMenu => 'เมนู 1 ที่';

  @override
  String get approx => 'ประมาณ ';

  @override
  String get estimateNote => 'ราคาที่มีคำว่า \"ประมาณ\" เป็นราคาประเมินที่ร้านยังไม่ยืนยัน อาจต่างจากราคาจริง';

  @override
  String get ourRatings => 'คะแนนจากลูกค้าเรา';

  @override
  String get naverReviews => 'ดูรีวิวบน Naver';

  @override
  String get directions => 'นำทาง';

  @override
  String get didYouVisit => 'ไปมาแล้วหรือยัง?';

  @override
  String get myRating => 'คะแนนของฉัน (แตะเพื่อเปลี่ยน)';

  @override
  String get markVisited => 'บันทึกว่าไปแล้ว';

  @override
  String get markedVisited => 'บันทึกว่าไปแล้ว (แตะเพื่อลบ)';

  @override
  String get visitedSaved => 'บันทึกว่าไปแล้ว';

  @override
  String get visitedRemoved => 'ลบบันทึกแล้ว';

  @override
  String get reportButton => 'ร้านนี้ไปคนเดียวไม่ได้ หรือปิดไปแล้ว';

  @override
  String get reportWhat => 'มีปัญหาอะไร?';

  @override
  String reportDone(String reason, int n) {
    return 'รับแจ้งแล้ว ($reason $n ครั้ง) จะตรวจสอบและอัปเดต';
  }

  @override
  String get preCertCandidate => 'ร้านนี้ยังไม่ได้รับการรับรอง แสดงเป็นตัวเลือกเพราะมีคนค้นหาด้วยคำว่า \"กินคนเดียว\" ถ้าไม่ใช่ แจ้งเราด้านล่าง';

  @override
  String get preCertFranchise => 'ร้านนี้ยังไม่ได้รับการรับรอง แต่มีลูกค้าคนเดียวมากจึงแสดงไว้ด้วย';

  @override
  String get seat => 'ที่นั่ง';

  @override
  String get seatPromise => 'นั่งได้ทุกที่';

  @override
  String get meal => 'อาหาร';

  @override
  String get mealPromise => 'สั่ง 1 ที่ก็จัดเต็ม';

  @override
  String get sameForSolo => 'สั่งคนเดียวก็ได้เหมือนกัน';

  @override
  String get service => 'การบริการ';

  @override
  String get servicePromise => 'ไม่ต้องเกรงใจ';

  @override
  String get headsUp => 'แจ้งล่วงหน้า: {note}';

  @override
  String get noRatingsYet => 'ยังไม่มีคะแนน';

  @override
  String ratingLine(String avg, int n) {
    return '$avg คะแนน · $n รีวิว';
  }

  @override
  String howWasIt(String name) {
    return '$name เป็นยังไงบ้าง?';
  }

  @override
  String get tapOnce => 'แตะครั้งเดียวพอ ให้คะแนนครั้งแรกรับ 100p';

  @override
  String get later => 'ไว้ทีหลัง';

  @override
  String get recTitle => 'วันนี้จะไปกินคนเดียวที่ไหนดี?';

  @override
  String get recSub => 'ดูจากช่วงราคาที่คุณกินประจำ ระยะทาง คะแนน และร้านที่เคยไป ภายใน 3 กม.';

  @override
  String get surpriseButton => 'ไม่รู้จะกินอะไร';

  @override
  String get byScore => 'เรียงตามคะแนน';

  @override
  String get all => 'ทั้งหมด';

  @override
  String recError(String error) {
    return 'โหลดคำแนะนำไม่ได้: $error';
  }

  @override
  String get recEmpty => 'ยังไม่มีร้านที่ลงทะเบียนในบริเวณใกล้เคียง';

  @override
  String get profileTitle => 'ดูร้านที่คนคล้ายคุณไปด้วย (ไม่บังคับ)';

  @override
  String get similarTooltip => 'คำแนะนำจากคนที่คล้ายฉัน';

  @override
  String soloMenuPrice(String price) {
    return 'เมนู 1 ที่ ประมาณ $price';
  }

  @override
  String get myTitle => 'บันทึกกินคนเดียวของฉัน';

  @override
  String get points => 'คะแนนสะสม';

  @override
  String get ratings => 'รีวิว';

  @override
  String get visits => 'ไปแล้ว';

  @override
  String get badge => 'เหรียญ';

  @override
  String get notYet => 'ยังไม่มี';

  @override
  String get pointsNote => 'ให้คะแนนร้านครั้งแรกรับ 100p ต่อร้าน รับเหรียญและโบนัสเมื่อรีวิวครบ 5 · 20 · 50 ร้าน';

  @override
  String get favorites => 'แผนที่ร้านประจำ (👍 ขึ้นไป)';

  @override
  String get favoritesEmpty => 'ยังไม่มี กด 👍 ให้ร้านที่ไปมาแล้ว จะมาแสดงที่นี่';

  @override
  String get notAgain => 'ร้านที่จะไม่ไปอีก';

  @override
  String get visitsHeader => 'ไปแล้ว (บันทึกอัตโนมัติด้วย GPS)';

  @override
  String get visitsNote => 'บันทึกร้านที่ใกล้ที่สุดขณะเปิดแอป ถ้าผิด แตะ ✕ เพื่อลบ จะลบออกจากเซิร์ฟเวอร์ด้วย';

  @override
  String get auto => 'อัตโนมัติ';

  @override
  String get manual => 'เอง';

  @override
  String get areYouOwner => 'คุณเป็นเจ้าของร้านใช่ไหม?';

  @override
  String get ownerArea => 'หน้าเจ้าของร้าน';

  @override
  String get adRequest => 'ขอลงโฆษณา';

  @override
  String get registerTitle => 'ลงทะเบียนร้านของเรา';

  @override
  String get myRegistrations => 'คำขอของฉัน';

  @override
  String get promise3 => 'คำสัญญากินคนเดียว 3 ข้อ';

  @override
  String get promise3Body => '① ต้อนรับลูกค้าคนเดียวทุกที่นั่ง ② สั่ง 1 ที่ก็จัดเต็ม (แจ้งล่วงหน้าถ้ามีอะไรต่าง) ③ ไม่ทำให้ลูกค้าเกรงใจ';

  @override
  String get storeName => 'ชื่อร้าน';

  @override
  String get phoneOptional => 'เบอร์โทร (ไม่บังคับ)';

  @override
  String get kind => 'ประเภท';

  @override
  String get cuisinesMulti => 'ประเภทอาหาร (เลือกได้หลายข้อ)';

  @override
  String get drinksMulti => 'เครื่องดื่ม (เลือกได้หลายข้อ)';

  @override
  String get seatQuestion => 'ที่นั่ง — ช่วงร้านแน่น อาจขอให้นั่งร่วมโต๊ะไหม?';

  @override
  String get shareNoteHint => 'ช่วงเวลาและโต๊ะไหน (เช่น มื้อกลางวันวันธรรมดา โต๊ะ 4 ที่)';

  @override
  String get soloNoteHint => 'สิ่งที่ต่างไปเมื่อสั่ง 1 ที่ (เช่น เครื่องเคียง 4 → 3 อย่าง) ถ้าไม่มีให้เว้นว่าง';

  @override
  String get bizDocRequired => 'รูปใบทะเบียนพาณิชย์ (จำเป็น)';

  @override
  String get bizDocNote => 'รูปจะถูกอัปโหลดไปยังเซิร์ฟเวอร์ ระบบจะอ่านเลขทะเบียน ชื่อร้าน และชื่อเจ้าของอัตโนมัติ แล้วตรวจกับข้อมูลกรมสรรพากรเกาหลีก่อนอนุมัติ รูปเก็บแบบส่วนตัว ใช้เพื่อตรวจสอบเท่านั้น และจะถูกลบเมื่อคุณลบบัญชี';

  @override
  String get bizDocUpload => 'อัปโหลดใบทะเบียนพาณิชย์';

  @override
  String get menuPhotosOptional => 'รูปเมนู (ไม่บังคับ, หลายรูปได้)';

  @override
  String get menuPhotosNote => 'เราจะอ่านชื่อเมนูและราคา เพื่อใช้แสดง \"เมนู 1 ที่\" และคำแนะนำ';

  @override
  String get submitRegister => 'ส่งคำขอ';

  @override
  String get registering => 'กำลังอัปโหลด…';

  @override
  String get registerFree => 'ลงทะเบียนฟรี เมื่อร้านมีคะแนนรีวิวถึงจำนวนหนึ่ง อาจมีค่าสมาชิก และจะแจ้งให้ทราบล่วงหน้า';

  @override
  String get needNameAndDoc => 'ต้องมีชื่อร้านและรูปใบทะเบียนพาณิชย์';

  @override
  String get accepted => 'รับเรื่องแล้ว';

  @override
  String get acceptedBody => 'เราจะตรวจใบทะเบียนพาณิชย์ ปกติร้านจะขึ้นแผนที่ภายในไม่กี่นาที ดูผลได้ที่ \"คำขอของฉัน\" ด้านล่าง';

  @override
  String registerFailed(String error) {
    return 'ส่งไม่สำเร็จ: $error';
  }

  @override
  String get takePhoto => 'ถ่ายรูป';

  @override
  String get fromGallery => 'เลือกจากอัลบั้ม';

  @override
  String get regApproved => 'อนุมัติแล้ว · ขึ้นแผนที่แล้ว';

  @override
  String regRejected(String reason) {
    return 'ถูกปฏิเสธ · $reason';
  }

  @override
  String get regError => 'กำลังตรวจสอบ (ลองใหม่หลังเกิดข้อผิดพลาด)';

  @override
  String get regPending => 'กำลังตรวจสอบ · ปกติเสร็จในไม่กี่นาที';

  @override
  String get adTitle => 'ขอลงโฆษณา';

  @override
  String get adWhich => 'ต้องการโฆษณาแบบไหน?';

  @override
  String get adPlanTopLocal => 'ตำแหน่งบนสุดร่วมกันในย่าน';

  @override
  String get adPlanTopLocalDesc => 'ร้านในย่านเดียวกัน 5–10 ร้านผลัดกันขึ้นบนสุดของ \"กินอะไรดี?\" และผลการค้นหา ราคาถูกที่สุด';

  @override
  String get adPlanTopSolo => 'ตำแหน่งบนสุดเฉพาะร้าน';

  @override
  String get adPlanTopSoloDesc => 'เฉพาะร้านคุณอยู่บนสุดของการค้นหาและคำแนะนำ พร้อมป้าย \"ผู้สนับสนุน\"';

  @override
  String get adPlanCoupon => 'คูปองส่วนลด';

  @override
  String get adPlanCouponDesc => 'ติดคูปองในหน้าร้าน ลูกค้าแลกด้วยแต้มรีวิว';

  @override
  String get adPlanInsta => 'รับทำโฆษณา Instagram ในพื้นที่';

  @override
  String get adPlanInstaDesc => 'เราจัดทำและลงโฆษณา Instagram แบบเจาะพื้นที่ เช่น \"ร้านกินดื่มคนเดียวย่าน ○○\" ให้คุณ';

  @override
  String get period => 'ระยะเวลา';

  @override
  String get contact => 'ช่องทางติดต่อ (โทรศัพท์หรืออีเมล)';

  @override
  String get noteOptional => 'ข้อความ (ไม่บังคับ)';

  @override
  String get submit => 'ส่งคำขอ';

  @override
  String get sending => 'กำลังส่ง…';

  @override
  String get adNote => 'ร้านผู้สนับสนุนจะมีป้าย \"ผู้สนับสนุน\" และไม่ปะปนกับคะแนนลูกค้าหรืออันดับการรับรอง เราจะแจ้งราคาเมื่อติดต่อกลับ';

  @override
  String get adAccepted => 'ส่งคำขอแล้ว';

  @override
  String get adAcceptedBody => 'เราจะติดต่อกลับภายใน 1 วัน เพื่อกำหนดราคาและวันเริ่ม และแจ้งวิธีชำระเงินตอนนั้น';

  @override
  String get adNeedNameContact => 'กรุณากรอกชื่อร้านและช่องทางติดต่อ';

  @override
  String adFailed(String error) {
    return 'ส่งคำขอไม่สำเร็จ: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'รับรอง$kind';
  }

  @override
  String badgePartner(String kind) {
    return 'แบรนด์พันธมิตร · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'ตัวเลือก$kind';
  }

  @override
  String get myLocation => 'ตำแหน่งของฉัน';

  @override
  String get locationDenied => 'สิทธิ์ตำแหน่งปิดอยู่ จึงหาตำแหน่งปัจจุบันไม่ได้ โปรดอนุญาตในการตั้งค่า';

  @override
  String get locationOff => 'บริการตำแหน่งปิดอยู่ โปรดเปิดในการตั้งค่า';

  @override
  String get locationFailed => 'หาตำแหน่งปัจจุบันไม่ได้ ลองแตะอีกครั้งในอีกสักครู่';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get findNearby => 'หาร้านใกล้ๆ';

  @override
  String get noStoresHint => 'ลองเลื่อนแผนที่หรือลดตัวกรอง';

  @override
  String get deleteMyData => 'ลบบันทึกทั้งหมดของฉัน';

  @override
  String get deleteMyDataBody => 'คะแนน บันทึกการไป แต้ม เพศ และช่วงอายุของคุณจะถูกลบจากเซิร์ฟเวอร์ทั้งหมดและกู้คืนไม่ได้';

  @override
  String get deleteMyDataDone => 'ลบบันทึกทั้งหมดแล้ว';

  @override
  String get loadFailed => 'โหลดไม่ได้ โปรดตรวจสอบการเชื่อมต่อ';

  @override
  String get ownerSignIn => 'เข้าสู่ระบบ/สมัครสำหรับเจ้าของร้าน';

  @override
  String get ownerGate => 'เข้าสู่ระบบเพื่อลงทะเบียนและจัดการร้าน ลงทะเบียนฟรี';

  @override
  String get agreeTerms => 'ฉันยอมรับข้อกำหนดการใช้งานและนโยบายความเป็นส่วนตัว';

  @override
  String get needAgree => 'โปรดยอมรับข้อกำหนดและนโยบายความเป็นส่วนตัว';

  @override
  String get soloMainLegend => '👍 = เมนูหลักที่เหมาะกินคนเดียว';

  @override
  String get noRatingsHint => 'ยังไม่มีคะแนน ถ้าเคยไปแล้ว ช่วยให้คะแนนเป็นคนแรก';

  @override
  String get navDefault => 'แผนที่เริ่มต้น';

  @override
  String get tooMany => 'มีคำขอมากเกินไป โปรดลองใหม่ภายหลัง';

  @override
  String get tierCertified => 'รับรองกินคนเดียว';

  @override
  String get tierPartner => 'แบรนด์พันธมิตร';

  @override
  String get tierFranchise => 'กินคนเดียว OK';

  @override
  String get tierCandidate => 'ร้านตัวเลือก';

  @override
  String get kindHonbap => 'กินคนเดียว';

  @override
  String get kindHonsul => 'ดื่มคนเดียว';

  @override
  String get kindBoth => 'กินดื่มคนเดียว';

  @override
  String get cuisineKorean => 'อาหารเกาหลี';

  @override
  String get cuisineChinese => 'อาหารจีน';

  @override
  String get cuisineJapanese => 'อาหารญี่ปุ่น';

  @override
  String get cuisineWestern => 'อาหารตะวันตก';

  @override
  String get cuisineSnack => 'สตรีทฟู้ดเกาหลี';

  @override
  String get cuisineMeat => 'เนื้อย่าง';

  @override
  String get cuisineChicken => 'ไก่ทอด';

  @override
  String get cuisineBurgerPizza => 'เบอร์เกอร์·พิซซ่า';

  @override
  String get cuisineAsian => 'อาหารเอเชีย';

  @override
  String get cuisineCafe => 'คาเฟ่·ของหวาน';

  @override
  String get cuisineBar => 'ร้านเหล้า';

  @override
  String get drinkSoju => 'โซจู';

  @override
  String get drinkBeer => 'เบียร์';

  @override
  String get drinkMakgeolli => 'มักกอลลี';

  @override
  String get drinkWine => 'ไวน์';

  @override
  String get drinkWhisky => 'วิสกี้';

  @override
  String get drinkSake => 'สาเก';

  @override
  String get drinkCocktail => 'ค็อกเทล';

  @override
  String get reportNoSolo => 'ไปคนเดียวไม่ได้';

  @override
  String get reportClosed => 'ร้านปิดแล้ว';

  @override
  String get reportMoved => 'ร้านย้ายแล้ว';

  @override
  String get reportOther => 'อื่นๆ';

  @override
  String get shareNever => 'ไม่ขอให้นั่งร่วมโต๊ะ';

  @override
  String get shareBusyHours => 'ขอนั่งร่วมโต๊ะเฉพาะช่วงแน่น';

  @override
  String get shareSometimes => 'อาจขอให้นั่งร่วมโต๊ะ';

  @override
  String get rateTwoDown => 'จะไม่ไปอีก';

  @override
  String get rateOneDown => 'ถ้าหิวและไม่มีทางเลือกก็กินได้';

  @override
  String get rateOneUp => 'จะมาเป็นลูกค้าประจำ';

  @override
  String get rateTwoUp => 'จะพาเพื่อนมา ร้านแบบนี้ต้องอยู่ต่อไป';

  @override
  String get rateTwoDownShort => 'ไม่ไปอีก';

  @override
  String get rateOneDownShort => 'ถ้าไม่มีทางเลือก';

  @override
  String get rateOneUpShort => 'ร้านประจำ';

  @override
  String get rateTwoUpShort => 'พาเพื่อนมา';

  @override
  String get genderF => 'หญิง';

  @override
  String get genderM => 'ชาย';

  @override
  String get age10s => 'วัยรุ่น';

  @override
  String get age20s => 'วัย 20';

  @override
  String get age30s => 'วัย 30';

  @override
  String get age40s => 'วัย 40';

  @override
  String get age50s => 'วัย 50';

  @override
  String get age60s => '60 ปีขึ้นไป';
}
