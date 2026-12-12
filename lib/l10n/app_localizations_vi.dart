// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Tìm';

  @override
  String get tabRecommend => 'Gợi ý';

  @override
  String get tabMy => 'Nhật ký';

  @override
  String get tabOwner => 'Chủ quán';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get langSystem => 'Theo thiết bị';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Hủy';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Đóng';

  @override
  String get retry => 'Thử lại';

  @override
  String get onboardTitle => 'Chỉ những quán đi một mình vẫn thoải mái';

  @override
  String get onboardSub => 'Quán được chứng nhận đã cam kết 3 điều này. Các quán khác là quán gợi ý có vẻ hợp để đi một mình.';

  @override
  String get principleSeatTitle => 'Ngồi đâu cũng được';

  @override
  String get principleSeatBody => 'Khách đi một mình vẫn được ngồi bàn 2 hoặc 4 người nếu còn trống. Quán nào có thể nhờ bạn ngồi ghép bàn sẽ báo trước.';

  @override
  String get principleMealTitle => 'Suất một người vẫn đầy đủ';

  @override
  String get principleMealBody => 'Quán nhận gọi suất một người. Quán nào bớt món ăn kèm sẽ báo trước.';

  @override
  String get principleRespectTitle => 'Không ngại ngùng';

  @override
  String get principleRespectBody => 'Không ai giục bạn hay bảo bạn đổi chỗ.';

  @override
  String get onboardLocation => 'Cho phép truy cập vị trí để nhận gợi ý quán gần bạn. Khi ứng dụng đang mở, nếu bạn ở gần một quán hơn 10 phút, quán đó sẽ tự động được ghi là \"đã đến\". Bạn có thể xóa bất cứ lúc nào trong Nhật ký.';

  @override
  String get start => 'Bắt đầu';

  @override
  String get roleTitle => 'Bạn sẽ dùng ứng dụng thế nào?';

  @override
  String get roleCustomer => 'Bắt đầu với tư cách khách';

  @override
  String get roleCustomerBody => 'Không cần đăng ký. Đánh giá và lịch sử được lưu trên máy chủ chỉ bằng mã thiết bị, không có tên, và bạn có thể xóa hết trong Nhật ký.';

  @override
  String get roleOwner => 'Chủ quán đăng nhập · đăng ký';

  @override
  String get roleOwnerBody => 'Đăng ký quán bằng giấy chứng nhận đăng ký kinh doanh và mua vị trí tài trợ.';

  @override
  String get ownerLoginTitle => 'Chủ quán đăng nhập';

  @override
  String get ownerSignupTitle => 'Chủ quán đăng ký';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mật khẩu';

  @override
  String get passwordHint => 'Từ 8 ký tự';

  @override
  String get ownerName => 'Tên hoặc tên quán';

  @override
  String get phone => 'Số điện thoại';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get switchToSignup => 'Chưa có tài khoản · Đăng ký';

  @override
  String get switchToLogin => 'Đã có tài khoản · Đăng nhập';

  @override
  String get loginFailed => 'Email hoặc mật khẩu không đúng';

  @override
  String get emailExists => 'Email này đã được đăng ký';

  @override
  String authFailed(String error) {
    return 'Không thể đăng nhập: $error';
  }

  @override
  String get ownerTerms => 'Khi đăng ký, bạn đồng ý cho chúng tôi tra cứu thông tin kinh doanh với Tổng cục Thuế Hàn Quốc.';

  @override
  String get ownerHomeTitle => 'Chủ quán';

  @override
  String get howItWorks => 'Đăng ký quán (miễn phí) → tự động kiểm tra giấy đăng ký kinh doanh → khi được duyệt, quán hiện trên bản đồ là quán \"Chứng nhận ăn một mình\".';

  @override
  String get myStores => 'Quán của tôi';

  @override
  String get noStores => 'Chưa có quán nào. Chỉ cần tải ảnh giấy đăng ký kinh doanh lên là quán sẽ lên bản đồ trong vài phút.';

  @override
  String get registerStore => 'Đăng ký quán';

  @override
  String get free => 'Miễn phí';

  @override
  String get sponsorBuy => 'Mua vị trí tài trợ';

  @override
  String sponsoredUntil(String date) {
    return 'Tài trợ đến $date';
  }

  @override
  String get notSponsored => 'Không tài trợ';

  @override
  String get registrationsHeader => 'Yêu cầu đăng ký';

  @override
  String get ordersHeader => 'Lịch sử thanh toán';

  @override
  String get orderPaid => 'Đã thanh toán';

  @override
  String get orderPending => 'Chưa thanh toán';

  @override
  String get orderFailed => 'Thất bại';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountBody => 'Email, mật khẩu, tên, số điện thoại, yêu cầu đăng ký (gồm ảnh giấy đăng ký kinh doanh và thực đơn) và yêu cầu quảng cáo sẽ bị xóa ngay và không thể khôi phục. Quán đã được duyệt vẫn ở trên bản đồ nhưng không còn liên kết với tài khoản này. Lịch sử thanh toán được lưu trong thời hạn luật định.';

  @override
  String get deleteAccountDone => 'Đã xóa tài khoản.';

  @override
  String get deleteAccountFailed => 'Không thể xóa. Vui lòng thử lại sau.';

  @override
  String get privacyPolicy => 'Quyền riêng tư';

  @override
  String get termsOfUse => 'Điều khoản';

  @override
  String get support => 'Hỗ trợ';

  @override
  String get signOut => 'Đăng xuất';

  @override
  String get adInquiry => 'Tư vấn quảng cáo phiếu giảm giá & Instagram';

  @override
  String loggedInAs(String email) {
    return 'Đã đăng nhập bằng $email';
  }

  @override
  String get payTitle => 'Vị trí tài trợ';

  @override
  String get chooseStore => 'Quán nào?';

  @override
  String get chooseProduct => 'Gói';

  @override
  String get duration => 'Thời hạn';

  @override
  String monthsN(int n) {
    return '$n tháng';
  }

  @override
  String perMonth(String price) {
    return '$price/tháng';
  }

  @override
  String total(String amount) {
    return 'Tổng $amount';
  }

  @override
  String get payNow => 'Thanh toán';

  @override
  String get payOpening => 'Trang thanh toán đã mở trong trình duyệt. Thanh toán xong, hãy quay lại đây.';

  @override
  String get payWaiting => 'Đang xác nhận thanh toán…';

  @override
  String get payDone => 'Đã thanh toán. Vị trí tài trợ bắt đầu hiển thị.';

  @override
  String payFailed(String reason) {
    return 'Thanh toán thất bại: $reason';
  }

  @override
  String get payNeedStore => 'Hãy đăng ký quán và được duyệt trước.';

  @override
  String get payTestNote => 'Đang ở chế độ thanh toán thử (không trừ tiền thật).';

  @override
  String get priceOnRequest => 'Liên hệ báo giá';

  @override
  String get sponsorExplain => 'Quán tài trợ hiện trước trong tìm kiếm và gợi ý, luôn có nhãn \"Tài trợ\". Không trộn với xếp hạng đánh giá của khách.';

  @override
  String get searchHint => 'Tên quán, món, khu vực hoặc ga';

  @override
  String get placesHeader => 'Địa điểm';

  @override
  String get storesHeader => 'Quán';

  @override
  String get noStoresYet => 'Chưa có quán phù hợp';

  @override
  String searchNothing(String q) {
    return 'Không có kết quả cho \"$q\"';
  }

  @override
  String get filterHonbap => 'Ăn một mình';

  @override
  String get filterHonsul => 'Uống một mình';

  @override
  String get reset => 'Đặt lại';

  @override
  String get registerMyStore => 'Đăng ký quán tôi';

  @override
  String get sponsored => 'Tài trợ';

  @override
  String get visitedBefore => 'Đã từng đến';

  @override
  String menuMatch(String menu) {
    return 'Món: $menu';
  }

  @override
  String get mapNeedsKey => 'Nhập Client ID của Naver Map để hiện bản đồ ở đây.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Cam kết ăn một mình';

  @override
  String get soloMenu => 'Món 1 người';

  @override
  String get approx => 'khoảng ';

  @override
  String get estimateNote => 'Giá có chữ \"khoảng\" là giá ước tính, chưa được chuỗi hoặc quán xác nhận. Giá thực tế có thể khác.';

  @override
  String get ourRatings => 'Đánh giá của khách';

  @override
  String get naverReviews => 'Xem đánh giá Naver';

  @override
  String get directions => 'Chỉ đường';

  @override
  String get didYouVisit => 'Bạn đã đến chưa?';

  @override
  String get myRating => 'Đánh giá của tôi (chạm để đổi)';

  @override
  String get markVisited => 'Ghi là đã đến';

  @override
  String get markedVisited => 'Đã ghi là đã đến (chạm để xóa)';

  @override
  String get visitedSaved => 'Đã ghi là đã đến';

  @override
  String get visitedRemoved => 'Đã xóa lượt ghi';

  @override
  String get reportButton => 'Quán không hợp đi một mình hoặc đã đóng cửa';

  @override
  String get reportWhat => 'Có vấn đề gì?';

  @override
  String reportDone(String reason, int n) {
    return 'Đã nhận báo cáo ($reason, $n lượt). Chúng tôi sẽ kiểm tra và cập nhật.';
  }

  @override
  String get preCertCandidate => 'Quán chưa được chứng nhận. Hiện là quán gợi ý vì hay được tìm với từ \"ăn/uống một mình\". Nếu không đúng, hãy báo bên dưới.';

  @override
  String get preCertFranchise => 'Quán chưa được chứng nhận, nhưng thường có khách đi một mình nên vẫn hiển thị.';

  @override
  String get seat => 'Chỗ ngồi';

  @override
  String get seatPromise => 'Ngồi đâu cũng được';

  @override
  String get meal => 'Món ăn';

  @override
  String get mealPromise => 'Suất một người vẫn đầy đủ';

  @override
  String get sameForSolo => 'Gọi một người vẫn phục vụ như nhau';

  @override
  String get service => 'Phục vụ';

  @override
  String get servicePromise => 'Không làm bạn ngại';

  @override
  String get headsUp => 'Báo trước: {note}';

  @override
  String get noRatingsYet => 'Chưa có đánh giá';

  @override
  String ratingLine(String avg, int n) {
    return '$avg điểm · $n đánh giá';
  }

  @override
  String howWasIt(String name) {
    return '$name thế nào?';
  }

  @override
  String get tapOnce => 'Chỉ cần chạm một lần. Đánh giá đầu tiên được 100p.';

  @override
  String get later => 'Để sau';

  @override
  String get recTitle => 'Hôm nay ăn một mình ở đâu?';

  @override
  String get recSub => 'Trong bán kính 3 km, chúng tôi xét mức giá bạn hay chọn, khoảng cách, đánh giá và những quán bạn đã đến.';

  @override
  String get surpriseButton => 'Không biết ăn gì';

  @override
  String get byScore => 'Theo điểm';

  @override
  String get all => 'Tất cả';

  @override
  String recError(String error) {
    return 'Không tải được gợi ý: $error';
  }

  @override
  String get recEmpty => 'Chưa có quán nào gần đây';

  @override
  String get profileTitle => 'Xem cả nơi những người giống bạn hay đến (không bắt buộc)';

  @override
  String get similarTooltip => 'Gợi ý từ người giống tôi';

  @override
  String soloMenuPrice(String price) {
    return 'món 1 người khoảng $price';
  }

  @override
  String get myTitle => 'Nhật ký ăn một mình';

  @override
  String get points => 'Điểm';

  @override
  String get ratings => 'Đánh giá';

  @override
  String get visits => 'Đã đến';

  @override
  String get badge => 'Huy hiệu';

  @override
  String get notYet => 'chưa có';

  @override
  String get pointsNote => '100p cho đánh giá đầu tiên ở mỗi quán, huy hiệu và thưởng khi đạt 5 · 20 · 50 đánh giá.';

  @override
  String get favorites => 'Bản đồ quán quen (từ 👍)';

  @override
  String get favoritesEmpty => 'Chưa có. Cho 👍 quán bạn đã đến, quán sẽ hiện ở đây.';

  @override
  String get notAgain => 'Không quay lại';

  @override
  String get visitsHeader => 'Đã đến (tự ghi bằng GPS)';

  @override
  String get visitsNote => 'Khi ứng dụng mở, lượt ghi lấy quán gần nhất. Sai quán? Chạm ✕ để xóa, lượt ghi cũng bị xóa khỏi máy chủ.';

  @override
  String get auto => 'tự động';

  @override
  String get manual => 'thủ công';

  @override
  String get areYouOwner => 'Bạn là chủ quán?';

  @override
  String get ownerArea => 'Trang chủ quán';

  @override
  String get adRequest => 'Yêu cầu quảng cáo';

  @override
  String get registerTitle => 'Đăng ký quán tôi';

  @override
  String get myRegistrations => 'Yêu cầu của tôi';

  @override
  String get promise3 => '3 cam kết ăn một mình';

  @override
  String get promise3Body => '① Chào đón khách một mình ở mọi chỗ ngồi ② Suất một người vẫn đầy đủ (báo trước điểm khác biệt) ③ Không làm khách ngại';

  @override
  String get storeName => 'Tên quán';

  @override
  String get phoneOptional => 'Số điện thoại (không bắt buộc)';

  @override
  String get kind => 'Loại';

  @override
  String get cuisinesMulti => 'Loại món (chọn nhiều)';

  @override
  String get drinksMulti => 'Đồ uống có cồn (chọn nhiều)';

  @override
  String get seatQuestion => 'Chỗ ngồi — lúc đông, quán có thể nhờ khách ngồi ghép bàn không?';

  @override
  String get shareNoteHint => 'Khi nào, bàn nào (vd: trưa ngày thường, bàn 4 người)';

  @override
  String get soloNoteHint => 'Điểm khác khi gọi một người (vd: 4 món kèm → 3). Không có thì để trống';

  @override
  String get bizDocRequired => 'Ảnh giấy đăng ký kinh doanh (bắt buộc)';

  @override
  String get bizDocNote => 'Ảnh được tải lên máy chủ, tự động đọc mã số kinh doanh, tên cơ sở và người đại diện, rồi đối chiếu với Tổng cục Thuế Hàn Quốc trước khi duyệt. Ảnh được lưu riêng tư, chỉ dùng để kiểm tra và bị xóa khi bạn xóa tài khoản.';

  @override
  String get bizDocUpload => 'Tải giấy đăng ký kinh doanh';

  @override
  String get menuPhotosOptional => 'Ảnh thực đơn (không bắt buộc, nhiều ảnh)';

  @override
  String get menuPhotosNote => 'Chúng tôi đọc tên món và giá để giới thiệu \"món 1 người\" và gợi ý.';

  @override
  String get submitRegister => 'Gửi yêu cầu';

  @override
  String get registering => 'Đang tải lên…';

  @override
  String get registerFree => 'Đăng ký miễn phí. Khi quán có đủ một số lượng đánh giá nhất định, chúng tôi có thể thu phí và sẽ báo trước cho bạn.';

  @override
  String get needNameAndDoc => 'Cần có tên quán và ảnh giấy đăng ký kinh doanh';

  @override
  String get accepted => 'Đã nhận';

  @override
  String get acceptedBody => 'Sau khi kiểm tra giấy đăng ký kinh doanh, quán thường lên bản đồ trong vài phút. Xem kết quả ở \"Yêu cầu của tôi\" bên dưới.';

  @override
  String registerFailed(String error) {
    return 'Gửi thất bại: $error';
  }

  @override
  String get takePhoto => 'Chụp ảnh';

  @override
  String get fromGallery => 'Chọn từ thư viện';

  @override
  String get regApproved => 'Đã duyệt · đã lên bản đồ';

  @override
  String regRejected(String reason) {
    return 'Bị từ chối · $reason';
  }

  @override
  String get regError => 'Đang kiểm tra (thử lại sau lỗi)';

  @override
  String get regPending => 'Đang kiểm tra · thường xong trong vài phút';

  @override
  String get adTitle => 'Yêu cầu quảng cáo';

  @override
  String get adWhich => 'Bạn muốn quảng cáo nào?';

  @override
  String get adPlanTopLocal => 'Hiển thị đầu chung theo khu';

  @override
  String get adPlanTopLocalDesc => '5–10 quán cùng khu luân phiên hiện đầu \"Ăn gì đây?\" và kết quả tìm kiếm. Rẻ nhất.';

  @override
  String get adPlanTopSolo => 'Hiển thị đầu riêng';

  @override
  String get adPlanTopSoloDesc => 'Chỉ quán của bạn ở đầu tìm kiếm và gợi ý, kèm nhãn \"Tài trợ\".';

  @override
  String get adPlanCoupon => 'Phiếu giảm giá';

  @override
  String get adPlanCouponDesc => 'Đặt phiếu giảm giá trên trang quán, khách đổi bằng điểm đánh giá.';

  @override
  String get adPlanInsta => 'Chạy quảng cáo Instagram theo khu vực';

  @override
  String get adPlanInstaDesc => 'Chúng tôi làm và chạy giúp quảng cáo nhắm khu vực \"quán ăn uống một mình ngon ở ○○\".';

  @override
  String get period => 'Thời hạn';

  @override
  String get contact => 'Liên hệ (điện thoại hoặc email)';

  @override
  String get noteOptional => 'Ghi chú (không bắt buộc)';

  @override
  String get submit => 'Gửi';

  @override
  String get sending => 'Đang gửi…';

  @override
  String get adNote => 'Quán tài trợ được gắn nhãn \"Tài trợ\" và không trộn với xếp hạng đánh giá hay chứng nhận. Giá sẽ được báo khi chúng tôi liên hệ.';

  @override
  String get adAccepted => 'Đã gửi yêu cầu';

  @override
  String get adAcceptedBody => 'Chúng tôi sẽ liên hệ trong vòng một ngày để chốt giá và ngày bắt đầu, và hướng dẫn thanh toán lúc đó.';

  @override
  String get adNeedNameContact => 'Vui lòng nhập tên quán và thông tin liên hệ';

  @override
  String adFailed(String error) {
    return 'Gửi thất bại: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Chứng nhận $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Thương hiệu đối tác · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Gợi ý $kind';
  }

  @override
  String get myLocation => 'Vị trí của tôi';

  @override
  String get locationDenied => 'Quyền vị trí đang tắt nên không thể dùng vị trí hiện tại. Hãy cho phép trong Cài đặt.';

  @override
  String get locationOff => 'Dịch vụ vị trí đang tắt. Hãy bật trong Cài đặt.';

  @override
  String get locationFailed => 'Không tìm được vị trí hiện tại. Hãy chạm lại sau giây lát.';

  @override
  String get openSettings => 'Mở Cài đặt';

  @override
  String get findNearby => 'Tìm quán gần đây';

  @override
  String get noStoresHint => 'Thử di chuyển bản đồ hoặc bớt bộ lọc.';

  @override
  String get deleteMyData => 'Xóa toàn bộ dữ liệu của tôi';

  @override
  String get deleteMyDataBody => 'Đánh giá, lượt đến, điểm, giới tính và độ tuổi của bạn sẽ bị xóa hết khỏi máy chủ và không thể khôi phục.';

  @override
  String get deleteMyDataDone => 'Đã xóa toàn bộ dữ liệu.';

  @override
  String get loadFailed => 'Không tải được. Hãy kiểm tra kết nối.';

  @override
  String get ownerSignIn => 'Chủ quán đăng nhập · đăng ký';

  @override
  String get ownerGate => 'Đăng nhập để đăng ký và quản lý quán. Đăng ký miễn phí.';

  @override
  String get agreeTerms => 'Tôi đồng ý với Điều khoản sử dụng và Chính sách quyền riêng tư';

  @override
  String get needAgree => 'Vui lòng đồng ý với Điều khoản và Chính sách quyền riêng tư.';

  @override
  String get soloMainLegend => '👍 = món chính hợp ăn một mình';

  @override
  String get noRatingsHint => 'Chưa có đánh giá. Nếu bạn đã đến, hãy để lại đánh giá đầu tiên.';

  @override
  String get navDefault => 'Bản đồ mặc định';

  @override
  String get tooMany => 'Quá nhiều yêu cầu. Vui lòng thử lại sau.';

  @override
  String get tierCertified => 'Chứng nhận';

  @override
  String get tierPartner => 'Thương hiệu đối tác';

  @override
  String get tierFranchise => 'Ăn một mình OK';

  @override
  String get tierCandidate => 'Quán gợi ý';

  @override
  String get kindHonbap => 'Ăn một mình';

  @override
  String get kindHonsul => 'Uống một mình';

  @override
  String get kindBoth => 'Ăn & uống';

  @override
  String get cuisineKorean => 'Món Hàn';

  @override
  String get cuisineChinese => 'Món Hoa';

  @override
  String get cuisineJapanese => 'Món Nhật';

  @override
  String get cuisineWestern => 'Món Âu';

  @override
  String get cuisineSnack => 'Ăn vặt Hàn';

  @override
  String get cuisineMeat => 'Thịt nướng';

  @override
  String get cuisineChicken => 'Gà rán';

  @override
  String get cuisineBurgerPizza => 'Burger & pizza';

  @override
  String get cuisineAsian => 'Món Á';

  @override
  String get cuisineCafe => 'Cà phê & tráng miệng';

  @override
  String get cuisineBar => 'Quán nhậu';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bia';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Rượu vang';

  @override
  String get drinkWhisky => 'Rượu mạnh';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get reportNoSolo => 'Không hợp đi một mình';

  @override
  String get reportClosed => 'Đã đóng cửa';

  @override
  String get reportMoved => 'Đã chuyển chỗ';

  @override
  String get reportOther => 'Khác';

  @override
  String get shareNever => 'Không ghép bàn';

  @override
  String get shareBusyHours => 'Chỉ ghép bàn giờ cao điểm';

  @override
  String get shareSometimes => 'Có thể nhờ ghép bàn';

  @override
  String get rateTwoDown => 'Sẽ không quay lại';

  @override
  String get rateOneDown => 'Chỉ ăn khi đói và không còn chỗ khác';

  @override
  String get rateOneUp => 'Sẽ thành khách quen';

  @override
  String get rateTwoUp => 'Sẽ dẫn bạn đến. Quán thế này cần tồn tại mãi';

  @override
  String get rateTwoDownShort => 'Không quay lại';

  @override
  String get rateOneDownShort => 'Nếu hết chỗ khác';

  @override
  String get rateOneUpShort => 'Khách quen';

  @override
  String get rateTwoUpShort => 'Dẫn bạn đến';

  @override
  String get genderF => 'Nữ';

  @override
  String get genderM => 'Nam';

  @override
  String get age10s => 'Tuổi teen';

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
