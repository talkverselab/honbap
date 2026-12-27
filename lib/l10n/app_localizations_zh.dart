// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => '查找';

  @override
  String get tabRecommend => '为你推荐';

  @override
  String get tabMy => '我的记录';

  @override
  String get tabOwner => '店主';

  @override
  String get language => '语言';

  @override
  String get langSystem => '跟随系统';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确定';

  @override
  String get close => '关闭';

  @override
  String get retry => '重试';

  @override
  String get onboardTitle => '只收录欢迎一个人来的店';

  @override
  String get onboardSub => '认证店铺承诺了以下三点。其他店铺是看起来适合一人食的候选店。';

  @override
  String get principleSeatTitle => '随便坐';

  @override
  String get principleSeatBody => '只要有空位，一个人也可以坐两人桌或四人桌。可能请你拼桌的店会提前说明。';

  @override
  String get principleMealTitle => '一人份也好好上';

  @override
  String get principleMealBody => '可以点一人份。小菜会减少的店会提前说明。';

  @override
  String get principleRespectTitle => '不用看脸色';

  @override
  String get principleRespectBody => '不会催你，也不会让你换座位。';

  @override
  String get onboardLocation =>
      '允许定位后可推荐附近的店。App 打开期间，在店铺附近停留超过10分钟会自动记为“去过”。记录可随时在“我的记录”中删除。';

  @override
  String get start => '开始使用';

  @override
  String get roleTitle => '你打算怎么用？';

  @override
  String get roleCustomer => '我是食客';

  @override
  String get roleCustomerBody => '无需注册。评价和记录只以匿名设备 ID 保存在服务器上，可在“我的记录”中全部删除。';

  @override
  String get roleOwner => '店主登录';

  @override
  String get roleOwnerBody => '用营业执照登记店铺，并管理菜单和 QR 码。';

  @override
  String get ownerLoginTitle => '店主登录';

  @override
  String get ownerSignupTitle => '店主注册';

  @override
  String get email => '邮箱';

  @override
  String get password => '密码';

  @override
  String get passwordHint => '至少8个字符';

  @override
  String get ownerName => '姓名或店名';

  @override
  String get phone => '电话';

  @override
  String get signIn => '登录';

  @override
  String get signUp => '注册';

  @override
  String get switchToSignup => '还没有账号 · 注册';

  @override
  String get switchToLogin => '已有账号 · 登录';

  @override
  String get loginFailed => '邮箱或密码不正确';

  @override
  String get emailExists => '该邮箱已注册';

  @override
  String authFailed(String error) {
    return '登录失败：$error';
  }

  @override
  String get ownerTerms => '注册即表示你同意我们向韩国国税厅核实营业信息。';

  @override
  String get ownerHomeTitle => '店主';

  @override
  String get howItWorks => '登记店铺（免费）→ 自动核验营业执照 → 审核通过后，在地图上显示为“一人食认证”店铺。';

  @override
  String get myStores => '我的店铺';

  @override
  String get noStores => '还没有登记的店铺。上传营业执照照片，几分钟内就能上地图。';

  @override
  String get registerStore => '登记店铺';

  @override
  String get free => '免费';

  @override
  String get sponsorBuy => '购买赞助展示位';

  @override
  String sponsoredUntil(String date) {
    return '赞助展示至 $date';
  }

  @override
  String get notSponsored => '未赞助';

  @override
  String get registrationsHeader => '登记申请';

  @override
  String get ordersHeader => '付款记录';

  @override
  String get orderPaid => '已付款';

  @override
  String get orderPending => '待付款';

  @override
  String get orderFailed => '失败';

  @override
  String get deleteAccount => '注销账号';

  @override
  String get deleteAccountBody =>
      '你的邮箱、密码、姓名、电话、登记申请（包括营业执照和菜单照片）以及广告申请将立即删除，无法恢复。已审核通过并上地图的店铺会保留，但不再与此账号关联。付款记录将按法律规定的期限保存。';

  @override
  String get deleteAccountDone => '账号已注销。';

  @override
  String get deleteAccountFailed => '无法注销账号，请稍后再试。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfUse => '使用条款';

  @override
  String get support => '联系我们';

  @override
  String get signOut => '退出登录';

  @override
  String get adInquiry => '优惠券和 Instagram 广告咨询';

  @override
  String loggedInAs(String email) {
    return '已登录：$email';
  }

  @override
  String get payTitle => '赞助展示位';

  @override
  String get chooseStore => '哪家店？';

  @override
  String get chooseProduct => '套餐';

  @override
  String get duration => '时长';

  @override
  String monthsN(int n) {
    return '$n个月';
  }

  @override
  String perMonth(String price) {
    return '$price/月';
  }

  @override
  String total(String amount) {
    return '合计 $amount';
  }

  @override
  String get payNow => '付款';

  @override
  String get payOpening => '已在浏览器中打开付款页面。付款完成后请回到这里。';

  @override
  String get payWaiting => '正在确认付款…';

  @override
  String get payDone => '付款成功，赞助展示已开始。';

  @override
  String payFailed(String reason) {
    return '付款失败：$reason';
  }

  @override
  String get payNeedStore => '请先登记店铺并通过审核。';

  @override
  String get payTestNote => '当前为测试付款模式（不会实际扣款）。';

  @override
  String get priceOnRequest => '面议';

  @override
  String get sponsorExplain => '赞助店铺会在搜索和推荐中靠前显示，并始终标注“赞助”。不会与食客评分排名混在一起。';

  @override
  String get searchHint => '搜索店名、菜品、地区或车站';

  @override
  String get placesHeader => '地点';

  @override
  String get storesHeader => '店铺';

  @override
  String get noStoresYet => '暂时没有符合条件的店铺';

  @override
  String searchNothing(String q) {
    return '没有找到“$q”的结果';
  }

  @override
  String get filterHonbap => '一人食';

  @override
  String get filterHonsul => '一人小酌';

  @override
  String get reset => '重置';

  @override
  String get registerMyStore => '登记我的店';

  @override
  String get sponsored => '赞助';

  @override
  String get visitedBefore => '去过';

  @override
  String menuMatch(String menu) {
    return '菜品：$menu';
  }

  @override
  String get mapNeedsKey =>
      '填入 Naver 地图 Client ID 后，这里会显示地图。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => '一人食承诺';

  @override
  String get soloMenu => '一人份菜单';

  @override
  String get approx => '约';

  @override
  String get estimateNote => '标有“约”的价格是店铺确认前的估算价，可能与实际价格不同。';

  @override
  String get ourRatings => '食客评分';

  @override
  String get naverReviews => 'Naver 评论';

  @override
  String get directions => '路线';

  @override
  String get didYouVisit => '去过了吗？';

  @override
  String get myRating => '我的评分（点击可更改）';

  @override
  String get markVisited => '标记为去过';

  @override
  String get markedVisited => '已标记去过（点击取消）';

  @override
  String get visitedSaved => '已记为去过';

  @override
  String get visitedRemoved => '已删除记录';

  @override
  String get reportButton => '不适合一个人去，或已关门';

  @override
  String get reportWhat => '遇到了什么问题？';

  @override
  String reportDone(String reason, int n) {
    return '已收到反馈（$reason，共$n条）。我们核实后会更新。';
  }

  @override
  String get preCertCandidate => '这家店尚未认证。因为常被用“一人食”搜到，所以作为候选显示。如果不对，请在下方告诉我们。';

  @override
  String get preCertFranchise => '这家店尚未认证，但一个人来的客人很常见。';

  @override
  String get seat => '座位';

  @override
  String get seatPromise => '随便坐';

  @override
  String get meal => '餐食';

  @override
  String get mealPromise => '一人份也好好上';

  @override
  String get sameForSolo => '一人份点餐也一样上菜';

  @override
  String get service => '服务';

  @override
  String get servicePromise => '不用看脸色';

  @override
  String headsUp(Object note) {
    return '提前说明：$note';
  }

  @override
  String get noRatingsYet => '暂无评分';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n条评分';
  }

  @override
  String howWasIt(String name) {
    return '$name怎么样？';
  }

  @override
  String get tapOnce => '点一下就好。首次评分得100p。';

  @override
  String get later => '以后再说';

  @override
  String get recTitle => '今天一个人去哪儿吃？';

  @override
  String get recSub => '在3公里内，综合你常吃的价位、距离、评分和去过的店来推荐。';

  @override
  String get surpriseButton => '随便来一家';

  @override
  String get byScore => '按得分';

  @override
  String get all => '全部';

  @override
  String recError(String error) {
    return '无法加载推荐：$error';
  }

  @override
  String get recEmpty => '附近还没有登记的店铺';

  @override
  String get profileTitle => '看看和你相似的人去过哪里（可选）';

  @override
  String get similarTooltip => '和我相似的人的推荐';

  @override
  String soloMenuPrice(String price) {
    return '一人份菜单约 $price';
  }

  @override
  String get myTitle => '我的一人食记录';

  @override
  String get points => '积分';

  @override
  String get ratings => '评分';

  @override
  String get visits => '去过';

  @override
  String get badge => '徽章';

  @override
  String get notYet => '暂无';

  @override
  String get pointsNote => '每家店首次评分得100p，评分满5、20、50家可获得徽章和奖励。';

  @override
  String get favorites => '我的常去店（👍及以上）';

  @override
  String get favoritesEmpty => '还没有。给去过的店点👍，就会出现在这里。';

  @override
  String get notAgain => '不会再去';

  @override
  String get visitsHeader => '去过（GPS 自动记录）';

  @override
  String get visitsNote => 'App 打开期间，按最近的店铺记录。记错了？点 ✕ 删除，服务器上的记录也会一起删除。';

  @override
  String get auto => '自动';

  @override
  String get manual => '手动';

  @override
  String get areYouOwner => '你是店主吗？';

  @override
  String get ownerArea => '店主页面';

  @override
  String get adRequest => '申请广告';

  @override
  String get registerTitle => '登记我的店';

  @override
  String get myRegistrations => '我的申请';

  @override
  String get promise3 => '一人食三项承诺';

  @override
  String get promise3Body => '① 一个人也欢迎坐任何位置 ② 一人份也好好上（有不同会提前说明） ③ 不让客人看脸色';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '电话（可选）';

  @override
  String get kind => '类型';

  @override
  String get cuisinesMulti => '菜系（可多选）';

  @override
  String get drinksMulti => '酒类（可多选）';

  @override
  String get seatQuestion => '座位 — 客多时，可能会请一个人的客人拼桌吗？';

  @override
  String get shareNoteHint => '什么时候、哪些座位（如：工作日午餐的四人桌）';

  @override
  String get soloNoteHint => '点一人份时有什么不同（如：小菜4样 → 3样）。没有就留空';

  @override
  String get bizDocRequired => '营业执照照片（必填）';

  @override
  String get bizDocNote =>
      '照片会上传到我们的服务器，自动识别登记号、店名和代表人，并与韩国国税厅的登记信息核对后审核。照片非公开保存，仅用于核验，注销账号时一并删除。';

  @override
  String get bizDocUpload => '上传营业执照';

  @override
  String get menuPhotosOptional => '菜单照片（可选，可多张）';

  @override
  String get menuPhotosNote => '我们会识别菜名和价格，用于“一人份菜单”和推荐。';

  @override
  String get submitRegister => '提交';

  @override
  String get registering => '上传中…';

  @override
  String get registerFree => '登记免费。店铺评分达到一定数量后，我们可能会收取费用，届时会提前通知。';

  @override
  String get needNameAndDoc => '店名和营业执照照片为必填项';

  @override
  String get accepted => '已收到';

  @override
  String get acceptedBody => '我们会核验营业执照，通常几分钟内就能上地图。结果可在下方“我的申请”中查看。';

  @override
  String registerFailed(String error) {
    return '提交失败：$error';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get fromGallery => '从相册选择';

  @override
  String get regApproved => '已通过 · 已上地图';

  @override
  String regRejected(String reason) {
    return '未通过 · $reason';
  }

  @override
  String get regError => '核验中（出错后重试）';

  @override
  String get regPending => '核验中 · 通常几分钟完成';

  @override
  String get adTitle => '申请广告';

  @override
  String get adWhich => '想要哪种广告？';

  @override
  String get adPlanTopLocal => '街区共享赞助位';

  @override
  String get adPlanTopLocalDesc => '附近5～10家店轮流显示在“吃什么？”和搜索结果顶部。价格最低。';

  @override
  String get adPlanTopSolo => '独享赞助位';

  @override
  String get adPlanTopSoloDesc => '只有你的店显示在搜索和推荐顶部，并标注“赞助”。';

  @override
  String get adPlanCoupon => '优惠券';

  @override
  String get adPlanCouponDesc => '在店铺页面放上优惠券，食客用评论积分领取。';

  @override
  String get adPlanInsta => 'Instagram 本地广告';

  @override
  String get adPlanInstaDesc => '我们替你制作并投放按地区定向的 Instagram 广告。';

  @override
  String get period => '时长';

  @override
  String get contact => '联系方式（电话或邮箱）';

  @override
  String get noteOptional => '备注（可选）';

  @override
  String get submit => '提交';

  @override
  String get sending => '发送中…';

  @override
  String get adNote => '赞助店铺会标注“赞助”，不会与食客评分或认证排名混在一起。价格会在联系时告知。';

  @override
  String get adAccepted => '申请已提交';

  @override
  String get adAcceptedBody => '我们会在一天内联系你，确定价格和开始日期，并说明付款方式。';

  @override
  String get adNeedNameContact => '请填写店名和联系方式';

  @override
  String adFailed(String error) {
    return '提交失败：$error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind认证';
  }

  @override
  String badgePartner(String kind) {
    return '合作品牌 · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '欢迎一人食';
  }

  @override
  String badgeCandidate(String kind) {
    return '未核实';
  }

  @override
  String get myLocation => '我的位置';

  @override
  String get locationDenied => '定位权限已关闭，无法获取你的位置。请在设置中允许。';

  @override
  String get locationOff => '定位服务已关闭，请在设置中开启。';

  @override
  String get locationFailed => '无法获取你的位置，请稍后再试。';

  @override
  String get openSettings => '打开设置';

  @override
  String get findNearby => '查找附近的店';

  @override
  String get noStoresHint => '试试移动地图或减少筛选条件。';

  @override
  String get deleteMyData => '删除我的全部记录';

  @override
  String get deleteMyDataBody => '你的评分、去过的记录、积分、性别和年龄段将从服务器上全部删除，无法恢复。';

  @override
  String get deleteMyDataDone => '已删除全部记录。';

  @override
  String get loadFailed => '加载失败，请检查网络连接。';

  @override
  String get ownerSignIn => '店主登录';

  @override
  String get ownerGate => '登录后即可登记和管理店铺。登记免费。';

  @override
  String get agreeTerms => '我同意使用条款和隐私政策';

  @override
  String get needAgree => '请同意使用条款和隐私政策。';

  @override
  String get soloMainLegend => '👍 = 适合一个人吃的招牌菜';

  @override
  String get noRatingsHint => '还没有评分。如果你去过，来留下第一条吧。';

  @override
  String get navDefault => '地图';

  @override
  String get tooMany => '请求过于频繁，请稍后再试。';

  @override
  String get reachWalk => '步行';

  @override
  String reachCar(int n) {
    return '车程$n分钟';
  }

  @override
  String get reachCarHour => '车程1小时';

  @override
  String etaCar(int n) {
    return '开车约$n分钟';
  }

  @override
  String etaWalk(int n) {
    return '步行约$n分钟';
  }

  @override
  String get navTransit => '公共交通和步行';

  @override
  String get navCar => '开车（导航）';

  @override
  String get partnerRequest => '申请合作';

  @override
  String get partnerTitle => '合作申请';

  @override
  String get partnerIntro =>
      '承诺遵守三项原则的店铺，可获得“一人食认证”标识和门贴贴纸。目前免费。只需一张营业执照照片，店名和地址由我们从执照上核对。';

  @override
  String get partnerP1 => '座位 — 一个人也可以坐任何空位。如可能需要拼桌，会提前说明。';

  @override
  String get partnerP2 => '餐食 — 接受一人份点餐。如有不同，会在菜单和 App 中提前说明。';

  @override
  String get partnerP3 => '服务 — 不给脸色，不催促，一视同仁。';

  @override
  String get partnerPhone => '电话';

  @override
  String get partnerContact => '联系人姓名';

  @override
  String get partnerNote => '备注（可选）';

  @override
  String get partnerSubmit => '发送申请';

  @override
  String get partnerNeedAgree => '请同意全部三项原则。';

  @override
  String partnerDone(String no) {
    return '申请编号 $no\n我们的团队审核后会予以批准。联系我们时请提供此编号。';
  }

  @override
  String get partnersHeader => '合作申请';

  @override
  String get partnerPending => '审核中';

  @override
  String get partnerApproved => '已批准';

  @override
  String partnerRejected(String reason) {
    return '暂缓：$reason';
  }

  @override
  String get partnerFailed => '申请发送失败，请稍后再试。';

  @override
  String get partnerBizDoc => '营业执照';

  @override
  String get partnerBizHint => '请正面拍摄，确保文字清晰。';

  @override
  String get partnerNeedDoc => '请添加执照照片和电话号码。';

  @override
  String get qrLink => '绑定 QR 贴纸';

  @override
  String get qrIntro => '贴好后在这里扫码，即可绑定到这家店。桌贴请先选好桌号，每扫一次桌号会自动加一。';

  @override
  String get qrDoor => '门';

  @override
  String get qrTable => '桌';

  @override
  String get qrCodeHint => '贴纸上的6位编号（相机无法使用时）';

  @override
  String get qrLinkManual => '用编号绑定';

  @override
  String get qrNone => '还没有绑定的贴纸。';

  @override
  String get qrFail => '绑定失败，请检查贴纸编号。';

  @override
  String qrLinked(String where, String code) {
    return '已绑定到$where（$code）';
  }

  @override
  String qrTableN(String n) {
    return '$n号桌';
  }

  @override
  String qrScans(String n, String m) {
    return '扫码$n次 · 近30天$m次';
  }

  @override
  String get travelerMode => '旅行者模式';

  @override
  String get travelerHint => '优先显示当地特色美食，以及美食博客上最常介绍的韩国料理。';

  @override
  String get googleReviews => 'Google 地图评论';

  @override
  String get countryLabel => '你来自哪里？（可选）';

  @override
  String get ratingsByCountry => '按国籍查看评分';

  @override
  String dishFind(String name) {
    return '查找有$name的店';
  }

  @override
  String get dishKnownFor => '招牌菜';

  @override
  String get dishKoreanName => '韩语名称';

  @override
  String get dishGuess => '根据店名和类别推测，实际菜单可能不同。';

  @override
  String get partnerStoreName => '店名';

  @override
  String get partnerBizLater => '营业执照现在可以不传，之后再补充。';

  @override
  String get partnerNeedName => '请填写店名和联系电话。';

  @override
  String get partnerAddBiz => '上传营业执照';

  @override
  String get partnerAddMenu => '上传菜单照片';

  @override
  String get partnerAttached => '已上传。';

  @override
  String get closedNow => '已打烊';

  @override
  String get openOnly => '只看营业中的店';

  @override
  String showClosed(int n) {
    return '还有$n家已打烊的店';
  }

  @override
  String continueWith(String name) {
    return '使用$name继续';
  }

  @override
  String get orEmail => '或使用邮箱';

  @override
  String get socialAgree => '继续即表示你同意《使用条款》和《隐私政策》。';

  @override
  String get loginCancelled => '已取消登录。';

  @override
  String get viewAsGuest => '查看顾客看到的界面';

  @override
  String get ownerAlsoGuest => '你的店主账号也可以当顾客账号使用，“查找”“推荐”“我的记录”标签都可以逛。';

  @override
  String get menuManage => '菜单与翻译';

  @override
  String get menuIntro => '添加菜品和价格后，我们会在美食词典中查找菜名，并用 30 种语言展示给客人。';

  @override
  String get menuAdd => '添加菜品';

  @override
  String get menuEdit => '编辑菜品';

  @override
  String get menuName => '菜名（韩语）';

  @override
  String get menuPrice => '价格（韩元）';

  @override
  String get menuEnName => '英文名（选填）';

  @override
  String get menuEnHint => '翻译有误或缺失时请填写。';

  @override
  String get menuSolo => '可一人点';

  @override
  String get menuSide => '小菜或饮品';

  @override
  String get menuSave => '保存并翻译';

  @override
  String get menuSaved => '已保存。';

  @override
  String get menuUnsaved => '有尚未保存的更改。';

  @override
  String get menuEmpty => '还没有菜品。添加第一道菜吧。';

  @override
  String get menuPreviewLang => '预览语言';

  @override
  String get menuHowDict => '词典';

  @override
  String get menuHowPart => '请确认';

  @override
  String get menuHowOwner => '自行填写';

  @override
  String get menuHowRoman => '仅音译';

  @override
  String get menuHowHelp => '标有“请确认”或“仅音译”的菜品未能在词典中准确找到。请点击该菜品并填写英文名。';

  @override
  String get menuOpenGuest => '客人菜单';

  @override
  String get menuOpenPrint => '打印菜单（PDF）';

  @override
  String get menuNeedQr => '请先生成 QR，菜单通过它的链接打开。';

  @override
  String get menuBadInput => '请输入菜名和价格。';

  @override
  String menuSaveFail(String reason) {
    return '保存失败。$reason';
  }

  @override
  String get menuDelete => '删除';

  @override
  String get menuDone => '完成';

  @override
  String get qrMake => '生成 QR';

  @override
  String get qrMakeIntro => '为门口或每张餐桌生成 QR 并自行打印。客人扫码即可用自己的语言查看菜单。';

  @override
  String qrMakeButton(String where) {
    return '生成$where QR';
  }

  @override
  String get qrMadeNone => '还没有 QR。';

  @override
  String get qrOpenImage => '打开 QR 图片';

  @override
  String get qrCopy => '复制链接';

  @override
  String get qrCopied => '已复制。';

  @override
  String get qrMakeFail => '无法生成 QR，请重试。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => '搜尋';

  @override
  String get tabRecommend => '為你推薦';

  @override
  String get tabMy => '我的紀錄';

  @override
  String get tabOwner => '店家';

  @override
  String get language => '語言';

  @override
  String get langSystem => '依照系統';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '確定';

  @override
  String get close => '關閉';

  @override
  String get retry => '重試';

  @override
  String get onboardTitle => '只收錄歡迎一個人來的店';

  @override
  String get onboardSub => '認證店家承諾了以下三點。其他店家則是看起來適合一人食的候選店。';

  @override
  String get principleSeatTitle => '隨便坐';

  @override
  String get principleSeatBody => '只要有空位，一個人也能坐兩人桌或四人桌。可能請你併桌的店會事先說明。';

  @override
  String get principleMealTitle => '一人份也好好上';

  @override
  String get principleMealBody => '可以點一人份。小菜會減少的店會事先說明。';

  @override
  String get principleRespectTitle => '不用看臉色';

  @override
  String get principleRespectBody => '不會催你，也不會請你換位子。';

  @override
  String get onboardLocation =>
      '允許定位後可推薦附近的店。App 開啟期間，在店家附近停留超過10分鐘會自動記為「去過」。紀錄隨時可在「我的紀錄」中刪除。';

  @override
  String get start => '開始使用';

  @override
  String get roleTitle => '你打算怎麼使用？';

  @override
  String get roleCustomer => '我是顧客';

  @override
  String get roleCustomerBody => '不用註冊。評分和紀錄只以匿名裝置 ID 存在伺服器上，可在「我的紀錄」中全部刪除。';

  @override
  String get roleOwner => '店家登入';

  @override
  String get roleOwnerBody => '用營業登記證登錄店家，並管理菜單和 QR 碼。';

  @override
  String get ownerLoginTitle => '店家登入';

  @override
  String get ownerSignupTitle => '店家註冊';

  @override
  String get email => '電子郵件';

  @override
  String get password => '密碼';

  @override
  String get passwordHint => '至少8個字元';

  @override
  String get ownerName => '姓名或店名';

  @override
  String get phone => '電話';

  @override
  String get signIn => '登入';

  @override
  String get signUp => '註冊';

  @override
  String get switchToSignup => '還沒有帳號 · 註冊';

  @override
  String get switchToLogin => '已有帳號 · 登入';

  @override
  String get loginFailed => '電子郵件或密碼不正確';

  @override
  String get emailExists => '這個電子郵件已經註冊過了';

  @override
  String authFailed(String error) {
    return '無法登入：$error';
  }

  @override
  String get ownerTerms => '註冊即表示你同意我們向韓國國稅廳查核營業資料。';

  @override
  String get ownerHomeTitle => '店家';

  @override
  String get howItWorks => '登錄店家（免費）→ 自動核對營業登記證 → 通過後，在地圖上顯示為「一人食認證」店家。';

  @override
  String get myStores => '我的店家';

  @override
  String get noStores => '還沒有登錄的店家。上傳營業登記證照片，幾分鐘內就能上地圖。';

  @override
  String get registerStore => '登錄店家';

  @override
  String get free => '免費';

  @override
  String get sponsorBuy => '購買贊助版位';

  @override
  String sponsoredUntil(String date) {
    return '贊助至 $date';
  }

  @override
  String get notSponsored => '未贊助';

  @override
  String get registrationsHeader => '登錄申請';

  @override
  String get ordersHeader => '付款紀錄';

  @override
  String get orderPaid => '已付款';

  @override
  String get orderPending => '待付款';

  @override
  String get orderFailed => '失敗';

  @override
  String get deleteAccount => '刪除帳號';

  @override
  String get deleteAccountBody =>
      '你的電子郵件、密碼、姓名、電話、登錄申請（包含營業登記證與菜單照片）及廣告申請將立即刪除，無法復原。已通過並上地圖的店家會保留，但不再與此帳號連結。付款紀錄將依法律規定的期間保存。';

  @override
  String get deleteAccountDone => '帳號已刪除。';

  @override
  String get deleteAccountFailed => '無法刪除帳號，請稍後再試。';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get termsOfUse => '使用條款';

  @override
  String get support => '聯絡我們';

  @override
  String get signOut => '登出';

  @override
  String get adInquiry => '優惠券與 Instagram 廣告諮詢';

  @override
  String loggedInAs(String email) {
    return '已登入：$email';
  }

  @override
  String get payTitle => '贊助版位';

  @override
  String get chooseStore => '哪一家店？';

  @override
  String get chooseProduct => '方案';

  @override
  String get duration => '期間';

  @override
  String monthsN(int n) {
    return '$n個月';
  }

  @override
  String perMonth(String price) {
    return '$price/月';
  }

  @override
  String total(String amount) {
    return '合計 $amount';
  }

  @override
  String get payNow => '付款';

  @override
  String get payOpening => '已在瀏覽器開啟付款頁面。付款完成後請回到這裡。';

  @override
  String get payWaiting => '正在確認付款…';

  @override
  String get payDone => '付款完成，贊助版位已開始顯示。';

  @override
  String payFailed(String reason) {
    return '付款失敗：$reason';
  }

  @override
  String get payNeedStore => '請先登錄店家並通過審核。';

  @override
  String get payTestNote => '目前是測試付款模式（不會實際扣款）。';

  @override
  String get priceOnRequest => '洽詢';

  @override
  String get sponsorExplain => '贊助店家會在搜尋和推薦中排在前面，並一律標示「贊助」。不會與顧客評分排名混在一起。';

  @override
  String get searchHint => '搜尋店名、餐點、地區或車站';

  @override
  String get placesHeader => '地點';

  @override
  String get storesHeader => '店家';

  @override
  String get noStoresYet => '目前沒有符合條件的店家';

  @override
  String searchNothing(String q) {
    return '找不到「$q」的結果';
  }

  @override
  String get filterHonbap => '一人食';

  @override
  String get filterHonsul => '一人小酌';

  @override
  String get reset => '重設';

  @override
  String get registerMyStore => '登錄我的店';

  @override
  String get sponsored => '贊助';

  @override
  String get visitedBefore => '去過';

  @override
  String menuMatch(String menu) {
    return '餐點：$menu';
  }

  @override
  String get mapNeedsKey =>
      '填入 Naver 地圖 Client ID 後，這裡會顯示地圖。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => '一人食承諾';

  @override
  String get soloMenu => '一人份餐點';

  @override
  String get approx => '約';

  @override
  String get estimateNote => '標示「約」的價格是店家確認前的估計值，可能與實際價格不同。';

  @override
  String get ourRatings => '顧客評分';

  @override
  String get naverReviews => 'Naver 評論';

  @override
  String get directions => '路線';

  @override
  String get didYouVisit => '去過了嗎？';

  @override
  String get myRating => '我的評分（點一下可更改）';

  @override
  String get markVisited => '記為去過';

  @override
  String get markedVisited => '已記為去過（點一下取消）';

  @override
  String get visitedSaved => '已記為去過';

  @override
  String get visitedRemoved => '已刪除紀錄';

  @override
  String get reportButton => '不適合一個人去，或已歇業';

  @override
  String get reportWhat => '遇到什麼問題？';

  @override
  String reportDone(String reason, int n) {
    return '已收到回報（$reason，共$n筆）。我們確認後會更新。';
  }

  @override
  String get preCertCandidate => '這家店尚未認證。因為常被用「一人食」搜尋到，所以列為候選。如果不對，請在下方告訴我們。';

  @override
  String get preCertFranchise => '這家店尚未認證，但一個人來的客人很常見。';

  @override
  String get seat => '座位';

  @override
  String get seatPromise => '隨便坐';

  @override
  String get meal => '餐點';

  @override
  String get mealPromise => '一人份也好好上';

  @override
  String get sameForSolo => '點一人份也一樣上菜';

  @override
  String get service => '服務';

  @override
  String get servicePromise => '不用看臉色';

  @override
  String headsUp(Object note) {
    return '事先說明：$note';
  }

  @override
  String get noRatingsYet => '尚無評分';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n則評分';
  }

  @override
  String howWasIt(String name) {
    return '$name怎麼樣？';
  }

  @override
  String get tapOnce => '點一下就好。第一次評分可得100p。';

  @override
  String get later => '稍後';

  @override
  String get recTitle => '今天一個人去哪裡吃？';

  @override
  String get recSub => '在3公里內，綜合你平常的價位、距離、評分和去過的店來推薦。';

  @override
  String get surpriseButton => '幫我選一家';

  @override
  String get byScore => '依分數';

  @override
  String get all => '全部';

  @override
  String recError(String error) {
    return '無法載入推薦：$error';
  }

  @override
  String get recEmpty => '附近還沒有登錄的店家';

  @override
  String get profileTitle => '看看跟你相似的人去過哪裡（選填）';

  @override
  String get similarTooltip => '跟我相似的人的推薦';

  @override
  String soloMenuPrice(String price) {
    return '一人份餐點約 $price';
  }

  @override
  String get myTitle => '我的一人食紀錄';

  @override
  String get points => '點數';

  @override
  String get ratings => '評分';

  @override
  String get visits => '去過';

  @override
  String get badge => '徽章';

  @override
  String get notYet => '尚無';

  @override
  String get pointsNote => '每家店第一次評分可得100p，評分滿5、20、50家可獲得徽章和獎勵。';

  @override
  String get favorites => '我的愛店（👍以上）';

  @override
  String get favoritesEmpty => '還沒有。替去過的店按👍，就會出現在這裡。';

  @override
  String get notAgain => '不會再去';

  @override
  String get visitsHeader => '去過（GPS 自動記錄）';

  @override
  String get visitsNote => 'App 開啟期間，會以最近的店家記錄。記錯了？點 ✕ 刪除，伺服器上的紀錄也會一併刪除。';

  @override
  String get auto => '自動';

  @override
  String get manual => '手動';

  @override
  String get areYouOwner => '你是店家嗎？';

  @override
  String get ownerArea => '店家頁面';

  @override
  String get adRequest => '申請廣告';

  @override
  String get registerTitle => '登錄我的店';

  @override
  String get myRegistrations => '我的申請';

  @override
  String get promise3 => '一人食三項承諾';

  @override
  String get promise3Body => '① 一個人也歡迎坐任何位子 ② 一人份也好好上（有不同會事先說明） ③ 不讓客人看臉色';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '電話（選填）';

  @override
  String get kind => '類型';

  @override
  String get cuisinesMulti => '料理類別（可複選）';

  @override
  String get drinksMulti => '酒類（可複選）';

  @override
  String get seatQuestion => '座位 — 客滿時，可能會請一個人的客人併桌嗎？';

  @override
  String get shareNoteHint => '什麼時候、哪些座位（例：平日午餐的四人桌）';

  @override
  String get soloNoteHint => '點一人份時有什麼不同（例：小菜4樣 → 3樣）。沒有就留空';

  @override
  String get bizDocRequired => '營業登記證照片（必填）';

  @override
  String get bizDocNote =>
      '照片會上傳到我們的伺服器，自動辨識登記號碼、店名和負責人，並與韓國國稅廳的登記資料核對後審核。照片不公開保存，只用於核對，刪除帳號時會一併刪除。';

  @override
  String get bizDocUpload => '上傳營業登記證';

  @override
  String get menuPhotosOptional => '菜單照片（選填，可多張）';

  @override
  String get menuPhotosNote => '我們會辨識餐點名稱和價格，用於「一人份餐點」說明和推薦。';

  @override
  String get submitRegister => '送出';

  @override
  String get registering => '上傳中…';

  @override
  String get registerFree => '登錄免費。店家評分累積到一定數量後，我們可能會收取費用，屆時會事先通知。';

  @override
  String get needNameAndDoc => '店名和營業登記證照片為必填';

  @override
  String get accepted => '已收到';

  @override
  String get acceptedBody => '我們會核對營業登記證，通常幾分鐘內就能上地圖。結果可在下方「我的申請」查看。';

  @override
  String registerFailed(String error) {
    return '送出失敗：$error';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get fromGallery => '從相簿選擇';

  @override
  String get regApproved => '已通過 · 已上地圖';

  @override
  String regRejected(String reason) {
    return '未通過 · $reason';
  }

  @override
  String get regError => '確認中（發生錯誤，重試中）';

  @override
  String get regPending => '確認中 · 通常幾分鐘內完成';

  @override
  String get adTitle => '申請廣告';

  @override
  String get adWhich => '想要哪一種廣告？';

  @override
  String get adPlanTopLocal => '商圈共享贊助版位';

  @override
  String get adPlanTopLocalDesc => '附近5～10家店輪流顯示在「吃什麼？」和搜尋結果最上方。最划算。';

  @override
  String get adPlanTopSolo => '獨享贊助版位';

  @override
  String get adPlanTopSoloDesc => '只有你的店顯示在搜尋和推薦最上方，並標示「贊助」。';

  @override
  String get adPlanCoupon => '折價券';

  @override
  String get adPlanCouponDesc => '在店家頁面放上折價券，顧客用評論點數領取。';

  @override
  String get adPlanInsta => 'Instagram 在地廣告';

  @override
  String get adPlanInstaDesc => '我們幫你製作並投放鎖定地區的 Instagram 廣告。';

  @override
  String get period => '期間';

  @override
  String get contact => '聯絡方式（電話或電子郵件）';

  @override
  String get noteOptional => '備註（選填）';

  @override
  String get submit => '送出';

  @override
  String get sending => '傳送中…';

  @override
  String get adNote => '贊助店家會標示「贊助」，不會與顧客評分或認證排名混在一起。價格會在聯絡時告知。';

  @override
  String get adAccepted => '申請已送出';

  @override
  String get adAcceptedBody => '我們會在一天內與你聯絡，確定價格和開始日期，並說明付款方式。';

  @override
  String get adNeedNameContact => '請填寫店名和聯絡方式';

  @override
  String adFailed(String error) {
    return '送出失敗：$error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind認證';
  }

  @override
  String badgePartner(String kind) {
    return '合作品牌 · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '歡迎一人食';
  }

  @override
  String badgeCandidate(String kind) {
    return '未確認';
  }

  @override
  String get myLocation => '我的位置';

  @override
  String get locationDenied => '定位權限已關閉，無法取得你的位置。請到設定中允許。';

  @override
  String get locationOff => '定位服務已關閉，請到設定中開啟。';

  @override
  String get locationFailed => '無法取得你的位置，請稍後再試。';

  @override
  String get openSettings => '開啟設定';

  @override
  String get findNearby => '搜尋附近的店';

  @override
  String get noStoresHint => '試著移動地圖或減少篩選條件。';

  @override
  String get deleteMyData => '刪除我的所有紀錄';

  @override
  String get deleteMyDataBody => '你的評分、造訪紀錄、點數、性別和年齡層將從伺服器上全部刪除，無法復原。';

  @override
  String get deleteMyDataDone => '已刪除所有紀錄。';

  @override
  String get loadFailed => '無法載入，請檢查網路連線。';

  @override
  String get ownerSignIn => '店家登入';

  @override
  String get ownerGate => '登入後即可登錄和管理店家。登錄免費。';

  @override
  String get agreeTerms => '我同意使用條款和隱私權政策';

  @override
  String get needAgree => '請同意使用條款和隱私權政策。';

  @override
  String get soloMainLegend => '👍 = 適合一個人吃的招牌菜';

  @override
  String get noRatingsHint => '還沒有評分。如果你去過，歡迎留下第一則評分。';

  @override
  String get navDefault => '地圖';

  @override
  String get tooMany => '請求次數過多，請稍後再試。';

  @override
  String get reachWalk => '步行';

  @override
  String reachCar(int n) {
    return '車程$n分鐘';
  }

  @override
  String get reachCarHour => '車程1小時';

  @override
  String etaCar(int n) {
    return '開車約$n分鐘';
  }

  @override
  String etaWalk(int n) {
    return '步行約$n分鐘';
  }

  @override
  String get navTransit => '大眾運輸與步行';

  @override
  String get navCar => '開車（導航）';

  @override
  String get partnerRequest => '申請合作';

  @override
  String get partnerTitle => '合作申請';

  @override
  String get partnerIntro =>
      '承諾遵守三項原則的店家，可獲得「一人食認證」標示和門口貼紙。目前免費。只需要一張營業登記證照片，店名和地址由我們從登記證上確認。';

  @override
  String get partnerP1 => '座位 — 一個人也能坐任何空位。如可能需要併桌，會事先說明。';

  @override
  String get partnerP2 => '餐點 — 接受一人份點餐。如有不同，會在菜單和 App 上事先說明。';

  @override
  String get partnerP3 => '服務 — 不給臉色、不催促，一樣熱情招待。';

  @override
  String get partnerPhone => '電話';

  @override
  String get partnerContact => '聯絡人姓名';

  @override
  String get partnerNote => '備註（選填）';

  @override
  String get partnerSubmit => '送出申請';

  @override
  String get partnerNeedAgree => '請同意全部三項原則。';

  @override
  String partnerDone(String no) {
    return '申請編號 $no\n我們的團隊確認後會核准。聯絡我們時請提供這個編號。';
  }

  @override
  String get partnersHeader => '合作申請';

  @override
  String get partnerPending => '審核中';

  @override
  String get partnerApproved => '已核准';

  @override
  String partnerRejected(String reason) {
    return '暫緩：$reason';
  }

  @override
  String get partnerFailed => '無法送出申請，請稍後再試。';

  @override
  String get partnerBizDoc => '營業登記證';

  @override
  String get partnerBizHint => '請從正面拍攝，讓文字清楚可見。';

  @override
  String get partnerNeedDoc => '請加上登記證照片和電話號碼。';

  @override
  String get qrLink => '綁定 QR 貼紙';

  @override
  String get qrIntro => '貼好後在這裡掃描，就會綁定到這家店。桌貼請先選好桌號，每掃一次桌號會自動加一。';

  @override
  String get qrDoor => '門口';

  @override
  String get qrTable => '桌子';

  @override
  String get qrCodeHint => '貼紙上的6碼編號（相機無法使用時）';

  @override
  String get qrLinkManual => '用編號綁定';

  @override
  String get qrNone => '還沒有綁定的貼紙。';

  @override
  String get qrFail => '無法綁定，請確認貼紙編號。';

  @override
  String qrLinked(String where, String code) {
    return '已綁定到$where（$code）';
  }

  @override
  String qrTableN(String n) {
    return '$n號桌';
  }

  @override
  String qrScans(String n, String m) {
    return '掃描$n次 · 近30天$m次';
  }

  @override
  String get travelerMode => '旅人模式';

  @override
  String get travelerHint => '優先顯示當地特色美食，以及美食部落格最常介紹的韓國料理。';

  @override
  String get googleReviews => 'Google 地圖評論';

  @override
  String get countryLabel => '你來自哪裡？（選填）';

  @override
  String get ratingsByCountry => '依國籍查看評分';

  @override
  String dishFind(String name) {
    return '搜尋有賣$name的店';
  }

  @override
  String get dishKnownFor => '招牌菜';

  @override
  String get dishKoreanName => '韓文名稱';

  @override
  String get dishGuess => '這是根據店名和類別推測的，實際菜單可能不同。';

  @override
  String get partnerStoreName => '店名';

  @override
  String get partnerBizLater => '營業登記證現在可以不上傳，之後再補。';

  @override
  String get partnerNeedName => '請填寫店名與聯絡電話。';

  @override
  String get partnerAddBiz => '上傳營業登記證';

  @override
  String get partnerAddMenu => '上傳菜單照片';

  @override
  String get partnerAttached => '已上傳。';

  @override
  String get closedNow => '已打烊';

  @override
  String get openOnly => '只看營業中的店家';

  @override
  String showClosed(int n) {
    return '另有$n家已打烊的店';
  }

  @override
  String continueWith(String name) {
    return '使用$name繼續';
  }

  @override
  String get orEmail => '或使用電子郵件';

  @override
  String get socialAgree => '繼續即表示你同意《使用條款》與《隱私權政策》。';

  @override
  String get loginCancelled => '已取消登入。';

  @override
  String get viewAsGuest => '查看顧客看到的畫面';

  @override
  String get ownerAlsoGuest => '你的店主帳號也能當作顧客帳號使用，「尋找」「推薦」「我的紀錄」分頁都可以逛。';

  @override
  String get menuManage => '菜單與翻譯';

  @override
  String get menuIntro => '新增餐點和價格後，我們會在美食辭典中查詢名稱，並以 30 種語言顯示給客人。';

  @override
  String get menuAdd => '新增餐點';

  @override
  String get menuEdit => '編輯餐點';

  @override
  String get menuName => '餐點名稱（韓文）';

  @override
  String get menuPrice => '價格（韓元）';

  @override
  String get menuEnName => '英文名稱（選填）';

  @override
  String get menuEnHint => '翻譯有誤或缺漏時請填寫。';

  @override
  String get menuSolo => '可一人點';

  @override
  String get menuSide => '小菜或飲料';

  @override
  String get menuSave => '儲存並翻譯';

  @override
  String get menuSaved => '已儲存。';

  @override
  String get menuUnsaved => '有尚未儲存的變更。';

  @override
  String get menuEmpty => '還沒有餐點。新增第一道菜吧。';

  @override
  String get menuPreviewLang => '預覽語言';

  @override
  String get menuHowDict => '辭典';

  @override
  String get menuHowPart => '請確認';

  @override
  String get menuHowOwner => '自行填寫';

  @override
  String get menuHowRoman => '僅音譯';

  @override
  String get menuHowHelp => '標示「請確認」或「僅音譯」的餐點未能在辭典中準確找到。請點選該餐點並填寫英文名稱。';

  @override
  String get menuOpenGuest => '客人菜單';

  @override
  String get menuOpenPrint => '列印菜單（PDF）';

  @override
  String get menuNeedQr => '請先製作 QR，菜單會透過它的連結開啟。';

  @override
  String get menuBadInput => '請輸入名稱和價格。';

  @override
  String menuSaveFail(String reason) {
    return '無法儲存。$reason';
  }

  @override
  String get menuDelete => '刪除';

  @override
  String get menuDone => '完成';

  @override
  String get qrMake => '製作 QR';

  @override
  String get qrMakeIntro => '為門口或每張餐桌製作 QR 並自行列印。客人掃描後即可用自己的語言看菜單。';

  @override
  String qrMakeButton(String where) {
    return '製作$where QR';
  }

  @override
  String get qrMadeNone => '還沒有 QR。';

  @override
  String get qrOpenImage => '開啟 QR 圖片';

  @override
  String get qrCopy => '複製連結';

  @override
  String get qrCopied => '已複製。';

  @override
  String get qrMakeFail => '無法製作 QR，請再試一次。';
}
