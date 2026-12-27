// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => '探す';

  @override
  String get tabRecommend => 'おすすめ';

  @override
  String get tabMy => 'マイ記録';

  @override
  String get tabOwner => 'オーナー';

  @override
  String get language => '言語';

  @override
  String get langSystem => '端末の設定';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'キャンセル';

  @override
  String get confirm => 'OK';

  @override
  String get close => '閉じる';

  @override
  String get retry => '再試行';

  @override
  String get onboardTitle => 'おひとり様でも気軽に入れるお店だけ';

  @override
  String get onboardSub => '認証店はこの3つを約束しています。それ以外は、おひとり様でも入りやすそうな候補のお店です。';

  @override
  String get principleSeatTitle => 'どの席でもOK';

  @override
  String get principleSeatBody =>
      '空いていれば、おひとり様でも2人席・4人席に座れます。相席をお願いすることがあるお店は事前にお知らせします。';

  @override
  String get principleMealTitle => '1人前もきちんと';

  @override
  String get principleMealBody => '1人前の注文を受け付けます。おかずが減るお店は事前にお知らせします。';

  @override
  String get principleRespectTitle => '気兼ねなく';

  @override
  String get principleRespectBody => '急かしたり、席の移動を頼んだりしません。';

  @override
  String get onboardLocation =>
      '位置情報を許可すると近くのお店をおすすめします。アプリを開いている間、お店の近くに10分以上いると「行った店」として自動で記録します。記録はマイ記録からいつでも削除できます。';

  @override
  String get start => 'はじめる';

  @override
  String get roleTitle => 'どのように使いますか？';

  @override
  String get roleCustomer => 'お客さんとして使う';

  @override
  String get roleCustomerBody =>
      '登録は不要です。評価や記録は匿名の端末IDでサーバーに保存され、マイ記録からすべて削除できます。';

  @override
  String get roleOwner => 'オーナーのログイン';

  @override
  String get roleOwnerBody => '事業者登録証でお店を登録し、メニューとQRコードを管理できます。';

  @override
  String get ownerLoginTitle => 'オーナーのログイン';

  @override
  String get ownerSignupTitle => 'オーナーの新規登録';

  @override
  String get email => 'メールアドレス';

  @override
  String get password => 'パスワード';

  @override
  String get passwordHint => '8文字以上';

  @override
  String get ownerName => '氏名または店名';

  @override
  String get phone => '電話番号';

  @override
  String get signIn => 'ログイン';

  @override
  String get signUp => '登録する';

  @override
  String get switchToSignup => 'アカウントがない方 · 新規登録';

  @override
  String get switchToLogin => 'アカウントをお持ちの方 · ログイン';

  @override
  String get loginFailed => 'メールアドレスまたはパスワードが正しくありません';

  @override
  String get emailExists => 'このメールアドレスはすでに登録されています';

  @override
  String authFailed(String error) {
    return 'ログインできませんでした: $error';
  }

  @override
  String get ownerTerms => '登録すると、事業者情報を国税庁で照会することに同意したものとみなされます。';

  @override
  String get ownerHomeTitle => 'オーナー';

  @override
  String get howItWorks =>
      'お店を登録（無料）→ 事業者登録証を自動で確認 → 承認されると地図に「おひとり様認証」のお店として表示されます。';

  @override
  String get myStores => 'マイ店舗';

  @override
  String get noStores => 'まだ登録されたお店がありません。事業者登録証の写真をアップロードするだけで、数分で地図に掲載されます。';

  @override
  String get registerStore => 'お店を登録';

  @override
  String get free => '無料';

  @override
  String get sponsorBuy => 'スポンサー枠を購入';

  @override
  String sponsoredUntil(String date) {
    return 'スポンサー掲載 〜$date';
  }

  @override
  String get notSponsored => 'スポンサーなし';

  @override
  String get registrationsHeader => '登録申請';

  @override
  String get ordersHeader => '支払い履歴';

  @override
  String get orderPaid => '支払い済み';

  @override
  String get orderPending => '未払い';

  @override
  String get orderFailed => '失敗';

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountBody =>
      'メールアドレス・パスワード・氏名・電話番号、登録申請（事業者登録証・メニューの写真を含む）、広告申請の内容がすぐに削除され、元に戻せません。承認済みで地図に掲載されたお店は残りますが、このアカウントとの連携は解除されます。支払い履歴は法律で定められた期間保管されます。';

  @override
  String get deleteAccountDone => 'アカウントを削除しました。';

  @override
  String get deleteAccountFailed => '削除できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsOfUse => '利用規約';

  @override
  String get support => 'お問い合わせ';

  @override
  String get signOut => 'ログアウト';

  @override
  String get adInquiry => 'クーポン・Instagram広告のご相談';

  @override
  String loggedInAs(String email) {
    return '$email でログイン中';
  }

  @override
  String get payTitle => 'スポンサー枠';

  @override
  String get chooseStore => 'どのお店？';

  @override
  String get chooseProduct => 'プラン';

  @override
  String get duration => '期間';

  @override
  String monthsN(int n) {
    return '$nか月';
  }

  @override
  String perMonth(String price) {
    return '月 $price';
  }

  @override
  String total(String amount) {
    return '合計 $amount';
  }

  @override
  String get payNow => '支払う';

  @override
  String get payOpening => 'ブラウザで支払いページを開きました。完了したらこちらに戻ってください。';

  @override
  String get payWaiting => '支払いを確認中…';

  @override
  String get payDone => '支払いが完了しました。スポンサー掲載が始まります。';

  @override
  String payFailed(String reason) {
    return '支払いに失敗しました: $reason';
  }

  @override
  String get payNeedStore => '先にお店を登録して承認を受けてください。';

  @override
  String get payTestNote => 'テスト決済モードです（実際の請求はありません）。';

  @override
  String get priceOnRequest => '要相談';

  @override
  String get sponsorExplain =>
      'スポンサー店は検索とおすすめで上位に表示され、必ず「スポンサー」と表示されます。お客さんの評価順位とは混ぜません。';

  @override
  String get searchHint => '店名・メニュー・地域・駅名で探す';

  @override
  String get placesHeader => '場所';

  @override
  String get storesHeader => 'お店';

  @override
  String get noStoresYet => '条件に合うお店はまだありません';

  @override
  String searchNothing(String q) {
    return '「$q」の検索結果はありません';
  }

  @override
  String get filterHonbap => 'ひとりごはん';

  @override
  String get filterHonsul => 'ひとり飲み';

  @override
  String get reset => 'リセット';

  @override
  String get registerMyStore => '自分のお店を登録';

  @override
  String get sponsored => 'スポンサー';

  @override
  String get visitedBefore => '行ったことあり';

  @override
  String menuMatch(String menu) {
    return 'メニュー: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Naver Map の Client ID を入れると、ここに地図が表示されます。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'おひとり様の約束';

  @override
  String get soloMenu => '1人用メニュー';

  @override
  String get approx => '約';

  @override
  String get estimateNote => '「約」が付いた価格は、お店が確認する前の推定値です。実際の価格と異なる場合があります。';

  @override
  String get ourRatings => 'お客さんの評価';

  @override
  String get naverReviews => 'Naverのレビュー';

  @override
  String get directions => '経路';

  @override
  String get didYouVisit => '行ってみましたか？';

  @override
  String get myRating => '自分の評価（タップで変更）';

  @override
  String get markVisited => '行った店に記録';

  @override
  String get markedVisited => '行った店に記録済み（タップで削除）';

  @override
  String get visitedSaved => '行った店に記録しました';

  @override
  String get visitedRemoved => '記録を削除しました';

  @override
  String get reportButton => 'おひとり様NG、または閉店したお店';

  @override
  String get reportWhat => '何が問題でしたか？';

  @override
  String reportDone(String reason, int n) {
    return '報告を受け付けました（$reason・$n件）。確認して反映します。';
  }

  @override
  String get preCertCandidate =>
      'まだ認証前のお店です。「ひとりごはん」で検索されているため候補として表示しています。違っていたら下からお知らせください。';

  @override
  String get preCertFranchise => 'まだ認証前のお店ですが、おひとり様のお客さんが多いお店です。';

  @override
  String get seat => '席';

  @override
  String get seatPromise => 'どの席にも座れます';

  @override
  String get meal => '料理';

  @override
  String get mealPromise => '1人前もきちんと出します';

  @override
  String get sameForSolo => '1人分の注文も同じように出てきます';

  @override
  String get service => '接客';

  @override
  String get servicePromise => '気兼ねなく過ごせます';

  @override
  String headsUp(Object note) {
    return '事前のお知らせ: $note';
  }

  @override
  String get noRatingsYet => 'まだ評価なし';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · 評価 $n件';
  }

  @override
  String howWasIt(String name) {
    return '$nameはどうでしたか？';
  }

  @override
  String get tapOnce => '1回タップするだけ。初めての評価で100p。';

  @override
  String get later => 'あとで';

  @override
  String get recTitle => '今日はどこでおひとり様ごはん？';

  @override
  String get recSub => '現在地から3km以内で、ふだんの価格帯・距離・評価・行ったことのあるお店をもとに選びました。';

  @override
  String get surpriseButton => 'おまかせ';

  @override
  String get byScore => 'スコア順';

  @override
  String get all => 'すべて';

  @override
  String recError(String error) {
    return 'おすすめを読み込めませんでした: $error';
  }

  @override
  String get recEmpty => '近くにまだ登録されたお店がありません';

  @override
  String get profileTitle => '自分に近い人が行ったお店も見る（任意）';

  @override
  String get similarTooltip => '自分に近い人のおすすめ';

  @override
  String soloMenuPrice(String price) {
    return '1人用メニュー 約$price';
  }

  @override
  String get myTitle => 'マイ記録';

  @override
  String get points => 'ポイント';

  @override
  String get ratings => '評価';

  @override
  String get visits => '行った店';

  @override
  String get badge => 'バッジ';

  @override
  String get notYet => 'まだなし';

  @override
  String get pointsNote => 'お店ごとの初めての評価で100p。評価5・20・50件でバッジとボーナス。';

  @override
  String get favorites => '行きつけ（👍以上）';

  @override
  String get favoritesEmpty => 'まだありません。行ったお店に👍を付けると、ここにたまります。';

  @override
  String get notAgain => 'もう行かない店';

  @override
  String get visitsHeader => '行った店（GPSで自動記録）';

  @override
  String get visitsNote =>
      'アプリを開いている間、いちばん近いお店で記録されます。間違っていたら ✕ で削除してください。サーバーからも削除されます。';

  @override
  String get auto => '自動';

  @override
  String get manual => '手動';

  @override
  String get areYouOwner => 'お店のオーナーですか？';

  @override
  String get ownerArea => 'オーナーページ';

  @override
  String get adRequest => '広告の申し込み';

  @override
  String get registerTitle => '自分のお店を登録';

  @override
  String get myRegistrations => '自分の申請';

  @override
  String get promise3 => 'おひとり様の3つの約束';

  @override
  String get promise3Body =>
      '① どの席でもおひとり様歓迎 ② 1人前もきちんと（変わる点は事前にお知らせ） ③ 気兼ねさせない';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '電話番号（任意）';

  @override
  String get kind => '種類';

  @override
  String get cuisinesMulti => '料理のジャンル（複数選択可）';

  @override
  String get drinksMulti => 'お酒（複数選択可）';

  @override
  String get seatQuestion => '席 — 混雑時におひとり様に相席をお願いすることがありますか？';

  @override
  String get shareNoteHint => 'いつ・どの席か（例: 平日ランチの4人席）';

  @override
  String get soloNoteHint => '1人分の注文で変わる点（例: おかず4品 → 3品）。なければ空欄のままで';

  @override
  String get bizDocRequired => '事業者登録証の写真（必須）';

  @override
  String get bizDocNote =>
      '写真はサーバーにアップロードされ、登録番号・商号・代表者を自動で読み取り、国税庁の登録情報と照合してから承認します。写真は非公開で保管し確認のみに使い、アカウントを削除すると一緒に削除されます。';

  @override
  String get bizDocUpload => '事業者登録証をアップロード';

  @override
  String get menuPhotosOptional => 'メニューの写真（任意・複数可）';

  @override
  String get menuPhotosNote => 'メニュー名と価格を読み取り、「1人用メニュー」の案内とおすすめに使います。';

  @override
  String get submitRegister => '登録を申請';

  @override
  String get registering => 'アップロード中…';

  @override
  String get registerFree =>
      '登録は無料です。お客さんの評価が一定数たまると登録料をご案内することがあり、その際は事前にお知らせします。';

  @override
  String get needNameAndDoc => '店名と事業者登録証の写真は必須です';

  @override
  String get accepted => '受け付けました';

  @override
  String get acceptedBody => '事業者登録証を確認し、通常は数分で地図に掲載されます。結果は下の「自分の申請」で確認できます。';

  @override
  String registerFailed(String error) {
    return '申請できませんでした: $error';
  }

  @override
  String get takePhoto => '撮影する';

  @override
  String get fromGallery => 'アルバムから選ぶ';

  @override
  String get regApproved => '承認済み · 地図に掲載中';

  @override
  String regRejected(String reason) {
    return '却下 · $reason';
  }

  @override
  String get regError => '確認中（エラーのため再試行中）';

  @override
  String get regPending => '確認中 · 通常は数分で完了します';

  @override
  String get adTitle => '広告の申し込み';

  @override
  String get adWhich => 'どの広告をご希望ですか？';

  @override
  String get adPlanTopLocal => 'エリア共同スポンサー枠';

  @override
  String get adPlanTopLocalDesc =>
      '同じエリアの5〜10店舗が「何食べよう？」と検索結果の上位に交代で表示されます。最もお手頃。';

  @override
  String get adPlanTopSolo => '単独スポンサー枠';

  @override
  String get adPlanTopSoloDesc => '自分のお店だけが検索とおすすめの最上位に「スポンサー」表示付きで出ます。';

  @override
  String get adPlanCoupon => '割引クーポン';

  @override
  String get adPlanCouponDesc => 'お店のページにクーポンを掲載し、お客さんがレビューポイントで受け取ります。';

  @override
  String get adPlanInsta => 'Instagram地域広告';

  @override
  String get adPlanInstaDesc => '地域を絞ったInstagram広告を代わりに作成・運用します。';

  @override
  String get period => '期間';

  @override
  String get contact => '連絡先（電話またはメール）';

  @override
  String get noteOptional => 'メッセージ（任意）';

  @override
  String get submit => '申し込む';

  @override
  String get sending => '送信中…';

  @override
  String get adNote =>
      'スポンサー店は「スポンサー」と表示され、お客さんの評価や認証の順位とは混ぜません。料金はご連絡の際にご案内します。';

  @override
  String get adAccepted => '申し込みました';

  @override
  String get adAcceptedBody => '1日以内にご連絡し、料金と開始日を決めます。お支払いはその際にご案内します。';

  @override
  String get adNeedNameContact => '店名と連絡先を入力してください';

  @override
  String adFailed(String error) {
    return '申し込みに失敗しました: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind認証';
  }

  @override
  String badgePartner(String kind) {
    return '提携ブランド · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'おひとり様OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '未確認';
  }

  @override
  String get myLocation => '現在地';

  @override
  String get locationDenied => '位置情報の許可がオフのため、現在地を使えません。設定で許可してください。';

  @override
  String get locationOff => '位置情報サービスがオフです。設定でオンにしてください。';

  @override
  String get locationFailed => '現在地を取得できませんでした。少ししてからもう一度お試しください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get findNearby => '近くのお店を探す';

  @override
  String get noStoresHint => '地図を動かすか、絞り込みを減らしてみてください。';

  @override
  String get deleteMyData => '自分の記録をすべて削除';

  @override
  String get deleteMyDataBody => '評価・訪問記録・ポイント・性別と年代がサーバーからすべて削除され、元に戻せません。';

  @override
  String get deleteMyDataDone => '記録をすべて削除しました。';

  @override
  String get loadFailed => '読み込めませんでした。接続を確認してください。';

  @override
  String get ownerSignIn => 'オーナーのログイン';

  @override
  String get ownerGate => 'お店を登録・管理するにはログインしてください。登録は無料です。';

  @override
  String get agreeTerms => '利用規約とプライバシーポリシーに同意します';

  @override
  String get needAgree => '利用規約とプライバシーポリシーに同意してください。';

  @override
  String get soloMainLegend => '👍 = ひとりで食べやすい看板メニュー';

  @override
  String get noRatingsHint => 'まだ評価がありません。行ったことがあれば、最初の評価をお願いします。';

  @override
  String get navDefault => '標準の地図';

  @override
  String get tooMany => 'リクエストが多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get reachWalk => '徒歩';

  @override
  String reachCar(int n) {
    return '車で$n分';
  }

  @override
  String get reachCarHour => '車で1時間';

  @override
  String etaCar(int n) {
    return '車で約$n分';
  }

  @override
  String etaWalk(int n) {
    return '徒歩で約$n分';
  }

  @override
  String get navTransit => '公共交通・徒歩';

  @override
  String get navCar => '車（ナビ）';

  @override
  String get partnerRequest => '提携を申し込む';

  @override
  String get partnerTitle => '提携の申し込み';

  @override
  String get partnerIntro =>
      '3つの原則を守ると約束したお店には「おひとり様認証」の表示とドア用ステッカーをお渡しします。現在は無料です。必要な書類は事業者登録証の写真1枚だけ。店名と住所は登録証からこちらで確認します。';

  @override
  String get partnerP1 =>
      '席 — おひとり様も空いている席ならどこでも座れます。相席をお願いすることがある場合は事前にお知らせします。';

  @override
  String get partnerP2 => '料理 — 1人前の注文を受け付けます。違いがある場合はメニューとアプリで事前にお知らせします。';

  @override
  String get partnerP3 => '接客 — 気兼ねさせず、急かさず、同じようにおもてなしします。';

  @override
  String get partnerPhone => '電話番号';

  @override
  String get partnerContact => '担当者名';

  @override
  String get partnerNote => 'メッセージ（任意）';

  @override
  String get partnerSubmit => '申し込みを送信';

  @override
  String get partnerNeedAgree => '3つの原則すべてに同意してください。';

  @override
  String partnerDone(String no) {
    return '申し込み番号 $no\n運営チームが確認して承認します。お問い合わせの際はこの番号をお伝えください。';
  }

  @override
  String get partnersHeader => '提携の申し込み';

  @override
  String get partnerPending => '確認中';

  @override
  String get partnerApproved => '承認済み';

  @override
  String partnerRejected(String reason) {
    return '保留: $reason';
  }

  @override
  String get partnerFailed => '申し込みを送信できませんでした。しばらくしてからもう一度お試しください。';

  @override
  String get partnerBizDoc => '事業者登録証';

  @override
  String get partnerBizHint => '文字がはっきり見えるよう正面から撮ってください。';

  @override
  String get partnerNeedDoc => '登録証の写真と電話番号を入力してください。';

  @override
  String get qrLink => 'QRステッカーを連携';

  @override
  String get qrIntro =>
      '貼ったあと、ここでスキャンするとこのお店に連携されます。テーブル用ステッカーは先に番号を選んでください。スキャンするたびに番号が1つずつ上がります。';

  @override
  String get qrDoor => 'ドア';

  @override
  String get qrTable => 'テーブル';

  @override
  String get qrCodeHint => 'ステッカーの6桁コード（カメラが使えないとき）';

  @override
  String get qrLinkManual => 'コードで連携';

  @override
  String get qrNone => '連携したステッカーはまだありません。';

  @override
  String get qrFail => '連携できませんでした。ステッカーのコードを確認してください。';

  @override
  String qrLinked(String where, String code) {
    return '$whereに連携しました（$code）';
  }

  @override
  String qrTableN(String n) {
    return 'テーブル $n';
  }

  @override
  String qrScans(String n, String m) {
    return 'スキャン $n回 · 直近30日 $m回';
  }

  @override
  String get travelerMode => '旅行者モード';

  @override
  String get travelerHint => 'その地域の名物料理と、グルメブログでよく紹介される韓国料理を先に表示します。';

  @override
  String get googleReviews => 'Googleマップのレビュー';

  @override
  String get countryLabel => 'どちらの国から？（任意）';

  @override
  String get ratingsByCountry => '国籍別の評価';

  @override
  String dishFind(String name) {
    return '$nameのお店を探す';
  }

  @override
  String get dishKnownFor => '看板料理';

  @override
  String get dishKoreanName => '韓国語名';

  @override
  String get dishGuess => '店名と業種から推測したものなので、実際のメニューと異なる場合があります。';

  @override
  String get partnerStoreName => 'お店の名前';

  @override
  String get partnerBizLater => '事業者登録証は今はなくても大丈夫です。あとからアップロードできます。';

  @override
  String get partnerNeedName => 'お店の名前と連絡先を入力してください。';

  @override
  String get partnerAddBiz => '事業者登録証をアップロード';

  @override
  String get partnerAddMenu => 'メニュー写真をアップロード';

  @override
  String get partnerAttached => 'アップロードしました。';

  @override
  String get closedNow => '営業時間外';

  @override
  String get openOnly => '営業中のお店のみ表示';

  @override
  String showClosed(int n) {
    return '営業時間外の$n件も表示';
  }

  @override
  String continueWith(String name) {
    return '$nameで続ける';
  }

  @override
  String get orEmail => 'またはメールで';

  @override
  String get socialAgree => '続けると、利用規約とプライバシーポリシーに同意したものとみなされます。';

  @override
  String get loginCancelled => 'ログインをキャンセルしました。';

  @override
  String get viewAsGuest => 'お客様に見える画面を見る';

  @override
  String get ownerAlsoGuest =>
      'オーナーアカウントはお客様としても使えます。探す・おすすめ・マイ記録タブをお客様のように見てみましょう。';

  @override
  String get menuManage => 'メニュー・外国語メニュー';

  @override
  String get menuIntro => 'メニューと価格を入力すると、料理辞典で名前を調べ、お客様に30言語で表示します。';

  @override
  String get menuAdd => 'メニューを追加';

  @override
  String get menuEdit => 'メニューを編集';

  @override
  String get menuName => 'メニュー名（韓国語）';

  @override
  String get menuPrice => '価格（ウォン）';

  @override
  String get menuEnName => '英語名（任意）';

  @override
  String get menuEnHint => '翻訳が違う、または無い場合に入力してください。';

  @override
  String get menuSolo => '1人注文OK';

  @override
  String get menuSide => 'サイド・ドリンク';

  @override
  String get menuSave => '保存して翻訳';

  @override
  String get menuSaved => '保存しました。';

  @override
  String get menuUnsaved => '保存していない変更があります。';

  @override
  String get menuEmpty => 'メニューがまだありません。最初の一品を追加しましょう。';

  @override
  String get menuPreviewLang => 'プレビュー言語';

  @override
  String get menuHowDict => '辞典';

  @override
  String get menuHowPart => '要確認';

  @override
  String get menuHowOwner => '自分で入力';

  @override
  String get menuHowRoman => '音のみ';

  @override
  String get menuHowHelp =>
      '「要確認」や「音のみ」の付いたメニューは、辞典で正確に見つからなかったものです。メニューをタップして英語名を入力してください。';

  @override
  String get menuOpenGuest => 'お客様用メニュー';

  @override
  String get menuOpenPrint => '印刷用メニュー（PDF）';

  @override
  String get menuNeedQr => '先にQRを作成してください。メニューはQRのリンクから開きます。';

  @override
  String get menuBadInput => '名前と価格を入力してください。';

  @override
  String menuSaveFail(String reason) {
    return '保存できませんでした。$reason';
  }

  @override
  String get menuDelete => '削除';

  @override
  String get menuDone => '完了';

  @override
  String get qrMake => 'QRを作成';

  @override
  String get qrMakeIntro =>
      '入口用やテーブルごとのQRを作って、ご自身で印刷できます。お客様が読み取ると、自分の言語でメニューを見られます。';

  @override
  String qrMakeButton(String where) {
    return '$whereのQRを作成';
  }

  @override
  String get qrMadeNone => 'QRはまだありません。';

  @override
  String get qrOpenImage => 'QR画像を開く';

  @override
  String get qrCopy => 'リンクをコピー';

  @override
  String get qrCopied => 'コピーしました。';

  @override
  String get qrMakeFail => 'QRを作成できませんでした。もう一度お試しください。';
}
