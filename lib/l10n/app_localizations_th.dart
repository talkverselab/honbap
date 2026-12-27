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
  String get tabRecommend => 'แนะนำ';

  @override
  String get tabMy => 'บันทึกของฉัน';

  @override
  String get tabOwner => 'เจ้าของร้าน';

  @override
  String get language => 'ภาษา';

  @override
  String get langSystem => 'ตามระบบ';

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
  String get onboardTitle => 'เฉพาะร้านที่ต้อนรับคนมากินคนเดียว';

  @override
  String get onboardSub =>
      'ร้านที่ได้รับการรับรองสัญญาว่าจะทำ 3 ข้อนี้ ร้านอื่นๆ เป็นร้านแนะนำที่ดูเหมาะกับการกินข้าวคนเดียว';

  @override
  String get principleSeatTitle => 'นั่งได้ทุกที่';

  @override
  String get principleSeatBody =>
      'คนที่มาคนเดียวนั่งโต๊ะ 2 หรือ 4 ที่นั่งได้ถ้าว่าง ร้านที่อาจขอให้นั่งร่วมโต๊ะจะแจ้งไว้ล่วงหน้า';

  @override
  String get principleMealTitle => 'สั่ง 1 ที่ได้เต็มอิ่ม';

  @override
  String get principleMealBody =>
      'สั่งอาหาร 1 ที่ได้ ร้านที่ให้เครื่องเคียงน้อยลงจะแจ้งไว้ล่วงหน้า';

  @override
  String get principleRespectTitle => 'ไม่กดดัน';

  @override
  String get principleRespectBody => 'ไม่มีใครเร่งหรือขอให้คุณย้ายที่';

  @override
  String get onboardLocation =>
      'อนุญาตตำแหน่งเพื่อรับคำแนะนำร้านใกล้คุณ ขณะเปิดแอป ถ้าอยู่ใกล้ร้านเกิน 10 นาที ระบบจะบันทึกว่า \"เคยไป\" — ลบได้ทุกเมื่อในบันทึกของฉัน';

  @override
  String get start => 'เริ่มใช้งาน';

  @override
  String get roleTitle => 'คุณจะใช้แอปแบบไหน?';

  @override
  String get roleCustomer => 'ฉันเป็นลูกค้า';

  @override
  String get roleCustomerBody =>
      'ไม่ต้องสมัคร คะแนนและการเยี่ยมชมจะเก็บบนเซิร์ฟเวอร์ของเราด้วยรหัสอุปกรณ์แบบไม่ระบุตัวตน และลบทั้งหมดได้ในบันทึกของฉัน';

  @override
  String get roleOwner => 'เข้าสู่ระบบเจ้าของร้าน';

  @override
  String get roleOwnerBody =>
      'ลงทะเบียนร้านด้วยใบทะเบียนพาณิชย์ และจัดการเมนูกับ QR โค้ด';

  @override
  String get ownerLoginTitle => 'เข้าสู่ระบบเจ้าของร้าน';

  @override
  String get ownerSignupTitle => 'สมัครสมาชิกเจ้าของร้าน';

  @override
  String get email => 'อีเมล';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get passwordHint => '8 ตัวอักษรขึ้นไป';

  @override
  String get ownerName => 'ชื่อหรือชื่อร้าน';

  @override
  String get phone => 'โทรศัพท์';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get signUp => 'สมัครสมาชิก';

  @override
  String get switchToSignup => 'ยังไม่มีบัญชี · สมัครสมาชิก';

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
  String get ownerTerms =>
      'เมื่อสมัคร ถือว่าคุณยินยอมให้ตรวจสอบข้อมูลธุรกิจกับกรมสรรพากรเกาหลี';

  @override
  String get ownerHomeTitle => 'เจ้าของร้าน';

  @override
  String get howItWorks =>
      'ลงทะเบียนร้าน (ฟรี) → ระบบตรวจใบทะเบียนพาณิชย์อัตโนมัติ → เมื่ออนุมัติแล้ว ร้านจะขึ้นบนแผนที่ในฐานะร้านที่รับรองว่าเป็นมิตรกับคนมาคนเดียว';

  @override
  String get myStores => 'ร้านของฉัน';

  @override
  String get noStores =>
      'ยังไม่มีร้าน อัปโหลดรูปใบทะเบียนพาณิชย์ แล้วร้านจะขึ้นภายในไม่กี่นาที';

  @override
  String get registerStore => 'ลงทะเบียนร้าน';

  @override
  String get free => 'ฟรี';

  @override
  String get sponsorBuy => 'ซื้อตำแหน่งสปอนเซอร์';

  @override
  String sponsoredUntil(String date) {
    return 'สปอนเซอร์ถึง $date';
  }

  @override
  String get notSponsored => 'ไม่มีสปอนเซอร์';

  @override
  String get registrationsHeader => 'คำขอลงทะเบียน';

  @override
  String get ordersHeader => 'การชำระเงิน';

  @override
  String get orderPaid => 'ชำระแล้ว';

  @override
  String get orderPending => 'รอดำเนินการ';

  @override
  String get orderFailed => 'ไม่สำเร็จ';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String get deleteAccountBody =>
      'อีเมล รหัสผ่าน ชื่อ เบอร์โทร คำขอลงทะเบียน (รวมรูปใบทะเบียนพาณิชย์และรูปเมนู) และคำขอโฆษณาจะถูกลบทันทีและกู้คืนไม่ได้ ร้านที่อนุมัติแล้วยังอยู่บนแผนที่ แต่จะไม่เชื่อมกับบัญชีนี้อีก ประวัติการชำระเงินจะเก็บไว้ตามระยะเวลาที่กฎหมายกำหนด';

  @override
  String get deleteAccountDone => 'ลบบัญชีแล้ว';

  @override
  String get deleteAccountFailed =>
      'ลบบัญชีไม่ได้ โปรดลองใหม่อีกครั้งในอีกสักครู่';

  @override
  String get privacyPolicy => 'ความเป็นส่วนตัว';

  @override
  String get termsOfUse => 'ข้อกำหนด';

  @override
  String get support => 'ช่วยเหลือ';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get adInquiry => 'สอบถามโฆษณาคูปองและอินสตาแกรม';

  @override
  String loggedInAs(String email) {
    return 'เข้าสู่ระบบในชื่อ $email';
  }

  @override
  String get payTitle => 'ตำแหน่งสปอนเซอร์';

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
    return 'รวม $amount';
  }

  @override
  String get payNow => 'ชำระเงิน';

  @override
  String get payOpening =>
      'เปิดหน้าชำระเงินในเบราว์เซอร์แล้ว ชำระเสร็จแล้วกลับมาที่นี่';

  @override
  String get payWaiting => 'กำลังรอการชำระเงิน…';

  @override
  String get payDone => 'ชำระเงินแล้ว ตำแหน่งสปอนเซอร์เริ่มแสดงแล้ว';

  @override
  String payFailed(String reason) {
    return 'ชำระเงินไม่สำเร็จ: $reason';
  }

  @override
  String get payNeedStore => 'โปรดลงทะเบียนร้านและรอการอนุมัติก่อน';

  @override
  String get payTestNote => 'โหมดทดสอบการชำระเงิน — ไม่มีการเรียกเก็บเงินจริง';

  @override
  String get priceOnRequest => 'สอบถามราคา';

  @override
  String get sponsorExplain =>
      'ร้านสปอนเซอร์จะแสดงก่อนในการค้นหาและคำแนะนำ โดยมีป้าย \"สปอนเซอร์\" เสมอ และไม่ปนกับคะแนนจากลูกค้า';

  @override
  String get searchHint => 'ร้าน เมนู ย่าน หรือสถานี';

  @override
  String get placesHeader => 'สถานที่';

  @override
  String get storesHeader => 'ร้าน';

  @override
  String get noStoresYet => 'ยังไม่มีร้านที่ตรงกัน';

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
  String get registerMyStore => 'ลงทะเบียนร้านของฉัน';

  @override
  String get sponsored => 'สปอนเซอร์';

  @override
  String get visitedBefore => 'เคยไปแล้ว';

  @override
  String menuMatch(String menu) {
    return 'เมนู: $menu';
  }

  @override
  String get mapNeedsKey =>
      'ใส่ Naver Map Client ID เพื่อแสดงแผนที่ที่นี่\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'คำสัญญาสำหรับคนมาคนเดียว';

  @override
  String get soloMenu => 'เมนูสำหรับ 1 คน';

  @override
  String get approx => 'ประมาณ ';

  @override
  String get estimateNote =>
      'ราคาที่มีคำว่า \"ประมาณ\" เป็นราคาคาดการณ์ที่ร้านยังไม่ยืนยัน ราคาจริงอาจต่างออกไป';

  @override
  String get ourRatings => 'คะแนนจากลูกค้า';

  @override
  String get naverReviews => 'รีวิว Naver';

  @override
  String get directions => 'เส้นทาง';

  @override
  String get didYouVisit => 'เคยมาร้านนี้ไหม?';

  @override
  String get myRating => 'คะแนนของฉัน (แตะเพื่อเปลี่ยน)';

  @override
  String get markVisited => 'บันทึกว่าเคยไป';

  @override
  String get markedVisited => 'บันทึกว่าเคยไปแล้ว (แตะเพื่อยกเลิก)';

  @override
  String get visitedSaved => 'บันทึกว่าเคยไปแล้ว';

  @override
  String get visitedRemoved => 'ลบการเยี่ยมชมแล้ว';

  @override
  String get reportButton => 'ไม่เหมาะกับคนมาคนเดียว หรือร้านปิดแล้ว';

  @override
  String get reportWhat => 'มีปัญหาอะไร?';

  @override
  String reportDone(String reason, int n) {
    return 'แจ้งแล้ว ($reason รวม $n ครั้ง) เราจะตรวจสอบและอัปเดต';
  }

  @override
  String get preCertCandidate =>
      'ยังไม่ได้รับการรับรอง แสดงเป็นร้านแนะนำเพราะมีคนค้นหาร้านนี้คู่กับคำว่า \"กินข้าวคนเดียว\" ถ้าไม่ถูกต้อง แจ้งเราด้านล่างได้';

  @override
  String get preCertFranchise =>
      'ยังไม่ได้รับการรับรอง แต่ที่นี่มีคนมากินคนเดียวเป็นปกติ';

  @override
  String get seat => 'ที่นั่ง';

  @override
  String get seatPromise => 'นั่งได้ทุกที่';

  @override
  String get meal => 'อาหาร';

  @override
  String get mealPromise => 'สั่ง 1 ที่ได้เต็มอิ่ม';

  @override
  String get sameForSolo => 'สั่ง 1 ที่ก็ได้เหมือนกัน';

  @override
  String get service => 'บริการ';

  @override
  String get servicePromise => 'ไม่กดดัน';

  @override
  String headsUp(Object note) {
    return 'ข้อควรรู้: $note';
  }

  @override
  String get noRatingsYet => 'ยังไม่มีคะแนน';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n คะแนน';
  }

  @override
  String howWasIt(String name) {
    return '$name เป็นอย่างไรบ้าง?';
  }

  @override
  String get tapOnce => 'แตะครั้งเดียวพอ ให้คะแนนครั้งแรกรับ 100p';

  @override
  String get later => 'ไว้ทีหลัง';

  @override
  String get recTitle => 'วันนี้จะไปกินข้าวคนเดียวที่ไหนดี?';

  @override
  String get recSub =>
      'ในระยะ 3 กม. เราพิจารณาจากช่วงราคาที่คุณกินประจำ ระยะทาง คะแนน และร้านที่คุณเคยไป';

  @override
  String get surpriseButton => 'สุ่มให้หน่อย';

  @override
  String get byScore => 'ตามคะแนน';

  @override
  String get all => 'ทั้งหมด';

  @override
  String recError(String error) {
    return 'โหลดคำแนะนำไม่ได้: $error';
  }

  @override
  String get recEmpty => 'ยังไม่มีร้านที่ลงทะเบียนใกล้ๆ';

  @override
  String get profileTitle => 'ดูร้านที่คนคล้ายคุณไป (ไม่บังคับ)';

  @override
  String get similarTooltip => 'ร้านที่คนคล้ายฉันเลือก';

  @override
  String soloMenuPrice(String price) {
    return 'เมนู 1 คน ประมาณ $price';
  }

  @override
  String get myTitle => 'บันทึกกินคนเดียวของฉัน';

  @override
  String get points => 'คะแนนสะสม';

  @override
  String get ratings => 'การให้คะแนน';

  @override
  String get visits => 'เคยไป';

  @override
  String get badge => 'เหรียญตรา';

  @override
  String get notYet => 'ยังไม่มี';

  @override
  String get pointsNote =>
      'ให้คะแนนร้านแต่ละร้านครั้งแรกรับ 100p และรับเหรียญตราพร้อมโบนัสเมื่อให้คะแนนครบ 5 · 20 · 50 ครั้ง';

  @override
  String get favorites => 'ร้านประจำของฉัน (👍 ขึ้นไป)';

  @override
  String get favoritesEmpty =>
      'ยังไม่มี ให้ 👍 กับร้านที่เคยไป แล้วร้านจะขึ้นที่นี่';

  @override
  String get notAgain => 'ไม่ไปอีก';

  @override
  String get visitsHeader => 'เคยไป (บันทึกอัตโนมัติด้วย GPS)';

  @override
  String get visitsNote =>
      'บันทึกขณะเปิดแอป โดยใช้ร้านที่ใกล้ที่สุด ถ้าผิดร้าน แตะ ✕ — จะถูกลบจากเซิร์ฟเวอร์ด้วย';

  @override
  String get auto => 'อัตโนมัติ';

  @override
  String get manual => 'ด้วยตัวเอง';

  @override
  String get areYouOwner => 'คุณเป็นเจ้าของร้านหรือเปล่า?';

  @override
  String get ownerArea => 'หน้าเจ้าของร้าน';

  @override
  String get adRequest => 'ขอลงโฆษณา';

  @override
  String get registerTitle => 'ลงทะเบียนร้านของฉัน';

  @override
  String get myRegistrations => 'คำขอของฉัน';

  @override
  String get promise3 => '3 คำสัญญาสำหรับคนมาคนเดียว';

  @override
  String get promise3Body =>
      '① ต้อนรับคนมาคนเดียวทุกที่นั่ง ② สั่ง 1 ที่ได้เต็มอิ่ม (มีอะไรต่างให้แจ้งล่วงหน้า) ③ ไม่กดดัน';

  @override
  String get storeName => 'ชื่อร้าน';

  @override
  String get phoneOptional => 'โทรศัพท์ (ไม่บังคับ)';

  @override
  String get kind => 'ประเภท';

  @override
  String get cuisinesMulti => 'ประเภทอาหาร (เลือกได้หลายอย่าง)';

  @override
  String get drinksMulti => 'เครื่องดื่ม (เลือกได้หลายอย่าง)';

  @override
  String get seatQuestion =>
      'ที่นั่ง — ตอนร้านแน่น อาจขอให้คนมาคนเดียวนั่งร่วมโต๊ะไหม?';

  @override
  String get shareNoteHint =>
      'ช่วงเวลาและโต๊ะไหน (เช่น มื้อกลางวันวันธรรมดา โต๊ะ 4 ที่นั่ง)';

  @override
  String get soloNoteHint =>
      'สั่ง 1 ที่แล้วมีอะไรต่าง (เช่น เครื่องเคียง 4 → 3) ถ้าไม่มีให้เว้นว่าง';

  @override
  String get bizDocRequired => 'รูปใบทะเบียนพาณิชย์ (จำเป็น)';

  @override
  String get bizDocNote =>
      'รูปจะถูกอัปโหลดและอ่านอัตโนมัติบนเซิร์ฟเวอร์ของเรา (เลขทะเบียน ชื่อร้าน ชื่อเจ้าของ) แล้วตรวจสอบกับกรมสรรพากรเกาหลี เก็บแบบส่วนตัว ใช้เพื่อตรวจสอบนี้เท่านั้น และลบเมื่อคุณลบบัญชี';

  @override
  String get bizDocUpload => 'อัปโหลดใบทะเบียนพาณิชย์';

  @override
  String get menuPhotosOptional => 'รูปเมนู (ไม่บังคับ ได้หลายรูป)';

  @override
  String get menuPhotosNote =>
      'เราอ่านชื่อเมนูและราคาเพื่อใช้กับ \"เมนูสำหรับ 1 คน\" และคำแนะนำ';

  @override
  String get submitRegister => 'ส่ง';

  @override
  String get registering => 'กำลังอัปโหลด…';

  @override
  String get registerFree =>
      'ลงทะเบียนฟรี เมื่อร้านมีคะแนนถึงจำนวนหนึ่ง เราอาจเริ่มเก็บค่าบริการ — จะแจ้งให้ทราบล่วงหน้า';

  @override
  String get needNameAndDoc => 'ต้องใส่ชื่อร้านและรูปใบทะเบียนพาณิชย์';

  @override
  String get accepted => 'ได้รับแล้ว';

  @override
  String get acceptedBody =>
      'เราจะตรวจใบทะเบียนพาณิชย์ และปกติร้านจะขึ้นภายในไม่กี่นาที ดูผลได้ที่ \"คำขอของฉัน\" ด้านล่าง';

  @override
  String registerFailed(String error) {
    return 'ส่งไม่ได้: $error';
  }

  @override
  String get takePhoto => 'ถ่ายรูป';

  @override
  String get fromGallery => 'เลือกจากคลังภาพ';

  @override
  String get regApproved => 'อนุมัติแล้ว · อยู่บนแผนที่';

  @override
  String regRejected(String reason) {
    return 'ไม่อนุมัติ · $reason';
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
  String get adPlanTopLocal => 'สปอนเซอร์ร่วมในย่าน';

  @override
  String get adPlanTopLocalDesc =>
      'ร้านใกล้กัน 5–10 ร้านสลับกันขึ้นบนสุดของ \"กินอะไรดี?\" และการค้นหา ราคาถูกที่สุด';

  @override
  String get adPlanTopSolo => 'สปอนเซอร์เดี่ยว';

  @override
  String get adPlanTopSoloDesc =>
      'ร้านของคุณร้านเดียวขึ้นบนสุดของการค้นหาและคำแนะนำ พร้อมป้าย \"สปอนเซอร์\"';

  @override
  String get adPlanCoupon => 'คูปองส่วนลด';

  @override
  String get adPlanCouponDesc =>
      'คูปองบนหน้าร้านของคุณ ที่ลูกค้าแลกด้วยคะแนนรีวิว';

  @override
  String get adPlanInsta => 'โฆษณาอินสตาแกรมในพื้นที่';

  @override
  String get adPlanInstaDesc =>
      'เราสร้างและดูแลแคมเปญอินสตาแกรมแบบเจาะพื้นที่ให้คุณ';

  @override
  String get period => 'ระยะเวลา';

  @override
  String get contact => 'ช่องทางติดต่อ (โทรศัพท์หรืออีเมล)';

  @override
  String get noteOptional => 'หมายเหตุ (ไม่บังคับ)';

  @override
  String get submit => 'ส่ง';

  @override
  String get sending => 'กำลังส่ง…';

  @override
  String get adNote =>
      'ร้านสปอนเซอร์จะมีป้าย \"สปอนเซอร์\" และไม่ปนกับคะแนนจากลูกค้าหรืออันดับการรับรอง เราจะแจ้งราคาตอนโทรหา';

  @override
  String get adAccepted => 'ส่งคำขอแล้ว';

  @override
  String get adAcceptedBody =>
      'เราจะติดต่อกลับภายใน 1 วันเพื่อกำหนดราคาและวันเริ่ม และอธิบายวิธีชำระเงิน';

  @override
  String get adNeedNameContact => 'โปรดใส่ชื่อร้านและช่องทางติดต่อ';

  @override
  String adFailed(String error) {
    return 'ส่งไม่ได้: $error';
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
    return 'เป็นมิตรกับคนมาคนเดียว';
  }

  @override
  String badgeCandidate(String kind) {
    return 'ยังไม่ยืนยัน';
  }

  @override
  String get myLocation => 'ตำแหน่งของฉัน';

  @override
  String get locationDenied =>
      'สิทธิ์ตำแหน่งปิดอยู่ เราจึงหาตำแหน่งของคุณไม่ได้ อนุญาตได้ในการตั้งค่า';

  @override
  String get locationOff => 'บริการตำแหน่งปิดอยู่ เปิดได้ในการตั้งค่า';

  @override
  String get locationFailed => 'หาตำแหน่งไม่ได้ ลองใหม่อีกครั้งในอีกสักครู่';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get findNearby => 'หาร้านใกล้ๆ';

  @override
  String get noStoresHint => 'ลองเลื่อนแผนที่หรือลดตัวกรอง';

  @override
  String get deleteMyData => 'ลบบันทึกทั้งหมดของฉัน';

  @override
  String get deleteMyDataBody =>
      'คะแนน การเยี่ยมชม คะแนนสะสม เพศ และช่วงอายุของคุณจะถูกลบจากเซิร์ฟเวอร์และกู้คืนไม่ได้';

  @override
  String get deleteMyDataDone => 'ลบบันทึกทั้งหมดแล้ว';

  @override
  String get loadFailed => 'โหลดไม่ได้ ตรวจสอบการเชื่อมต่อ';

  @override
  String get ownerSignIn => 'เข้าสู่ระบบเจ้าของร้าน';

  @override
  String get ownerGate => 'เข้าสู่ระบบเพื่อลงทะเบียนและจัดการร้าน ลงทะเบียนฟรี';

  @override
  String get agreeTerms => 'ฉันยอมรับข้อกำหนดการใช้งานและนโยบายความเป็นส่วนตัว';

  @override
  String get needAgree => 'โปรดยอมรับข้อกำหนดและนโยบายความเป็นส่วนตัว';

  @override
  String get soloMainLegend => '👍 = เมนูหลักที่เหมาะกับ 1 คน';

  @override
  String get noRatingsHint =>
      'ยังไม่มีคะแนน ถ้าเคยมาแล้ว ช่วยให้คะแนนเป็นคนแรกนะ';

  @override
  String get navDefault => 'แผนที่';

  @override
  String get tooMany => 'มีคำขอมากเกินไป โปรดลองใหม่ภายหลัง';

  @override
  String get reachWalk => 'เดิน';

  @override
  String reachCar(int n) {
    return 'ขับรถ $n นาที';
  }

  @override
  String get reachCarHour => 'ขับรถ 1 ชม.';

  @override
  String etaCar(int n) {
    return 'ขับรถ ~$n นาที';
  }

  @override
  String etaWalk(int n) {
    return 'เดิน ~$n นาที';
  }

  @override
  String get navTransit => 'ขนส่งสาธารณะและเดิน';

  @override
  String get navCar => 'ขับรถ (นำทาง)';

  @override
  String get partnerRequest => 'ขอเป็นพันธมิตร';

  @override
  String get partnerTitle => 'คำขอเป็นพันธมิตร';

  @override
  String get partnerIntro =>
      'ร้านที่สัญญาทำตาม 3 หลักการจะได้รับเครื่องหมาย \"รับรองว่าเป็นมิตรกับคนมาคนเดียว\" และสติกเกอร์ติดประตู ตอนนี้ฟรี เอกสารที่ต้องใช้มีแค่รูปใบทะเบียนพาณิชย์ เราจะอ่านชื่อร้านและที่อยู่จากรูปนั้น';

  @override
  String get partnerP1 =>
      'ที่นั่ง — คนมาคนเดียวนั่งที่ว่างได้ทุกที่ ถ้าอาจขอให้นั่งร่วมโต๊ะ เราจะแจ้งล่วงหน้า';

  @override
  String get partnerP2 =>
      'ปริมาณ — รับสั่ง 1 ที่ ถ้ามีอะไรต่าง จะแจ้งไว้ในเมนูและในแอป';

  @override
  String get partnerP3 => 'บริการ — ไม่กดดัน ไม่เร่ง ต้อนรับเหมือนกันทุกคน';

  @override
  String get partnerPhone => 'โทรศัพท์';

  @override
  String get partnerContact => 'ชื่อผู้ติดต่อ';

  @override
  String get partnerNote => 'ข้อความ (ไม่บังคับ)';

  @override
  String get partnerSubmit => 'ส่งคำขอ';

  @override
  String get partnerNeedAgree => 'โปรดยอมรับทั้ง 3 หลักการ';

  @override
  String partnerDone(String no) {
    return 'หมายเลขคำขอ $no\nทีมงานจะตรวจสอบและอนุมัติ โปรดแจ้งหมายเลขนี้เมื่อติดต่อเรา';
  }

  @override
  String get partnersHeader => 'คำขอเป็นพันธมิตร';

  @override
  String get partnerPending => 'กำลังตรวจสอบ';

  @override
  String get partnerApproved => 'อนุมัติแล้ว';

  @override
  String partnerRejected(String reason) {
    return 'พักไว้ก่อน: $reason';
  }

  @override
  String get partnerFailed => 'ส่งคำขอไม่ได้ โปรดลองใหม่อีกครั้งในอีกสักครู่';

  @override
  String get partnerBizDoc => 'รูปใบทะเบียนพาณิชย์';

  @override
  String get partnerBizHint => 'ถ่ายตรงๆ ให้เห็นตัวหนังสือชัด';

  @override
  String get partnerNeedDoc => 'โปรดใส่รูปใบทะเบียนพาณิชย์และเบอร์โทร';

  @override
  String get qrLink => 'เชื่อมสติกเกอร์ QR';

  @override
  String get qrIntro =>
      'ติดสติกเกอร์แล้วสแกนที่นี่เพื่อเชื่อมกับร้านนี้ สำหรับสติกเกอร์โต๊ะ ให้เลือกหมายเลขก่อน หมายเลขจะเพิ่มขึ้นทีละ 1 หลังสแกนแต่ละครั้ง';

  @override
  String get qrDoor => 'ประตู';

  @override
  String get qrTable => 'โต๊ะ';

  @override
  String get qrCodeHint => 'รหัสสติกเกอร์ 6 ตัว (ถ้ากล้องใช้ไม่ได้)';

  @override
  String get qrLinkManual => 'เชื่อมด้วยรหัส';

  @override
  String get qrNone => 'ยังไม่มีสติกเกอร์ที่เชื่อมไว้';

  @override
  String get qrFail => 'เชื่อมไม่ได้ โปรดตรวจสอบรหัสสติกเกอร์';

  @override
  String qrLinked(String where, String code) {
    return 'เชื่อมกับ$whereแล้ว ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'โต๊ะ $n';
  }

  @override
  String qrScans(String n, String m) {
    return 'สแกน $n ครั้ง · 30 วันล่าสุด $m ครั้ง';
  }

  @override
  String get travelerMode => 'โหมดนักท่องเที่ยว';

  @override
  String get travelerHint =>
      'แสดงอาหารขึ้นชื่อของพื้นที่ก่อน ตามด้วยอาหารเกาหลีที่บล็อกอาหารพูดถึงมากที่สุด';

  @override
  String get googleReviews => 'รีวิว Google Maps';

  @override
  String get countryLabel => 'คุณมาจากประเทศไหน? (ไม่บังคับ)';

  @override
  String get ratingsByCountry => 'คะแนนตามสัญชาติ';

  @override
  String dishFind(String name) {
    return 'หาร้านที่มี$name';
  }

  @override
  String get dishKnownFor => 'อาหารขึ้นชื่อ';

  @override
  String get dishKoreanName => 'ชื่อภาษาเกาหลี';

  @override
  String get dishGuess => 'เดาจากชื่อร้านและประเภทร้าน เมนูจริงอาจต่างออกไป';

  @override
  String get partnerStoreName => 'ชื่อร้าน';

  @override
  String get partnerBizLater =>
      'ไม่ต้องอัปโหลดใบทะเบียนพาณิชย์ตอนนี้ก็ได้ เพิ่มภายหลังได้';

  @override
  String get partnerNeedName => 'กรุณากรอกชื่อร้านและเบอร์โทรศัพท์';

  @override
  String get partnerAddBiz => 'อัปโหลดใบทะเบียนพาณิชย์';

  @override
  String get partnerAddMenu => 'อัปโหลดรูปเมนู';

  @override
  String get partnerAttached => 'อัปโหลดแล้ว';

  @override
  String get closedNow => 'ปิดแล้ว';

  @override
  String get openOnly => 'แสดงเฉพาะร้านที่เปิดอยู่';

  @override
  String showClosed(int n) {
    return 'แสดงร้านที่ปิดแล้วอีก $n ร้าน';
  }

  @override
  String continueWith(String name) {
    return 'ดำเนินการต่อด้วย $name';
  }

  @override
  String get orEmail => 'หรือใช้อีเมล';

  @override
  String get socialAgree =>
      'การดำเนินการต่อถือว่าคุณยอมรับข้อกำหนดการใช้งานและนโยบายความเป็นส่วนตัว';

  @override
  String get loginCancelled => 'ยกเลิกการเข้าสู่ระบบแล้ว';

  @override
  String get viewAsGuest => 'ดูหน้าจอที่ลูกค้าเห็น';

  @override
  String get ownerAlsoGuest =>
      'บัญชีเจ้าของร้านใช้เป็นบัญชีลูกค้าได้ด้วย ลองดูแท็บค้นหา แนะนำ และบันทึกของฉัน';

  @override
  String get menuManage => 'เมนูและคำแปล';

  @override
  String get menuIntro =>
      'เพิ่มเมนูและราคา เราจะค้นชื่อแต่ละเมนูในพจนานุกรมอาหารและแสดงให้ลูกค้าเห็นใน 30 ภาษา';

  @override
  String get menuAdd => 'เพิ่มเมนู';

  @override
  String get menuEdit => 'แก้ไขเมนู';

  @override
  String get menuName => 'ชื่อเมนู (ภาษาเกาหลี)';

  @override
  String get menuPrice => 'ราคา (วอน)';

  @override
  String get menuEnName => 'ชื่อภาษาอังกฤษ (ไม่บังคับ)';

  @override
  String get menuEnHint => 'กรอกหากคำแปลไม่ถูกต้องหรือไม่มีคำแปล';

  @override
  String get menuSolo => 'สั่งคนเดียวได้';

  @override
  String get menuSide => 'เครื่องเคียงหรือเครื่องดื่ม';

  @override
  String get menuSave => 'บันทึกและแปล';

  @override
  String get menuSaved => 'บันทึกแล้ว';

  @override
  String get menuUnsaved => 'คุณมีการเปลี่ยนแปลงที่ยังไม่ได้บันทึก';

  @override
  String get menuEmpty => 'ยังไม่มีเมนู เพิ่มเมนูแรกของคุณเลย';

  @override
  String get menuPreviewLang => 'ภาษาที่ดูตัวอย่าง';

  @override
  String get menuHowDict => 'พจนานุกรม';

  @override
  String get menuHowPart => 'โปรดตรวจสอบ';

  @override
  String get menuHowOwner => 'คุณกรอกเอง';

  @override
  String get menuHowRoman => 'ทับศัพท์เท่านั้น';

  @override
  String get menuHowHelp =>
      'เมนูที่มีป้าย “โปรดตรวจสอบ” หรือ “ทับศัพท์เท่านั้น” คือเมนูที่ไม่พบตรงกันในพจนานุกรม แตะเมนูนั้นแล้วเพิ่มชื่อภาษาอังกฤษ';

  @override
  String get menuOpenGuest => 'เมนูสำหรับลูกค้า';

  @override
  String get menuOpenPrint => 'พิมพ์เมนู (PDF)';

  @override
  String get menuNeedQr => 'สร้าง QR ก่อน เพราะเมนูจะเปิดจากลิงก์ของ QR';

  @override
  String get menuBadInput => 'กรอกชื่อและราคา';

  @override
  String menuSaveFail(String reason) {
    return 'บันทึกไม่สำเร็จ $reason';
  }

  @override
  String get menuDelete => 'ลบ';

  @override
  String get menuDone => 'เสร็จสิ้น';

  @override
  String get qrMake => 'สร้าง QR';

  @override
  String get qrMakeIntro =>
      'สร้าง QR สำหรับประตูหรือแต่ละโต๊ะแล้วพิมพ์เอง ลูกค้าสแกนเพื่ออ่านเมนูในภาษาของตัวเอง';

  @override
  String qrMakeButton(String where) {
    return 'สร้าง QR สำหรับ$where';
  }

  @override
  String get qrMadeNone => 'ยังไม่มี QR';

  @override
  String get qrOpenImage => 'เปิดรูป QR';

  @override
  String get qrCopy => 'คัดลอกลิงก์';

  @override
  String get qrCopied => 'คัดลอกแล้ว';

  @override
  String get qrMakeFail => 'สร้าง QR ไม่สำเร็จ โปรดลองอีกครั้ง';
}
