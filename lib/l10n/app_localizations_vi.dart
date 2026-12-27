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
  String get onboardTitle => 'Chỉ những quán chào đón khách đi một mình';

  @override
  String get onboardSub =>
      'Quán đã chứng nhận cam kết 3 điều dưới đây. Các quán khác là quán gợi ý, có vẻ phù hợp để ăn một mình.';

  @override
  String get principleSeatTitle => 'Ngồi chỗ nào cũng được';

  @override
  String get principleSeatBody =>
      'Khách đi một mình vẫn được ngồi bàn 2 hoặc 4 người nếu còn trống. Quán nào có thể nhờ ngồi chung bàn sẽ báo trước.';

  @override
  String get principleMealTitle => 'Suất một người vẫn đầy đủ';

  @override
  String get principleMealBody =>
      'Quán nhận gọi suất một người. Quán nào bớt món ăn kèm sẽ báo trước.';

  @override
  String get principleRespectTitle => 'Không áp lực';

  @override
  String get principleRespectBody => 'Không ai giục bạn hay bảo bạn đổi chỗ.';

  @override
  String get onboardLocation =>
      'Cho phép truy cập vị trí để nhận gợi ý quán gần bạn. Khi ứng dụng đang mở, nếu bạn ở gần một quán hơn 10 phút, quán đó sẽ tự động được ghi là \"đã đến\". Bạn có thể xóa bất kỳ lúc nào trong Nhật ký.';

  @override
  String get start => 'Bắt đầu';

  @override
  String get roleTitle => 'Bạn sẽ dùng ứng dụng thế nào?';

  @override
  String get roleCustomer => 'Tôi là thực khách';

  @override
  String get roleCustomerBody =>
      'Không cần đăng ký. Đánh giá và lượt đến được lưu trên máy chủ bằng mã thiết bị ẩn danh, và bạn có thể xóa hết trong Nhật ký.';

  @override
  String get roleOwner => 'Chủ quán đăng nhập';

  @override
  String get roleOwnerBody =>
      'Đăng ký quán bằng giấy phép kinh doanh và quản lý thực đơn cùng mã QR.';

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
  String get loginFailed => 'Sai email hoặc mật khẩu';

  @override
  String get emailExists => 'Email này đã được đăng ký';

  @override
  String authFailed(String error) {
    return 'Không đăng nhập được: $error';
  }

  @override
  String get ownerTerms =>
      'Khi đăng ký, bạn đồng ý để chúng tôi đối chiếu thông tin kinh doanh với Cơ quan Thuế quốc gia Hàn Quốc.';

  @override
  String get ownerHomeTitle => 'Chủ quán';

  @override
  String get howItWorks =>
      'Đăng ký quán (miễn phí) → giấy phép kinh doanh được kiểm tra tự động → khi được duyệt, quán hiện trên bản đồ với dấu \"Chứng nhận ăn một mình\".';

  @override
  String get myStores => 'Quán của tôi';

  @override
  String get noStores =>
      'Chưa có quán nào. Chỉ cần tải ảnh giấy phép kinh doanh lên, quán sẽ lên bản đồ trong vài phút.';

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
  String get notSponsored => 'Chưa tài trợ';

  @override
  String get registrationsHeader => 'Yêu cầu đăng ký';

  @override
  String get ordersHeader => 'Thanh toán';

  @override
  String get orderPaid => 'Đã thanh toán';

  @override
  String get orderPending => 'Chờ thanh toán';

  @override
  String get orderFailed => 'Thất bại';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountBody =>
      'Email, mật khẩu, tên, số điện thoại, yêu cầu đăng ký (gồm ảnh giấy phép kinh doanh và thực đơn) và yêu cầu quảng cáo của bạn sẽ bị xóa ngay và không thể khôi phục. Các quán đã được duyệt vẫn ở trên bản đồ nhưng không còn liên kết với tài khoản này. Lịch sử thanh toán được lưu trong thời gian luật định.';

  @override
  String get deleteAccountDone => 'Đã xóa tài khoản.';

  @override
  String get deleteAccountFailed =>
      'Không xóa được tài khoản. Vui lòng thử lại sau.';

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
    return 'Đã đăng nhập: $email';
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
  String get payOpening =>
      'Trang thanh toán đã mở trên trình duyệt. Thanh toán xong hãy quay lại đây.';

  @override
  String get payWaiting => 'Đang chờ thanh toán…';

  @override
  String get payDone => 'Đã thanh toán. Vị trí tài trợ đã bắt đầu.';

  @override
  String payFailed(String reason) {
    return 'Thanh toán thất bại: $reason';
  }

  @override
  String get payNeedStore => 'Vui lòng đăng ký quán và chờ duyệt trước.';

  @override
  String get payTestNote => 'Chế độ thanh toán thử — không trừ tiền thật.';

  @override
  String get priceOnRequest => 'Liên hệ';

  @override
  String get sponsorExplain =>
      'Quán tài trợ hiện đầu tiên trong kết quả tìm kiếm và gợi ý, luôn có nhãn \"Tài trợ\". Không trộn lẫn với đánh giá của thực khách.';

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
  String get registerMyStore => 'Đăng ký quán của tôi';

  @override
  String get sponsored => 'Tài trợ';

  @override
  String get visitedBefore => 'Đã đến';

  @override
  String menuMatch(String menu) {
    return 'Món: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Thêm Client ID của Naver Map để hiện bản đồ tại đây.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Cam kết ăn một mình';

  @override
  String get soloMenu => 'Món cho một người';

  @override
  String get approx => 'khoảng ';

  @override
  String get estimateNote =>
      'Giá có chữ \"khoảng\" là giá ước tính, quán chưa xác nhận. Giá thực tế có thể khác.';

  @override
  String get ourRatings => 'Đánh giá của thực khách';

  @override
  String get naverReviews => 'Đánh giá trên Naver';

  @override
  String get directions => 'Chỉ đường';

  @override
  String get didYouVisit => 'Bạn đã đến đây chưa?';

  @override
  String get myRating => 'Đánh giá của tôi (chạm để đổi)';

  @override
  String get markVisited => 'Đánh dấu đã đến';

  @override
  String get markedVisited => 'Đã đánh dấu đã đến (chạm để bỏ)';

  @override
  String get visitedSaved => 'Đã lưu là đã đến';

  @override
  String get visitedRemoved => 'Đã xóa lượt đến';

  @override
  String get reportButton => 'Không tiện đi một mình, hoặc đã đóng cửa';

  @override
  String get reportWhat => 'Có vấn đề gì?';

  @override
  String reportDone(String reason, int n) {
    return 'Đã nhận báo cáo ($reason, tổng $n). Chúng tôi sẽ kiểm tra và cập nhật.';
  }

  @override
  String get preCertCandidate =>
      'Quán chưa được chứng nhận. Quán hiện ở đây như một gợi ý vì hay được tìm với từ khóa \"ăn một mình\". Nếu không đúng, hãy báo cho chúng tôi bên dưới.';

  @override
  String get preCertFranchise =>
      'Quán chưa được chứng nhận, nhưng khách đi một mình ở đây rất phổ biến.';

  @override
  String get seat => 'Chỗ ngồi';

  @override
  String get seatPromise => 'Ngồi chỗ nào cũng được';

  @override
  String get meal => 'Món ăn';

  @override
  String get mealPromise => 'Suất một người vẫn đầy đủ';

  @override
  String get sameForSolo => 'Gọi một suất vẫn được phục vụ như nhau';

  @override
  String get service => 'Phục vụ';

  @override
  String get servicePromise => 'Không áp lực';

  @override
  String headsUp(Object note) {
    return 'Lưu ý: $note';
  }

  @override
  String get noRatingsYet => 'Chưa có đánh giá';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n đánh giá';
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
  String get recSub =>
      'Trong bán kính 3 km, chúng tôi xét mức giá bạn hay ăn, khoảng cách, đánh giá và những quán bạn đã đến.';

  @override
  String get surpriseButton => 'Chọn giúp tôi';

  @override
  String get byScore => 'Theo điểm';

  @override
  String get all => 'Tất cả';

  @override
  String recError(String error) {
    return 'Không tải được gợi ý: $error';
  }

  @override
  String get recEmpty => 'Gần đây chưa có quán nào được đăng ký';

  @override
  String get profileTitle =>
      'Xem nơi những người giống bạn hay đến (không bắt buộc)';

  @override
  String get similarTooltip => 'Gợi ý từ những người giống tôi';

  @override
  String soloMenuPrice(String price) {
    return 'món một người khoảng $price';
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
  String get pointsNote =>
      'Đánh giá đầu tiên ở mỗi quán được 100p; đạt 5 · 20 · 50 đánh giá được huy hiệu và thưởng.';

  @override
  String get favorites => 'Quán ruột (👍 trở lên)';

  @override
  String get favoritesEmpty =>
      'Chưa có gì. Hãy cho 👍 quán bạn đã đến, quán sẽ hiện ở đây.';

  @override
  String get notAgain => 'Không quay lại';

  @override
  String get visitsHeader => 'Đã đến (tự ghi bằng GPS)';

  @override
  String get visitsNote =>
      'Được ghi khi ứng dụng đang mở, theo quán gần nhất. Ghi sai? Chạm ✕ — lượt đến cũng bị xóa khỏi máy chủ.';

  @override
  String get auto => 'tự động';

  @override
  String get manual => 'thủ công';

  @override
  String get areYouOwner => 'Bạn là chủ quán?';

  @override
  String get ownerArea => 'Trang chủ quán';

  @override
  String get adRequest => 'Đăng ký quảng cáo';

  @override
  String get registerTitle => 'Đăng ký quán của tôi';

  @override
  String get myRegistrations => 'Yêu cầu của tôi';

  @override
  String get promise3 => '3 cam kết ăn một mình';

  @override
  String get promise3Body =>
      '① Chào đón khách đi một mình ở mọi chỗ ngồi ② Suất một người vẫn đầy đủ (điểm khác biệt báo trước) ③ Không gây áp lực';

  @override
  String get storeName => 'Tên quán';

  @override
  String get phoneOptional => 'Số điện thoại (không bắt buộc)';

  @override
  String get kind => 'Loại';

  @override
  String get cuisinesMulti => 'Loại món (chọn nhiều)';

  @override
  String get drinksMulti => 'Đồ uống (chọn nhiều)';

  @override
  String get seatQuestion =>
      'Chỗ ngồi — Khi đông khách, quán có thể nhờ khách đi một mình ngồi chung bàn không?';

  @override
  String get shareNoteHint =>
      'Khi nào và bàn nào (vd: bữa trưa ngày thường, bàn 4 người)';

  @override
  String get soloNoteHint =>
      'Gọi một suất thì khác gì (vd: 4 món kèm → 3). Không có thì để trống';

  @override
  String get bizDocRequired => 'Ảnh giấy phép kinh doanh (bắt buộc)';

  @override
  String get bizDocNote =>
      'Ảnh được tải lên máy chủ, tự động đọc số đăng ký, tên quán, người đại diện rồi đối chiếu với Cơ quan Thuế quốc gia. Ảnh được lưu riêng tư, chỉ dùng để kiểm tra và bị xóa khi bạn xóa tài khoản.';

  @override
  String get bizDocUpload => 'Tải giấy phép kinh doanh lên';

  @override
  String get menuPhotosOptional => 'Ảnh thực đơn (không bắt buộc, nhiều ảnh)';

  @override
  String get menuPhotosNote =>
      'Chúng tôi đọc tên món và giá để dùng cho mục \"món cho một người\" và gợi ý.';

  @override
  String get submitRegister => 'Gửi';

  @override
  String get registering => 'Đang tải lên…';

  @override
  String get registerFree =>
      'Đăng ký miễn phí. Khi quán có đủ một số lượng đánh giá nhất định, chúng tôi có thể thu phí — bạn sẽ được báo trước.';

  @override
  String get needNameAndDoc => 'Cần có tên quán và ảnh giấy phép kinh doanh';

  @override
  String get accepted => 'Đã nhận';

  @override
  String get acceptedBody =>
      'Chúng tôi kiểm tra giấy phép kinh doanh và quán thường lên bản đồ trong vài phút. Xem kết quả ở mục \"Yêu cầu của tôi\" bên dưới.';

  @override
  String registerFailed(String error) {
    return 'Không gửi được: $error';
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
  String get adTitle => 'Đăng ký quảng cáo';

  @override
  String get adWhich => 'Bạn muốn loại quảng cáo nào?';

  @override
  String get adPlanTopLocal => 'Vị trí tài trợ chung khu vực';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 quán gần nhau luân phiên hiện đầu mục \"Ăn gì đây?\" và kết quả tìm kiếm. Rẻ nhất.';

  @override
  String get adPlanTopSolo => 'Vị trí tài trợ riêng';

  @override
  String get adPlanTopSoloDesc =>
      'Chỉ riêng quán bạn ở đầu kết quả tìm kiếm và gợi ý, có nhãn \"Tài trợ\".';

  @override
  String get adPlanCoupon => 'Phiếu giảm giá';

  @override
  String get adPlanCouponDesc =>
      'Đặt phiếu giảm giá trên trang quán, thực khách đổi bằng điểm đánh giá.';

  @override
  String get adPlanInsta => 'Quảng cáo Instagram theo khu vực';

  @override
  String get adPlanInstaDesc =>
      'Chúng tôi thay bạn làm và chạy chiến dịch Instagram nhắm theo khu vực.';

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
  String get adNote =>
      'Quán tài trợ có nhãn \"Tài trợ\" và không bao giờ trộn lẫn với đánh giá của thực khách hay thứ hạng chứng nhận. Chúng tôi sẽ báo giá khi liên hệ.';

  @override
  String get adAccepted => 'Đã gửi yêu cầu';

  @override
  String get adAcceptedBody =>
      'Chúng tôi sẽ liên hệ trong vòng một ngày để chốt giá, ngày bắt đầu và hướng dẫn thanh toán.';

  @override
  String get adNeedNameContact => 'Vui lòng nhập tên quán và thông tin liên hệ';

  @override
  String adFailed(String error) {
    return 'Không gửi được: $error';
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
    return 'Thân thiện với khách một mình';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Chưa xác minh';
  }

  @override
  String get myLocation => 'Vị trí của tôi';

  @override
  String get locationDenied =>
      'Quyền vị trí đang tắt nên không xác định được bạn ở đâu. Hãy bật trong Cài đặt.';

  @override
  String get locationOff => 'Dịch vụ vị trí đang tắt. Hãy bật trong Cài đặt.';

  @override
  String get locationFailed =>
      'Không lấy được vị trí. Vui lòng thử lại sau giây lát.';

  @override
  String get openSettings => 'Mở Cài đặt';

  @override
  String get findNearby => 'Tìm quán gần đây';

  @override
  String get noStoresHint => 'Thử di chuyển bản đồ hoặc bớt bộ lọc.';

  @override
  String get deleteMyData => 'Xóa toàn bộ dữ liệu của tôi';

  @override
  String get deleteMyDataBody =>
      'Đánh giá, lượt đến, điểm, giới tính và nhóm tuổi của bạn sẽ bị xóa khỏi máy chủ và không thể khôi phục.';

  @override
  String get deleteMyDataDone => 'Đã xóa toàn bộ dữ liệu.';

  @override
  String get loadFailed => 'Không tải được. Hãy kiểm tra kết nối mạng.';

  @override
  String get ownerSignIn => 'Chủ quán đăng nhập';

  @override
  String get ownerGate =>
      'Đăng nhập để đăng ký và quản lý quán. Đăng ký miễn phí.';

  @override
  String get agreeTerms =>
      'Tôi đồng ý với Điều khoản sử dụng và Chính sách quyền riêng tư';

  @override
  String get needAgree =>
      'Vui lòng đồng ý với Điều khoản và Chính sách quyền riêng tư.';

  @override
  String get soloMainLegend => '👍 = món chính hợp để ăn một mình';

  @override
  String get noRatingsHint =>
      'Chưa có đánh giá. Nếu bạn đã đến, hãy là người đánh giá đầu tiên.';

  @override
  String get navDefault => 'Bản đồ';

  @override
  String get tooMany => 'Quá nhiều yêu cầu. Vui lòng thử lại sau.';

  @override
  String get reachWalk => 'Đi bộ';

  @override
  String reachCar(int n) {
    return 'Lái xe $n phút';
  }

  @override
  String get reachCarHour => 'Lái xe 1 giờ';

  @override
  String etaCar(int n) {
    return '~$n phút lái xe';
  }

  @override
  String etaWalk(int n) {
    return '~$n phút đi bộ';
  }

  @override
  String get navTransit => 'Phương tiện công cộng & đi bộ';

  @override
  String get navCar => 'Lái xe (dẫn đường)';

  @override
  String get partnerRequest => 'Đăng ký hợp tác';

  @override
  String get partnerTitle => 'Đăng ký hợp tác';

  @override
  String get partnerIntro =>
      'Quán cam kết giữ 3 nguyên tắc sẽ được gắn dấu \"Chứng nhận ăn một mình\" và nhận nhãn dán cửa. Hiện tại miễn phí. Chỉ cần một ảnh giấy chứng nhận đăng ký kinh doanh. Tên quán và địa chỉ chúng tôi sẽ đọc từ giấy này.';

  @override
  String get partnerP1 =>
      'Chỗ ngồi — khách đi một mình được ngồi bất kỳ chỗ trống nào. Nếu có thể nhờ ngồi chung bàn, quán sẽ báo trước.';

  @override
  String get partnerP2 =>
      'Món ăn — nhận gọi suất một người. Điểm khác biệt (nếu có) được ghi rõ trên thực đơn và trong ứng dụng.';

  @override
  String get partnerP3 =>
      'Phục vụ — không gây áp lực, không giục, đón tiếp như mọi khách.';

  @override
  String get partnerPhone => 'Số điện thoại';

  @override
  String get partnerContact => 'Tên người liên hệ';

  @override
  String get partnerNote => 'Ghi chú (không bắt buộc)';

  @override
  String get partnerSubmit => 'Gửi yêu cầu';

  @override
  String get partnerNeedAgree => 'Vui lòng đồng ý cả 3 nguyên tắc.';

  @override
  String partnerDone(String no) {
    return 'Mã yêu cầu $no\nĐội ngũ của chúng tôi sẽ xem xét và duyệt. Vui lòng cung cấp mã này khi liên hệ.';
  }

  @override
  String get partnersHeader => 'Yêu cầu hợp tác';

  @override
  String get partnerPending => 'Đang xem xét';

  @override
  String get partnerApproved => 'Đã duyệt';

  @override
  String partnerRejected(String reason) {
    return 'Tạm hoãn: $reason';
  }

  @override
  String get partnerFailed => 'Không gửi được yêu cầu. Vui lòng thử lại sau.';

  @override
  String get partnerBizDoc => 'Giấy chứng nhận đăng ký kinh doanh';

  @override
  String get partnerBizHint => 'Chụp thẳng chính diện để chữ rõ nét.';

  @override
  String get partnerNeedDoc =>
      'Vui lòng thêm ảnh giấy chứng nhận và số điện thoại.';

  @override
  String get qrLink => 'Liên kết nhãn dán QR';

  @override
  String get qrIntro =>
      'Dán xong, quét tại đây để liên kết với quán này. Với nhãn dán trên bàn, hãy chọn số bàn trước; số sẽ tự tăng thêm 1 sau mỗi lần quét.';

  @override
  String get qrDoor => 'Cửa';

  @override
  String get qrTable => 'Bàn';

  @override
  String get qrCodeHint =>
      'Mã 6 ký tự trên nhãn dán (khi camera không dùng được)';

  @override
  String get qrLinkManual => 'Liên kết bằng mã';

  @override
  String get qrNone => 'Chưa liên kết nhãn dán nào.';

  @override
  String get qrFail => 'Không liên kết được. Vui lòng kiểm tra mã nhãn dán.';

  @override
  String qrLinked(String where, String code) {
    return 'Đã liên kết với $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Bàn $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n lượt quét · $m trong 30 ngày';
  }

  @override
  String get travelerMode => 'Chế độ du lịch';

  @override
  String get travelerHint =>
      'Ưu tiên đặc sản địa phương, rồi đến các món Hàn được các blog ẩm thực giới thiệu nhiều nhất.';

  @override
  String get googleReviews => 'Đánh giá trên Google Maps';

  @override
  String get countryLabel => 'Bạn đến từ đâu? (không bắt buộc)';

  @override
  String get ratingsByCountry => 'Đánh giá theo quốc tịch';

  @override
  String dishFind(String name) {
    return 'Tìm quán có món $name';
  }

  @override
  String get dishKnownFor => 'Món nổi bật';

  @override
  String get dishKoreanName => 'Tên tiếng Hàn';

  @override
  String get dishGuess =>
      'Đoán từ tên quán và loại hình, nên thực đơn thật có thể khác.';

  @override
  String get partnerStoreName => 'Tên quán';

  @override
  String get partnerBizLater =>
      'Bạn chưa cần tải giấy đăng ký kinh doanh ngay, có thể bổ sung sau.';

  @override
  String get partnerNeedName => 'Vui lòng nhập tên quán và số điện thoại.';

  @override
  String get partnerAddBiz => 'Tải giấy đăng ký kinh doanh';

  @override
  String get partnerAddMenu => 'Tải ảnh thực đơn';

  @override
  String get partnerAttached => 'Đã tải lên.';

  @override
  String get closedNow => 'Đã đóng cửa';

  @override
  String get openOnly => 'Chỉ xem quán đang mở';

  @override
  String showClosed(int n) {
    return 'Xem thêm $n quán đã đóng cửa';
  }

  @override
  String continueWith(String name) {
    return 'Tiếp tục với $name';
  }

  @override
  String get orEmail => 'hoặc dùng email';

  @override
  String get socialAgree =>
      'Tiếp tục nghĩa là bạn đồng ý với Điều khoản sử dụng và Chính sách quyền riêng tư.';

  @override
  String get loginCancelled => 'Đã hủy đăng nhập.';

  @override
  String get viewAsGuest => 'Xem giao diện khách thấy';

  @override
  String get ownerAlsoGuest =>
      'Tài khoản chủ quán cũng dùng được như tài khoản khách — các tab Tìm kiếm, Gợi ý và Nhật ký của tôi đều dùng được.';

  @override
  String get menuManage => 'Thực đơn & bản dịch';

  @override
  String get menuIntro =>
      'Thêm món và giá. Chúng tôi tra tên từng món trong từ điển món ăn và hiển thị cho khách bằng 30 ngôn ngữ.';

  @override
  String get menuAdd => 'Thêm món';

  @override
  String get menuEdit => 'Sửa món';

  @override
  String get menuName => 'Tên món (tiếng Hàn)';

  @override
  String get menuPrice => 'Giá (won)';

  @override
  String get menuEnName => 'Tên tiếng Anh (không bắt buộc)';

  @override
  String get menuEnHint => 'Điền vào nếu bản dịch sai hoặc còn thiếu.';

  @override
  String get menuSolo => 'Gọi 1 người được';

  @override
  String get menuSide => 'Món phụ hoặc đồ uống';

  @override
  String get menuSave => 'Lưu và dịch';

  @override
  String get menuSaved => 'Đã lưu.';

  @override
  String get menuUnsaved => 'Bạn có thay đổi chưa lưu.';

  @override
  String get menuEmpty => 'Chưa có món nào. Hãy thêm món đầu tiên.';

  @override
  String get menuPreviewLang => 'Ngôn ngữ xem trước';

  @override
  String get menuHowDict => 'Từ điển';

  @override
  String get menuHowPart => 'Cần kiểm tra';

  @override
  String get menuHowOwner => 'Bạn tự nhập';

  @override
  String get menuHowRoman => 'Chỉ phiên âm';

  @override
  String get menuHowHelp =>
      'Các món có nhãn “Cần kiểm tra” hoặc “Chỉ phiên âm” không tìm thấy chính xác trong từ điển. Hãy chạm vào món và thêm tên tiếng Anh.';

  @override
  String get menuOpenGuest => 'Thực đơn cho khách';

  @override
  String get menuOpenPrint => 'In thực đơn (PDF)';

  @override
  String get menuNeedQr => 'Hãy tạo QR trước — thực đơn mở từ liên kết của QR.';

  @override
  String get menuBadInput => 'Hãy nhập tên và giá.';

  @override
  String menuSaveFail(String reason) {
    return 'Không lưu được. $reason';
  }

  @override
  String get menuDelete => 'Xóa';

  @override
  String get menuDone => 'Xong';

  @override
  String get qrMake => 'Tạo QR';

  @override
  String get qrMakeIntro =>
      'Tạo QR cho cửa hoặc cho từng bàn rồi tự in. Khách quét mã để đọc thực đơn bằng ngôn ngữ của họ.';

  @override
  String qrMakeButton(String where) {
    return 'Tạo QR cho $where';
  }

  @override
  String get qrMadeNone => 'Chưa có QR nào.';

  @override
  String get qrOpenImage => 'Mở ảnh QR';

  @override
  String get qrCopy => 'Sao chép liên kết';

  @override
  String get qrCopied => 'Đã sao chép.';

  @override
  String get qrMakeFail => 'Không tạo được QR. Vui lòng thử lại.';
}
