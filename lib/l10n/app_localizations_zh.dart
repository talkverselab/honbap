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
  String get tabFind => '搜索';

  @override
  String get tabRecommend => '为你推荐';

  @override
  String get tabMy => '我的记录';

  @override
  String get tabOwner => '老板';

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
  String get onboardTitle => '只收一个人也自在的店';

  @override
  String get onboardSub => '认证店铺承诺了以下三件事。其他店铺则是看起来适合一个人去的候选。';

  @override
  String get principleSeatTitle => '哪个座位都行';

  @override
  String get principleSeatBody => '只要有空位，一个人也能坐双人桌或四人桌。可能请你拼桌的店铺会提前告知。';

  @override
  String get principleMealTitle => '一人份也不马虎';

  @override
  String get principleMealBody => '接受一人份点餐。小菜会变少的店铺会提前告知。';

  @override
  String get principleRespectTitle => '不用看脸色';

  @override
  String get principleRespectBody => '不会催你，也不会让你换座位。';

  @override
  String get onboardLocation => '允许位置权限后，会推荐附近的店铺；App 打开期间在店铺附近停留超过 10 分钟，就会自动记录为“去过的店”。记录随时可在“我的记录”删除。';

  @override
  String get start => '开始使用';

  @override
  String get roleTitle => '你打算怎么使用？';

  @override
  String get roleCustomer => '以顾客身份开始';

  @override
  String get roleCustomerBody => '无需注册，立即使用。评价和记录不留姓名，只以设备编号保存在服务器，并可在“我的记录”全部删除。';

  @override
  String get roleOwner => '老板登录・注册';

  @override
  String get roleOwnerBody => '用营业执照登记店铺，并购买赞助展示。';

  @override
  String get ownerLoginTitle => '老板登录';

  @override
  String get ownerSignupTitle => '老板注册';

  @override
  String get email => '邮箱';

  @override
  String get password => '密码';

  @override
  String get passwordHint => '至少 8 个字符';

  @override
  String get ownerName => '姓名或店名';

  @override
  String get phone => '联系电话';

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
    return '无法登录：$error';
  }

  @override
  String get ownerTerms => '注册即表示你同意我们向韩国国税厅查询你的营业信息。';

  @override
  String get ownerHomeTitle => '老板';

  @override
  String get howItWorks => '登记店铺（免费）→ 自动核验营业执照 → 通过后会以“一人食认证”店铺显示在地图上。';

  @override
  String get myStores => '我的店铺';

  @override
  String get noStores => '还没有登记的店铺。只要上传营业执照照片，几分钟内就会出现在地图上。';

  @override
  String get registerStore => '登记店铺';

  @override
  String get free => '免费';

  @override
  String get sponsorBuy => '购买赞助展示';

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
  String get orderPending => '未付款';

  @override
  String get orderFailed => '失败';

  @override
  String get deleteAccount => '注销账号';

  @override
  String get deleteAccountBody => '邮箱、密码、姓名、电话、登记申请（含营业执照和菜单照片）及广告申请内容会立即删除，且无法恢复。已通过并上线地图的店铺会保留，但与此账号的关联将解除。付款记录会按法律规定的期限保存。';

  @override
  String get deleteAccountDone => '账号已注销。';

  @override
  String get deleteAccountFailed => '无法删除，请稍后再试。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfUse => '用户协议';

  @override
  String get support => '联系我们';

  @override
  String get signOut => '退出登录';

  @override
  String get adInquiry => '优惠券・Instagram 广告咨询';

  @override
  String loggedInAs(String email) {
    return '已用 $email 登录';
  }

  @override
  String get payTitle => '购买赞助展示';

  @override
  String get chooseStore => '哪家店？';

  @override
  String get chooseProduct => '套餐';

  @override
  String get duration => '期限';

  @override
  String monthsN(int n) {
    return '$n 个月';
  }

  @override
  String perMonth(String price) {
    return '每月 $price';
  }

  @override
  String total(String amount) {
    return '支付金额 $amount';
  }

  @override
  String get payNow => '支付';

  @override
  String get payOpening => '已在浏览器打开支付页面。支付完成后请回到这里。';

  @override
  String get payWaiting => '正在确认支付…';

  @override
  String get payDone => '支付完成，赞助展示即将开始。';

  @override
  String payFailed(String reason) {
    return '支付失败：$reason';
  }

  @override
  String get payNeedStore => '请先登记店铺并通过审核。';

  @override
  String get payTestNote => '当前为测试支付模式（不会实际扣款）。';

  @override
  String get priceOnRequest => '咨询后报价';

  @override
  String get sponsorExplain => '赞助店铺会优先出现在搜索和推荐中，并始终标注“赞助”。不会混入顾客评价排名。';

  @override
  String get searchHint => '按店名、菜品、地区或车站搜索';

  @override
  String get placesHeader => '地点';

  @override
  String get storesHeader => '店铺';

  @override
  String get noStoresYet => '暂时还没有符合条件的店铺';

  @override
  String searchNothing(String q) {
    return '没有找到“$q”的结果';
  }

  @override
  String get filterHonbap => '一人食';

  @override
  String get filterHonsul => '一人饮';

  @override
  String get reset => '重置';

  @override
  String get registerMyStore => '登记我的店';

  @override
  String get sponsored => '赞助';

  @override
  String get visitedBefore => '去过的店';

  @override
  String menuMatch(String menu) {
    return '菜单：$menu';
  }

  @override
  String get mapNeedsKey => '填入 Naver 地图 Client ID 后，这里就会显示地图。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => '一人食承诺';

  @override
  String get soloMenu => '一人份菜单';

  @override
  String get approx => '约';

  @override
  String get estimateNote => '标有“约”的价格是总部或店铺确认前的估计值，可能与实际价格不同。';

  @override
  String get ourRatings => '顾客评价';

  @override
  String get naverReviews => '查看 Naver 评论';

  @override
  String get directions => '导航';

  @override
  String get didYouVisit => '去过了吗？';

  @override
  String get myRating => '我的评价（点击可修改）';

  @override
  String get markVisited => '记为去过';

  @override
  String get markedVisited => '已记为去过（点击删除）';

  @override
  String get visitedSaved => '已记为去过的店';

  @override
  String get visitedRemoved => '已删除记录';

  @override
  String get reportButton => '这家店不适合一个人或已关门';

  @override
  String get reportWhat => '遇到了什么问题？';

  @override
  String reportDone(String reason, int n) {
    return '已收到反馈（$reason $n 条）。确认后会更新。';
  }

  @override
  String get preCertCandidate => '这家店尚未认证。因为常被以“一人食・一人饮”搜索到，所以列为候选。如果不符合，请在下方告诉我们。';

  @override
  String get preCertFranchise => '这家店尚未认证，但常有一个人来的顾客，所以一并显示。';

  @override
  String get seat => '座位';

  @override
  String get seatPromise => '哪个座位都能坐';

  @override
  String get meal => '餐食';

  @override
  String get mealPromise => '一人份也好好上菜';

  @override
  String get sameForSolo => '一人点餐也一样上菜';

  @override
  String get service => '服务';

  @override
  String get servicePromise => '不让你看脸色';

  @override
  String get headsUp => '提前告知：{note}';

  @override
  String get noRatingsYet => '暂无评价';

  @override
  String ratingLine(String avg, int n) {
    return '$avg 分 · $n 条评价';
  }

  @override
  String howWasIt(String name) {
    return '$name 怎么样？';
  }

  @override
  String get tapOnce => '只需点一下。首次评价得 100p。';

  @override
  String get later => '稍后';

  @override
  String get recTitle => '今天想去哪儿一个人吃？';

  @override
  String get recSub => '综合当前位置 3 公里内的常吃价位、距离、评价和去过的店来推荐。';

  @override
  String get surpriseButton => '不知道吃什么';

  @override
  String get byScore => '按分数排序';

  @override
  String get all => '全部';

  @override
  String recError(String error) {
    return '无法加载推荐：$error';
  }

  @override
  String get recEmpty => '附近还没有登记的店铺';

  @override
  String get profileTitle => '也看看和我相似的人去过的店（选填）';

  @override
  String get similarTooltip => '和我相似的人推荐';

  @override
  String soloMenuPrice(String price) {
    return '一人份菜单 约 $price';
  }

  @override
  String get myTitle => '我的一人食记录';

  @override
  String get points => '积分';

  @override
  String get ratings => '评价';

  @override
  String get visits => '去过';

  @override
  String get badge => '徽章';

  @override
  String get notYet => '暂无';

  @override
  String get pointsNote => '每家店首次评价得 100p，评价满 5・20・50 家可获得徽章和奖励。';

  @override
  String get favorites => '我的常去地图（👍 以上）';

  @override
  String get favoritesEmpty => '还没有。给去过的店点 👍，就会累积在这里。';

  @override
  String get notAgain => '不会再去的店';

  @override
  String get visitsHeader => '去过的店（GPS 自动记录）';

  @override
  String get visitsNote => 'App 打开期间会记录为最近的店铺。记错了请点 ✕ 删除，删除的记录也会从服务器移除。';

  @override
  String get auto => '自动';

  @override
  String get manual => '手动';

  @override
  String get areYouOwner => '你是老板吗？';

  @override
  String get ownerArea => '老板专区';

  @override
  String get adRequest => '申请广告';

  @override
  String get registerTitle => '登记我的店';

  @override
  String get myRegistrations => '我的申请';

  @override
  String get promise3 => '一人食三项承诺';

  @override
  String get promise3Body => '① 任何座位都欢迎一个人 ② 一人份也不马虎（有不同之处会提前告知） ③ 不让顾客看脸色';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '联系电话（选填）';

  @override
  String get kind => '类型';

  @override
  String get cuisinesMulti => '菜系（可多选）';

  @override
  String get drinksMulti => '酒类（可多选）';

  @override
  String get seatQuestion => '座位 — 客满时可能请顾客拼桌吗？';

  @override
  String get shareNoteHint => '什么时候、哪些座位（例：工作日午餐的四人桌）';

  @override
  String get soloNoteHint => '一人点餐时有什么不同（例：小菜 4 样 → 3 样）。没有就留空';

  @override
  String get bizDocRequired => '营业执照照片（必填）';

  @override
  String get bizDocNote => '照片会上传到服务器，由服务器自动读取营业登记号、商号和负责人，并与韩国国税厅的登记信息核对后通过审核。照片不公开保存，只用于核验，注销账号时也会一并删除。';

  @override
  String get bizDocUpload => '上传营业执照';

  @override
  String get menuPhotosOptional => '菜单照片（选填，可多张）';

  @override
  String get menuPhotosNote => '会读取菜名和价格，用于“一人份菜单”介绍和推荐。';

  @override
  String get submitRegister => '提交申请';

  @override
  String get registering => '上传中…';

  @override
  String get registerFree => '登记免费。当顾客评价积累到一定数量后，可能会开始收费，届时会提前通知你。';

  @override
  String get needNameAndDoc => '店名和营业执照照片为必填项';

  @override
  String get accepted => '已受理';

  @override
  String get acceptedBody => '核验营业执照后，通常几分钟内就会出现在地图上。结果可在下方“我的申请”查看。';

  @override
  String registerFailed(String error) {
    return '申请失败：$error';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get fromGallery => '从相册选择';

  @override
  String get regApproved => '已通过 · 已上线地图';

  @override
  String regRejected(String reason) {
    return '未通过 · $reason';
  }

  @override
  String get regError => '审核中（出错，正在重试）';

  @override
  String get regPending => '审核中 · 通常几分钟内完成';

  @override
  String get adTitle => '申请广告';

  @override
  String get adWhich => '想要哪种广告？';

  @override
  String get adPlanTopLocal => '商圈联合置顶';

  @override
  String get adPlanTopLocalDesc => '同一商圈的 5～10 家店轮流出现在“吃什么？”和搜索结果最上方。最便宜。';

  @override
  String get adPlanTopSolo => '独家置顶';

  @override
  String get adPlanTopSoloDesc => '只有你的店以“赞助”标注出现在搜索和推荐最上方。';

  @override
  String get adPlanCoupon => '优惠券';

  @override
  String get adPlanCouponDesc => '在店铺页面放上优惠券，顾客用评论积分领取。';

  @override
  String get adPlanInsta => 'Instagram 本地广告代投';

  @override
  String get adPlanInstaDesc => '帮你制作并投放“○○区一人食・一人饮好店”的本地定向广告。';

  @override
  String get period => '期限';

  @override
  String get contact => '联系方式（电话或邮箱）';

  @override
  String get noteOptional => '备注（选填）';

  @override
  String get submit => '提交申请';

  @override
  String get sending => '发送中…';

  @override
  String get adNote => '赞助店铺会在结果中标注“赞助”，不会混入顾客评价或认证排名。价格会在联系时说明。';

  @override
  String get adAccepted => '申请已提交';

  @override
  String get adAcceptedBody => '我们会在一天内联系你，确定价格和开始日期，届时也会说明付款方式。';

  @override
  String get adNeedNameContact => '请填写店名和联系方式';

  @override
  String adFailed(String error) {
    return '申请失败：$error';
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
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind候选';
  }

  @override
  String get myLocation => '我的位置';

  @override
  String get locationDenied => '位置权限已关闭，无法使用当前位置。请在设置中允许。';

  @override
  String get locationOff => '定位服务已关闭，请在设置中打开。';

  @override
  String get locationFailed => '无法获取当前位置，请稍后再点一次。';

  @override
  String get openSettings => '打开设置';

  @override
  String get findNearby => '搜索附近店铺';

  @override
  String get noStoresHint => '试试移动地图或减少筛选条件。';

  @override
  String get deleteMyData => '删除我的所有记录';

  @override
  String get deleteMyDataBody => '我的评价、到访记录、积分、性别和年龄段会从服务器全部删除，且无法恢复。';

  @override
  String get deleteMyDataDone => '已删除所有记录。';

  @override
  String get loadFailed => '无法加载，请检查网络连接。';

  @override
  String get ownerSignIn => '老板登录・注册';

  @override
  String get ownerGate => '请登录以登记和管理店铺。登记免费。';

  @override
  String get agreeTerms => '我同意用户协议和隐私政策';

  @override
  String get needAgree => '请同意用户协议和隐私政策。';

  @override
  String get soloMainLegend => '👍 = 适合一个人吃的招牌菜';

  @override
  String get noRatingsHint => '还没有评价。如果去过，请留下第一条评价。';

  @override
  String get navDefault => '默认地图';

  @override
  String get tooMany => '请求过多，请稍后再试。';

  @override
  String get tierCertified => '一人食认证';

  @override
  String get tierPartner => '合作品牌';

  @override
  String get tierFranchise => '一人食 OK';

  @override
  String get tierCandidate => '一人食候选';

  @override
  String get kindHonbap => '一人食';

  @override
  String get kindHonsul => '一人饮';

  @override
  String get kindBoth => '一人食饮';

  @override
  String get cuisineKorean => '韩餐';

  @override
  String get cuisineChinese => '中餐';

  @override
  String get cuisineJapanese => '日料';

  @override
  String get cuisineWestern => '西餐';

  @override
  String get cuisineSnack => '韩式小吃';

  @override
  String get cuisineMeat => '烤肉・烧烤';

  @override
  String get cuisineChicken => '炸鸡';

  @override
  String get cuisineBurgerPizza => '汉堡・披萨';

  @override
  String get cuisineAsian => '亚洲菜';

  @override
  String get cuisineCafe => '咖啡・甜点';

  @override
  String get cuisineBar => '酒吧';

  @override
  String get drinkSoju => '烧酒';

  @override
  String get drinkBeer => '啤酒';

  @override
  String get drinkMakgeolli => '马格利';

  @override
  String get drinkWine => '葡萄酒';

  @override
  String get drinkWhisky => '洋酒';

  @override
  String get drinkSake => '日本清酒';

  @override
  String get drinkCocktail => '鸡尾酒';

  @override
  String get reportNoSolo => '不适合一个人';

  @override
  String get reportClosed => '已关门';

  @override
  String get reportMoved => '已搬迁';

  @override
  String get reportOther => '其他';

  @override
  String get shareNever => '不会请顾客拼桌';

  @override
  String get shareBusyHours => '仅高峰时段可能拼桌';

  @override
  String get shareSometimes => '可能请顾客拼桌';

  @override
  String get rateTwoDown => '不会再去';

  @override
  String get rateOneDown => '饿了又没别的选择才会吃';

  @override
  String get rateOneUp => '会成为常客';

  @override
  String get rateTwoUp => '会带朋友来。这种店要一直开下去';

  @override
  String get rateTwoDownShort => '不再去';

  @override
  String get rateOneDownShort => '没得选才去';

  @override
  String get rateOneUpShort => '会常去';

  @override
  String get rateTwoUpShort => '会带朋友来';

  @override
  String get genderF => '女性';

  @override
  String get genderM => '男性';

  @override
  String get age10s => '10 多岁';

  @override
  String get age20s => '20 多岁';

  @override
  String get age30s => '30 多岁';

  @override
  String get age40s => '40 多岁';

  @override
  String get age50s => '50 多岁';

  @override
  String get age60s => '60 岁以上';
}

/// The translations for Chinese, using the Han (Simplified variant) script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans(): super('zh_Hans');

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => '搜索';

  @override
  String get tabRecommend => '为你推荐';

  @override
  String get tabMy => '我的记录';

  @override
  String get tabOwner => '老板';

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
  String get onboardTitle => '只收一个人也自在的店';

  @override
  String get onboardSub => '认证店铺承诺了以下三件事。其他店铺则是看起来适合一个人去的候选。';

  @override
  String get principleSeatTitle => '哪个座位都行';

  @override
  String get principleSeatBody => '只要有空位，一个人也能坐双人桌或四人桌。可能请你拼桌的店铺会提前告知。';

  @override
  String get principleMealTitle => '一人份也不马虎';

  @override
  String get principleMealBody => '接受一人份点餐。小菜会变少的店铺会提前告知。';

  @override
  String get principleRespectTitle => '不用看脸色';

  @override
  String get principleRespectBody => '不会催你，也不会让你换座位。';

  @override
  String get onboardLocation => '允许位置权限后，会推荐附近的店铺；App 打开期间在店铺附近停留超过 10 分钟，就会自动记录为“去过的店”。记录随时可在“我的记录”删除。';

  @override
  String get start => '开始使用';

  @override
  String get roleTitle => '你打算怎么使用？';

  @override
  String get roleCustomer => '以顾客身份开始';

  @override
  String get roleCustomerBody => '无需注册，立即使用。评价和记录不留姓名，只以设备编号保存在服务器，并可在“我的记录”全部删除。';

  @override
  String get roleOwner => '老板登录・注册';

  @override
  String get roleOwnerBody => '用营业执照登记店铺，并购买赞助展示。';

  @override
  String get ownerLoginTitle => '老板登录';

  @override
  String get ownerSignupTitle => '老板注册';

  @override
  String get email => '邮箱';

  @override
  String get password => '密码';

  @override
  String get passwordHint => '至少 8 个字符';

  @override
  String get ownerName => '姓名或店名';

  @override
  String get phone => '联系电话';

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
    return '无法登录：$error';
  }

  @override
  String get ownerTerms => '注册即表示你同意我们向韩国国税厅查询你的营业信息。';

  @override
  String get ownerHomeTitle => '老板';

  @override
  String get howItWorks => '登记店铺（免费）→ 自动核验营业执照 → 通过后会以“一人食认证”店铺显示在地图上。';

  @override
  String get myStores => '我的店铺';

  @override
  String get noStores => '还没有登记的店铺。只要上传营业执照照片，几分钟内就会出现在地图上。';

  @override
  String get registerStore => '登记店铺';

  @override
  String get free => '免费';

  @override
  String get sponsorBuy => '购买赞助展示';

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
  String get orderPending => '未付款';

  @override
  String get orderFailed => '失败';

  @override
  String get deleteAccount => '注销账号';

  @override
  String get deleteAccountBody => '邮箱、密码、姓名、电话、登记申请（含营业执照和菜单照片）及广告申请内容会立即删除，且无法恢复。已通过并上线地图的店铺会保留，但与此账号的关联将解除。付款记录会按法律规定的期限保存。';

  @override
  String get deleteAccountDone => '账号已注销。';

  @override
  String get deleteAccountFailed => '无法删除，请稍后再试。';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfUse => '用户协议';

  @override
  String get support => '联系我们';

  @override
  String get signOut => '退出登录';

  @override
  String get adInquiry => '优惠券・Instagram 广告咨询';

  @override
  String loggedInAs(String email) {
    return '已用 $email 登录';
  }

  @override
  String get payTitle => '购买赞助展示';

  @override
  String get chooseStore => '哪家店？';

  @override
  String get chooseProduct => '套餐';

  @override
  String get duration => '期限';

  @override
  String monthsN(int n) {
    return '$n 个月';
  }

  @override
  String perMonth(String price) {
    return '每月 $price';
  }

  @override
  String total(String amount) {
    return '支付金额 $amount';
  }

  @override
  String get payNow => '支付';

  @override
  String get payOpening => '已在浏览器打开支付页面。支付完成后请回到这里。';

  @override
  String get payWaiting => '正在确认支付…';

  @override
  String get payDone => '支付完成，赞助展示即将开始。';

  @override
  String payFailed(String reason) {
    return '支付失败：$reason';
  }

  @override
  String get payNeedStore => '请先登记店铺并通过审核。';

  @override
  String get payTestNote => '当前为测试支付模式（不会实际扣款）。';

  @override
  String get priceOnRequest => '咨询后报价';

  @override
  String get sponsorExplain => '赞助店铺会优先出现在搜索和推荐中，并始终标注“赞助”。不会混入顾客评价排名。';

  @override
  String get searchHint => '按店名、菜品、地区或车站搜索';

  @override
  String get placesHeader => '地点';

  @override
  String get storesHeader => '店铺';

  @override
  String get noStoresYet => '暂时还没有符合条件的店铺';

  @override
  String searchNothing(String q) {
    return '没有找到“$q”的结果';
  }

  @override
  String get filterHonbap => '一人食';

  @override
  String get filterHonsul => '一人饮';

  @override
  String get reset => '重置';

  @override
  String get registerMyStore => '登记我的店';

  @override
  String get sponsored => '赞助';

  @override
  String get visitedBefore => '去过的店';

  @override
  String menuMatch(String menu) {
    return '菜单：$menu';
  }

  @override
  String get mapNeedsKey => '填入 Naver 地图 Client ID 后，这里就会显示地图。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => '一人食承诺';

  @override
  String get soloMenu => '一人份菜单';

  @override
  String get approx => '约';

  @override
  String get estimateNote => '标有“约”的价格是总部或店铺确认前的估计值，可能与实际价格不同。';

  @override
  String get ourRatings => '顾客评价';

  @override
  String get naverReviews => '查看 Naver 评论';

  @override
  String get directions => '导航';

  @override
  String get didYouVisit => '去过了吗？';

  @override
  String get myRating => '我的评价（点击可修改）';

  @override
  String get markVisited => '记为去过';

  @override
  String get markedVisited => '已记为去过（点击删除）';

  @override
  String get visitedSaved => '已记为去过的店';

  @override
  String get visitedRemoved => '已删除记录';

  @override
  String get reportButton => '这家店不适合一个人或已关门';

  @override
  String get reportWhat => '遇到了什么问题？';

  @override
  String reportDone(String reason, int n) {
    return '已收到反馈（$reason $n 条）。确认后会更新。';
  }

  @override
  String get preCertCandidate => '这家店尚未认证。因为常被以“一人食・一人饮”搜索到，所以列为候选。如果不符合，请在下方告诉我们。';

  @override
  String get preCertFranchise => '这家店尚未认证，但常有一个人来的顾客，所以一并显示。';

  @override
  String get seat => '座位';

  @override
  String get seatPromise => '哪个座位都能坐';

  @override
  String get meal => '餐食';

  @override
  String get mealPromise => '一人份也好好上菜';

  @override
  String get sameForSolo => '一人点餐也一样上菜';

  @override
  String get service => '服务';

  @override
  String get servicePromise => '不让你看脸色';

  @override
  String get headsUp => '提前告知：{note}';

  @override
  String get noRatingsYet => '暂无评价';

  @override
  String ratingLine(String avg, int n) {
    return '$avg 分 · $n 条评价';
  }

  @override
  String howWasIt(String name) {
    return '$name 怎么样？';
  }

  @override
  String get tapOnce => '只需点一下。首次评价得 100p。';

  @override
  String get later => '稍后';

  @override
  String get recTitle => '今天想去哪儿一个人吃？';

  @override
  String get recSub => '综合当前位置 3 公里内的常吃价位、距离、评价和去过的店来推荐。';

  @override
  String get surpriseButton => '不知道吃什么';

  @override
  String get byScore => '按分数排序';

  @override
  String get all => '全部';

  @override
  String recError(String error) {
    return '无法加载推荐：$error';
  }

  @override
  String get recEmpty => '附近还没有登记的店铺';

  @override
  String get profileTitle => '也看看和我相似的人去过的店（选填）';

  @override
  String get similarTooltip => '和我相似的人推荐';

  @override
  String soloMenuPrice(String price) {
    return '一人份菜单 约 $price';
  }

  @override
  String get myTitle => '我的一人食记录';

  @override
  String get points => '积分';

  @override
  String get ratings => '评价';

  @override
  String get visits => '去过';

  @override
  String get badge => '徽章';

  @override
  String get notYet => '暂无';

  @override
  String get pointsNote => '每家店首次评价得 100p，评价满 5・20・50 家可获得徽章和奖励。';

  @override
  String get favorites => '我的常去地图（👍 以上）';

  @override
  String get favoritesEmpty => '还没有。给去过的店点 👍，就会累积在这里。';

  @override
  String get notAgain => '不会再去的店';

  @override
  String get visitsHeader => '去过的店（GPS 自动记录）';

  @override
  String get visitsNote => 'App 打开期间会记录为最近的店铺。记错了请点 ✕ 删除，删除的记录也会从服务器移除。';

  @override
  String get auto => '自动';

  @override
  String get manual => '手动';

  @override
  String get areYouOwner => '你是老板吗？';

  @override
  String get ownerArea => '老板专区';

  @override
  String get adRequest => '申请广告';

  @override
  String get registerTitle => '登记我的店';

  @override
  String get myRegistrations => '我的申请';

  @override
  String get promise3 => '一人食三项承诺';

  @override
  String get promise3Body => '① 任何座位都欢迎一个人 ② 一人份也不马虎（有不同之处会提前告知） ③ 不让顾客看脸色';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '联系电话（选填）';

  @override
  String get kind => '类型';

  @override
  String get cuisinesMulti => '菜系（可多选）';

  @override
  String get drinksMulti => '酒类（可多选）';

  @override
  String get seatQuestion => '座位 — 客满时可能请顾客拼桌吗？';

  @override
  String get shareNoteHint => '什么时候、哪些座位（例：工作日午餐的四人桌）';

  @override
  String get soloNoteHint => '一人点餐时有什么不同（例：小菜 4 样 → 3 样）。没有就留空';

  @override
  String get bizDocRequired => '营业执照照片（必填）';

  @override
  String get bizDocNote => '照片会上传到服务器，由服务器自动读取营业登记号、商号和负责人，并与韩国国税厅的登记信息核对后通过审核。照片不公开保存，只用于核验，注销账号时也会一并删除。';

  @override
  String get bizDocUpload => '上传营业执照';

  @override
  String get menuPhotosOptional => '菜单照片（选填，可多张）';

  @override
  String get menuPhotosNote => '会读取菜名和价格，用于“一人份菜单”介绍和推荐。';

  @override
  String get submitRegister => '提交申请';

  @override
  String get registering => '上传中…';

  @override
  String get registerFree => '登记免费。当顾客评价积累到一定数量后，可能会开始收费，届时会提前通知你。';

  @override
  String get needNameAndDoc => '店名和营业执照照片为必填项';

  @override
  String get accepted => '已受理';

  @override
  String get acceptedBody => '核验营业执照后，通常几分钟内就会出现在地图上。结果可在下方“我的申请”查看。';

  @override
  String registerFailed(String error) {
    return '申请失败：$error';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get fromGallery => '从相册选择';

  @override
  String get regApproved => '已通过 · 已上线地图';

  @override
  String regRejected(String reason) {
    return '未通过 · $reason';
  }

  @override
  String get regError => '审核中（出错，正在重试）';

  @override
  String get regPending => '审核中 · 通常几分钟内完成';

  @override
  String get adTitle => '申请广告';

  @override
  String get adWhich => '想要哪种广告？';

  @override
  String get adPlanTopLocal => '商圈联合置顶';

  @override
  String get adPlanTopLocalDesc => '同一商圈的 5～10 家店轮流出现在“吃什么？”和搜索结果最上方。最便宜。';

  @override
  String get adPlanTopSolo => '独家置顶';

  @override
  String get adPlanTopSoloDesc => '只有你的店以“赞助”标注出现在搜索和推荐最上方。';

  @override
  String get adPlanCoupon => '优惠券';

  @override
  String get adPlanCouponDesc => '在店铺页面放上优惠券，顾客用评论积分领取。';

  @override
  String get adPlanInsta => 'Instagram 本地广告代投';

  @override
  String get adPlanInstaDesc => '帮你制作并投放“○○区一人食・一人饮好店”的本地定向广告。';

  @override
  String get period => '期限';

  @override
  String get contact => '联系方式（电话或邮箱）';

  @override
  String get noteOptional => '备注（选填）';

  @override
  String get submit => '提交申请';

  @override
  String get sending => '发送中…';

  @override
  String get adNote => '赞助店铺会在结果中标注“赞助”，不会混入顾客评价或认证排名。价格会在联系时说明。';

  @override
  String get adAccepted => '申请已提交';

  @override
  String get adAcceptedBody => '我们会在一天内联系你，确定价格和开始日期，届时也会说明付款方式。';

  @override
  String get adNeedNameContact => '请填写店名和联系方式';

  @override
  String adFailed(String error) {
    return '申请失败：$error';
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
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind候选';
  }

  @override
  String get myLocation => '我的位置';

  @override
  String get locationDenied => '位置权限已关闭，无法使用当前位置。请在设置中允许。';

  @override
  String get locationOff => '定位服务已关闭，请在设置中打开。';

  @override
  String get locationFailed => '无法获取当前位置，请稍后再点一次。';

  @override
  String get openSettings => '打开设置';

  @override
  String get findNearby => '搜索附近店铺';

  @override
  String get noStoresHint => '试试移动地图或减少筛选条件。';

  @override
  String get deleteMyData => '删除我的所有记录';

  @override
  String get deleteMyDataBody => '我的评价、到访记录、积分、性别和年龄段会从服务器全部删除，且无法恢复。';

  @override
  String get deleteMyDataDone => '已删除所有记录。';

  @override
  String get loadFailed => '无法加载，请检查网络连接。';

  @override
  String get ownerSignIn => '老板登录・注册';

  @override
  String get ownerGate => '请登录以登记和管理店铺。登记免费。';

  @override
  String get agreeTerms => '我同意用户协议和隐私政策';

  @override
  String get needAgree => '请同意用户协议和隐私政策。';

  @override
  String get soloMainLegend => '👍 = 适合一个人吃的招牌菜';

  @override
  String get noRatingsHint => '还没有评价。如果去过，请留下第一条评价。';

  @override
  String get navDefault => '默认地图';

  @override
  String get tooMany => '请求过多，请稍后再试。';

  @override
  String get tierCertified => '一人食认证';

  @override
  String get tierPartner => '合作品牌';

  @override
  String get tierFranchise => '一人食 OK';

  @override
  String get tierCandidate => '一人食候选';

  @override
  String get kindHonbap => '一人食';

  @override
  String get kindHonsul => '一人饮';

  @override
  String get kindBoth => '一人食饮';

  @override
  String get cuisineKorean => '韩餐';

  @override
  String get cuisineChinese => '中餐';

  @override
  String get cuisineJapanese => '日料';

  @override
  String get cuisineWestern => '西餐';

  @override
  String get cuisineSnack => '韩式小吃';

  @override
  String get cuisineMeat => '烤肉・烧烤';

  @override
  String get cuisineChicken => '炸鸡';

  @override
  String get cuisineBurgerPizza => '汉堡・披萨';

  @override
  String get cuisineAsian => '亚洲菜';

  @override
  String get cuisineCafe => '咖啡・甜点';

  @override
  String get cuisineBar => '酒吧';

  @override
  String get drinkSoju => '烧酒';

  @override
  String get drinkBeer => '啤酒';

  @override
  String get drinkMakgeolli => '马格利';

  @override
  String get drinkWine => '葡萄酒';

  @override
  String get drinkWhisky => '洋酒';

  @override
  String get drinkSake => '日本清酒';

  @override
  String get drinkCocktail => '鸡尾酒';

  @override
  String get reportNoSolo => '不适合一个人';

  @override
  String get reportClosed => '已关门';

  @override
  String get reportMoved => '已搬迁';

  @override
  String get reportOther => '其他';

  @override
  String get shareNever => '不会请顾客拼桌';

  @override
  String get shareBusyHours => '仅高峰时段可能拼桌';

  @override
  String get shareSometimes => '可能请顾客拼桌';

  @override
  String get rateTwoDown => '不会再去';

  @override
  String get rateOneDown => '饿了又没别的选择才会吃';

  @override
  String get rateOneUp => '会成为常客';

  @override
  String get rateTwoUp => '会带朋友来。这种店要一直开下去';

  @override
  String get rateTwoDownShort => '不再去';

  @override
  String get rateOneDownShort => '没得选才去';

  @override
  String get rateOneUpShort => '会常去';

  @override
  String get rateTwoUpShort => '会带朋友来';

  @override
  String get genderF => '女性';

  @override
  String get genderM => '男性';

  @override
  String get age10s => '10 多岁';

  @override
  String get age20s => '20 多岁';

  @override
  String get age30s => '30 多岁';

  @override
  String get age40s => '40 多岁';

  @override
  String get age50s => '50 多岁';

  @override
  String get age60s => '60 岁以上';
}

/// The translations for Chinese, using the Han (Traditional variant) script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant(): super('zh_Hant');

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
  String get tabOwner => '老闆';

  @override
  String get language => '語言';

  @override
  String get langSystem => '依裝置設定';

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
  String get onboardTitle => '只收一個人也自在的店';

  @override
  String get onboardSub => '認證店家承諾了以下三件事。其他店家則是看起來適合一個人去的候補。';

  @override
  String get principleSeatTitle => '哪個座位都行';

  @override
  String get principleSeatBody => '只要有空位，一個人也能坐雙人桌或四人桌。可能請你併桌的店家會事先告知。';

  @override
  String get principleMealTitle => '一人份也不馬虎';

  @override
  String get principleMealBody => '接受一人份點餐。小菜會變少的店家會事先告知。';

  @override
  String get principleRespectTitle => '不必看臉色';

  @override
  String get principleRespectBody => '不會催你，也不會要你換位子。';

  @override
  String get onboardLocation => '允許位置權限後，會推薦附近的店家；App 開啟期間在店家附近停留超過 10 分鐘，就會自動記錄為「去過的店」。紀錄隨時可在「我的紀錄」刪除。';

  @override
  String get start => '開始使用';

  @override
  String get roleTitle => '你打算怎麼使用？';

  @override
  String get roleCustomer => '以顧客身分開始';

  @override
  String get roleCustomerBody => '免註冊立即使用。評價和紀錄不留姓名，只以裝置編號存在伺服器，並可在「我的紀錄」全部刪除。';

  @override
  String get roleOwner => '老闆登入・註冊';

  @override
  String get roleOwnerBody => '用營業登記證登錄店家，並購買贊助曝光。';

  @override
  String get ownerLoginTitle => '老闆登入';

  @override
  String get ownerSignupTitle => '老闆註冊';

  @override
  String get email => '電子郵件';

  @override
  String get password => '密碼';

  @override
  String get passwordHint => '至少 8 個字元';

  @override
  String get ownerName => '姓名或店名';

  @override
  String get phone => '聯絡電話';

  @override
  String get signIn => '登入';

  @override
  String get signUp => '註冊';

  @override
  String get switchToSignup => '還沒有帳號 · 註冊';

  @override
  String get switchToLogin => '已經有帳號 · 登入';

  @override
  String get loginFailed => '電子郵件或密碼不正確';

  @override
  String get emailExists => '這個電子郵件已經註冊過了';

  @override
  String authFailed(String error) {
    return '無法登入：$error';
  }

  @override
  String get ownerTerms => '註冊即表示你同意我們向韓國國稅廳查詢你的營業資料。';

  @override
  String get ownerHomeTitle => '老闆';

  @override
  String get howItWorks => '登錄店家（免費）→ 自動確認營業登記證 → 核准後會以「一人食認證」店家顯示在地圖上。';

  @override
  String get myStores => '我的店家';

  @override
  String get noStores => '還沒有登錄的店家。只要上傳營業登記證照片，幾分鐘內就會出現在地圖上。';

  @override
  String get registerStore => '登錄店家';

  @override
  String get free => '免費';

  @override
  String get sponsorBuy => '購買贊助曝光';

  @override
  String sponsoredUntil(String date) {
    return '贊助曝光至 $date';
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
  String get orderPending => '未付款';

  @override
  String get orderFailed => '失敗';

  @override
  String get deleteAccount => '刪除帳號';

  @override
  String get deleteAccountBody => '電子郵件、密碼、姓名、電話、登錄申請（含營業登記證與菜單照片）及廣告申請內容會立即刪除，且無法復原。已核准並上架地圖的店家會保留，但與此帳號的連結將解除。付款紀錄會依法律規定的期間保存。';

  @override
  String get deleteAccountDone => '帳號已刪除。';

  @override
  String get deleteAccountFailed => '無法刪除，請稍後再試。';

  @override
  String get privacyPolicy => '隱私權政策';

  @override
  String get termsOfUse => '使用條款';

  @override
  String get support => '聯絡我們';

  @override
  String get signOut => '登出';

  @override
  String get adInquiry => '優惠券・Instagram 廣告諮詢';

  @override
  String loggedInAs(String email) {
    return '已用 $email 登入';
  }

  @override
  String get payTitle => '購買贊助曝光';

  @override
  String get chooseStore => '哪家店？';

  @override
  String get chooseProduct => '方案';

  @override
  String get duration => '期間';

  @override
  String monthsN(int n) {
    return '$n 個月';
  }

  @override
  String perMonth(String price) {
    return '每月 $price';
  }

  @override
  String total(String amount) {
    return '付款金額 $amount';
  }

  @override
  String get payNow => '付款';

  @override
  String get payOpening => '已在瀏覽器開啟付款頁面。付款完成後請回到這裡。';

  @override
  String get payWaiting => '確認付款中…';

  @override
  String get payDone => '付款完成，贊助曝光即將開始。';

  @override
  String payFailed(String reason) {
    return '付款失敗：$reason';
  }

  @override
  String get payNeedStore => '請先登錄店家並通過核准。';

  @override
  String get payTestNote => '目前為測試付款模式（不會實際扣款）。';

  @override
  String get priceOnRequest => '洽詢後報價';

  @override
  String get sponsorExplain => '贊助店家會優先出現在搜尋與推薦中，並一律標示「贊助」。不會混入顧客評價排名。';

  @override
  String get searchHint => '用店名、菜單、地區或車站搜尋';

  @override
  String get placesHeader => '地點';

  @override
  String get storesHeader => '店家';

  @override
  String get noStoresYet => '目前還沒有符合條件的店家';

  @override
  String searchNothing(String q) {
    return '找不到「$q」的結果';
  }

  @override
  String get filterHonbap => '一人食';

  @override
  String get filterHonsul => '一人飲';

  @override
  String get reset => '重設';

  @override
  String get registerMyStore => '登錄我的店';

  @override
  String get sponsored => '贊助';

  @override
  String get visitedBefore => '去過的店';

  @override
  String menuMatch(String menu) {
    return '菜單：$menu';
  }

  @override
  String get mapNeedsKey => '輸入 Naver 地圖 Client ID 後，這裡就會顯示地圖。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => '一人食承諾';

  @override
  String get soloMenu => '一人份菜單';

  @override
  String get approx => '約';

  @override
  String get estimateNote => '標有「約」的價格是總部或店家確認前的估計值，可能與實際價格不同。';

  @override
  String get ourRatings => '顧客評價';

  @override
  String get naverReviews => '查看 Naver 評論';

  @override
  String get directions => '路線';

  @override
  String get didYouVisit => '去過了嗎？';

  @override
  String get myRating => '我的評價（點一下可更改）';

  @override
  String get markVisited => '記錄為去過';

  @override
  String get markedVisited => '已記錄為去過（點一下刪除）';

  @override
  String get visitedSaved => '已記錄為去過的店';

  @override
  String get visitedRemoved => '已刪除紀錄';

  @override
  String get reportButton => '這家店不適合一個人或已歇業';

  @override
  String get reportWhat => '遇到什麼問題？';

  @override
  String reportDone(String reason, int n) {
    return '已收到回報（$reason $n 件）。確認後會更新。';
  }

  @override
  String get preCertCandidate => '這家店尚未認證。因為常被以「一人食・一人飲」搜尋到，所以列為候補。若不符合，請在下方告訴我們。';

  @override
  String get preCertFranchise => '這家店尚未認證，但常有一個人來的客人，所以一併顯示。';

  @override
  String get seat => '座位';

  @override
  String get seatPromise => '哪個座位都能坐';

  @override
  String get meal => '餐點';

  @override
  String get mealPromise => '一人份也好好上菜';

  @override
  String get sameForSolo => '一人點餐也一樣上菜';

  @override
  String get service => '服務';

  @override
  String get servicePromise => '不讓你看臉色';

  @override
  String get headsUp => '事先告知：{note}';

  @override
  String get noRatingsYet => '尚無評價';

  @override
  String ratingLine(String avg, int n) {
    return '$avg 分 · $n 則評價';
  }

  @override
  String howWasIt(String name) {
    return '$name 怎麼樣？';
  }

  @override
  String get tapOnce => '只要點一下。第一次評價得 100p。';

  @override
  String get later => '稍後';

  @override
  String get recTitle => '今天想去哪裡一個人吃？';

  @override
  String get recSub => '綜合目前位置 3 公里內的常吃價位、距離、評價和去過的店來推薦。';

  @override
  String get surpriseButton => '不知道要吃什麼';

  @override
  String get byScore => '依分數排序';

  @override
  String get all => '全部';

  @override
  String recError(String error) {
    return '無法載入推薦：$error';
  }

  @override
  String get recEmpty => '附近還沒有登錄的店家';

  @override
  String get profileTitle => '也看看跟我相似的人去過的店（選填）';

  @override
  String get similarTooltip => '跟我相似的人推薦';

  @override
  String soloMenuPrice(String price) {
    return '一人份菜單 約 $price';
  }

  @override
  String get myTitle => '我的一人食紀錄';

  @override
  String get points => '點數';

  @override
  String get ratings => '評價';

  @override
  String get visits => '去過';

  @override
  String get badge => '徽章';

  @override
  String get notYet => '尚無';

  @override
  String get pointsNote => '每家店第一次評價得 100p，評價滿 5・20・50 家可獲得徽章和獎勵。';

  @override
  String get favorites => '我的常客地圖（👍 以上）';

  @override
  String get favoritesEmpty => '還沒有。為去過的店按 👍，就會累積在這裡。';

  @override
  String get notAgain => '不會再去的店';

  @override
  String get visitsHeader => '去過的店（GPS 自動記錄）';

  @override
  String get visitsNote => 'App 開啟期間會記錄為最近的店家。記錯了請按 ✕ 刪除，刪除的紀錄也會從伺服器移除。';

  @override
  String get auto => '自動';

  @override
  String get manual => '手動';

  @override
  String get areYouOwner => '你是老闆嗎？';

  @override
  String get ownerArea => '老闆專區';

  @override
  String get adRequest => '申請廣告';

  @override
  String get registerTitle => '登錄我的店';

  @override
  String get myRegistrations => '我的申請';

  @override
  String get promise3 => '一人食三項承諾';

  @override
  String get promise3Body => '① 任何座位都歡迎一個人 ② 一人份也不馬虎（有不同之處會事先告知） ③ 不讓客人看臉色';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '聯絡電話（選填）';

  @override
  String get kind => '類型';

  @override
  String get cuisinesMulti => '料理類別（可複選）';

  @override
  String get drinksMulti => '酒類（可複選）';

  @override
  String get seatQuestion => '座位 — 客滿時可能請客人併桌嗎？';

  @override
  String get shareNoteHint => '什麼時候、哪些座位（例：平日午餐的四人桌）';

  @override
  String get soloNoteHint => '一人點餐時有什麼不同（例：小菜 4 樣 → 3 樣）。沒有就留空';

  @override
  String get bizDocRequired => '營業登記證照片（必填）';

  @override
  String get bizDocNote => '照片會上傳到伺服器，由伺服器自動讀取統一編號、商號與負責人，並與韓國國稅廳的登記資料比對後核准。照片不公開保存，只用於確認，刪除帳號時也會一併刪除。';

  @override
  String get bizDocUpload => '上傳營業登記證';

  @override
  String get menuPhotosOptional => '菜單照片（選填，可多張）';

  @override
  String get menuPhotosNote => '會讀取菜名和價格，用於「一人份菜單」介紹與推薦。';

  @override
  String get submitRegister => '送出申請';

  @override
  String get registering => '上傳中…';

  @override
  String get registerFree => '登錄免費。當顧客評價累積到一定數量後，可能會開始收取費用，屆時會事先通知你。';

  @override
  String get needNameAndDoc => '店名和營業登記證照片為必填';

  @override
  String get accepted => '已收到';

  @override
  String get acceptedBody => '確認營業登記證後，通常幾分鐘內就會出現在地圖上。結果可在下方「我的申請」查看。';

  @override
  String registerFailed(String error) {
    return '申請失敗：$error';
  }

  @override
  String get takePhoto => '拍照';

  @override
  String get fromGallery => '從相簿選擇';

  @override
  String get regApproved => '已核准 · 已上架地圖';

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
  String get adWhich => '想要哪種廣告？';

  @override
  String get adPlanTopLocal => '商圈共同置頂';

  @override
  String get adPlanTopLocalDesc => '同一商圈的 5～10 家店輪流出現在「吃什麼？」和搜尋結果最上方。最便宜。';

  @override
  String get adPlanTopSolo => '單獨置頂';

  @override
  String get adPlanTopSoloDesc => '只有你的店以「贊助」標示出現在搜尋與推薦最上方。';

  @override
  String get adPlanCoupon => '折價券';

  @override
  String get adPlanCouponDesc => '在店家頁面放上折價券，顧客用評論點數兌換。';

  @override
  String get adPlanInsta => 'Instagram 在地廣告代操';

  @override
  String get adPlanInstaDesc => '幫你製作並投放「○○區一人食・一人飲好店」的在地目標廣告。';

  @override
  String get period => '期間';

  @override
  String get contact => '聯絡方式（電話或電子郵件）';

  @override
  String get noteOptional => '備註（選填）';

  @override
  String get submit => '送出申請';

  @override
  String get sending => '傳送中…';

  @override
  String get adNote => '贊助店家會在結果中標示「贊助」，不會混入顧客評價或認證排名。價格會在聯絡時說明。';

  @override
  String get adAccepted => '已送出申請';

  @override
  String get adAcceptedBody => '我們會在一天內與你聯絡，確定價格與開始日期，屆時也會說明付款方式。';

  @override
  String get adNeedNameContact => '請填寫店名和聯絡方式';

  @override
  String adFailed(String error) {
    return '申請失敗：$error';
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
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind候補';
  }

  @override
  String get myLocation => '我的位置';

  @override
  String get locationDenied => '位置權限已關閉，無法使用目前位置。請到設定中允許。';

  @override
  String get locationOff => '定位服務已關閉，請到設定中開啟。';

  @override
  String get locationFailed => '找不到目前位置，請稍後再點一次。';

  @override
  String get openSettings => '開啟設定';

  @override
  String get findNearby => '搜尋附近店家';

  @override
  String get noStoresHint => '試著移動地圖或減少篩選條件。';

  @override
  String get deleteMyData => '刪除我的所有紀錄';

  @override
  String get deleteMyDataBody => '我的評價、造訪紀錄、點數、性別和年齡層會從伺服器全部刪除，且無法復原。';

  @override
  String get deleteMyDataDone => '已刪除所有紀錄。';

  @override
  String get loadFailed => '無法載入，請檢查網路連線。';

  @override
  String get ownerSignIn => '老闆登入・註冊';

  @override
  String get ownerGate => '請登入以登錄和管理店家。登錄免費。';

  @override
  String get agreeTerms => '我同意使用條款和隱私權政策';

  @override
  String get needAgree => '請同意使用條款和隱私權政策。';

  @override
  String get soloMainLegend => '👍 = 適合一個人吃的招牌菜';

  @override
  String get noRatingsHint => '還沒有評價。如果去過，請留下第一則評價。';

  @override
  String get navDefault => '預設地圖';

  @override
  String get tooMany => '請求太多了，請稍後再試。';

  @override
  String get tierCertified => '一人食認證';

  @override
  String get tierPartner => '合作品牌';

  @override
  String get tierFranchise => '一人食 OK';

  @override
  String get tierCandidate => '一人食候補';

  @override
  String get kindHonbap => '一人食';

  @override
  String get kindHonsul => '一人飲';

  @override
  String get kindBoth => '一人食飲';

  @override
  String get cuisineKorean => '韓式';

  @override
  String get cuisineChinese => '中式';

  @override
  String get cuisineJapanese => '日式';

  @override
  String get cuisineWestern => '西式';

  @override
  String get cuisineSnack => '韓式小吃';

  @override
  String get cuisineMeat => '烤肉・燒烤';

  @override
  String get cuisineChicken => '炸雞';

  @override
  String get cuisineBurgerPizza => '漢堡・披薩';

  @override
  String get cuisineAsian => '亞洲料理';

  @override
  String get cuisineCafe => '咖啡・甜點';

  @override
  String get cuisineBar => '酒吧';

  @override
  String get drinkSoju => '燒酒';

  @override
  String get drinkBeer => '啤酒';

  @override
  String get drinkMakgeolli => '馬格利';

  @override
  String get drinkWine => '葡萄酒';

  @override
  String get drinkWhisky => '洋酒';

  @override
  String get drinkSake => '日本清酒';

  @override
  String get drinkCocktail => '調酒';

  @override
  String get reportNoSolo => '不適合一個人';

  @override
  String get reportClosed => '已歇業';

  @override
  String get reportMoved => '已搬遷';

  @override
  String get reportOther => '其他';

  @override
  String get shareNever => '不會請客人併桌';

  @override
  String get shareBusyHours => '僅尖峰時段可能併桌';

  @override
  String get shareSometimes => '可能請客人併桌';

  @override
  String get rateTwoDown => '不會再去';

  @override
  String get rateOneDown => '肚子餓又沒別的選擇才會吃';

  @override
  String get rateOneUp => '會成為常客';

  @override
  String get rateTwoUp => '會帶朋友來。這種店要一直開下去';

  @override
  String get rateTwoDownShort => '不再去';

  @override
  String get rateOneDownShort => '沒得選才去';

  @override
  String get rateOneUpShort => '會常去';

  @override
  String get rateTwoUpShort => '會帶朋友來';

  @override
  String get genderF => '女性';

  @override
  String get genderM => '男性';

  @override
  String get age10s => '10 多歲';

  @override
  String get age20s => '20 多歲';

  @override
  String get age30s => '30 多歲';

  @override
  String get age40s => '40 多歲';

  @override
  String get age50s => '50 多歲';

  @override
  String get age60s => '60 歲以上';
}
