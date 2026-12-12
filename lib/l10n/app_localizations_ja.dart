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
  String get tabFind => 'さがす';

  @override
  String get tabRecommend => 'おすすめ';

  @override
  String get tabMy => 'マイ記録';

  @override
  String get tabOwner => '店主';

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
  String get onboardTitle => 'ひとりでも気楽に行けるお店だけ';

  @override
  String get onboardSub => '認証店はこの3つを約束しています。それ以外のお店は、ひとりで行きやすそうな候補です。';

  @override
  String get principleSeatTitle => 'どの席でも';

  @override
  String get principleSeatBody => '空いていれば、おひとりさまでも2人席・4人席に座れます。相席をお願いすることがあるお店は事前にお知らせします。';

  @override
  String get principleMealTitle => '1人前もきちんと';

  @override
  String get principleMealBody => '1人前の注文を受けます。おかずが減るお店は事前にお知らせします。';

  @override
  String get principleRespectTitle => '気兼ねなく';

  @override
  String get principleRespectBody => '急かしたり、席の移動を求めたりしません。';

  @override
  String get onboardLocation => '位置情報を許可すると近くのお店をおすすめします。アプリを開いている間、お店の近くに10分以上いると「行った店」として自動で記録します。記録はマイ記録からいつでも消せます。';

  @override
  String get start => 'はじめる';

  @override
  String get roleTitle => 'どのように使いますか？';

  @override
  String get roleCustomer => 'お客さんとしてはじめる';

  @override
  String get roleCustomerBody => '登録不要ですぐ使えます。評価・記録は名前なしで端末IDだけでサーバーに保存され、マイ記録からすべて消せます。';

  @override
  String get roleOwner => '店主ログイン・登録';

  @override
  String get roleOwnerBody => '事業者登録証でお店を登録し、スポンサー表示を購入できます。';

  @override
  String get ownerLoginTitle => '店主ログイン';

  @override
  String get ownerSignupTitle => '店主登録';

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
  String get switchToSignup => 'アカウントがない · 登録';

  @override
  String get switchToLogin => 'アカウントをお持ちの方 · ログイン';

  @override
  String get loginFailed => 'メールアドレスまたはパスワードが違います';

  @override
  String get emailExists => 'このメールアドレスはすでに登録されています';

  @override
  String authFailed(String error) {
    return 'ログインできませんでした: $error';
  }

  @override
  String get ownerTerms => '登録すると、事業者情報を韓国国税庁に照会することに同意したものとみなします。';

  @override
  String get ownerHomeTitle => '店主';

  @override
  String get howItWorks => 'お店を登録（無料）→ 事業者登録証を自動確認 → 承認されると地図に「ひとりごはん認証」店として表示されます。';

  @override
  String get myStores => 'マイ店舗';

  @override
  String get noStores => 'まだ登録されたお店がありません。事業者登録証の写真をアップするだけで、数分で地図に載ります。';

  @override
  String get registerStore => 'お店を登録';

  @override
  String get free => '無料';

  @override
  String get sponsorBuy => 'スポンサー表示を購入';

  @override
  String sponsoredUntil(String date) {
    return 'スポンサー表示 〜$date';
  }

  @override
  String get notSponsored => 'スポンサーなし';

  @override
  String get registrationsHeader => '登録申請';

  @override
  String get ordersHeader => '支払い履歴';

  @override
  String get orderPaid => '支払い完了';

  @override
  String get orderPending => '未払い';

  @override
  String get orderFailed => '失敗';

  @override
  String get deleteAccount => 'アカウント削除';

  @override
  String get deleteAccountBody => 'メールアドレス・パスワード・氏名・電話番号、登録申請（事業者登録証・メニュー写真を含む）、広告申請の内容がすぐに削除され、元に戻せません。承認されて地図に載ったお店は残りますが、このアカウントとの紐づけは解除されます。支払い履歴は法律で定められた期間保管されます。';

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
  String get payTitle => 'スポンサー表示の購入';

  @override
  String get chooseStore => 'どのお店？';

  @override
  String get chooseProduct => '商品';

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
    return 'お支払い金額 $amount';
  }

  @override
  String get payNow => '支払う';

  @override
  String get payOpening => 'ブラウザで支払い画面を開きました。支払いが終わったらここに戻ってください。';

  @override
  String get payWaiting => '支払いを確認中…';

  @override
  String get payDone => '支払いが完了しました。スポンサー表示が始まります。';

  @override
  String payFailed(String reason) {
    return '支払い失敗: $reason';
  }

  @override
  String get payNeedStore => '先にお店を登録して承認を受けてください。';

  @override
  String get payTestNote => '現在はテスト決済モードです（実際の請求はありません）。';

  @override
  String get priceOnRequest => '要相談';

  @override
  String get sponsorExplain => 'スポンサー店は検索・おすすめで先に表示され、常に「スポンサー」と表示されます。お客さんの評価順位とは混ぜません。';

  @override
  String get searchHint => '店名・メニュー・地域・駅名でさがす';

  @override
  String get placesHeader => '場所';

  @override
  String get storesHeader => 'お店';

  @override
  String get noStoresYet => '条件に合うお店はまだありません';

  @override
  String searchNothing(String q) {
    return '「$q」の結果はありません';
  }

  @override
  String get filterHonbap => 'ひとりごはん';

  @override
  String get filterHonsul => 'ひとり飲み';

  @override
  String get reset => 'リセット';

  @override
  String get registerMyStore => 'うちの店を登録';

  @override
  String get sponsored => 'スポンサー';

  @override
  String get visitedBefore => '行ったことある';

  @override
  String menuMatch(String menu) {
    return 'メニュー: $menu';
  }

  @override
  String get mapNeedsKey => 'Naver Map の Client ID を入れると、ここに地図が表示されます。\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'ひとりごはんの約束';

  @override
  String get soloMenu => '1人メニュー';

  @override
  String get approx => '約';

  @override
  String get estimateNote => '「約」が付いた価格は、本部・お店が確認する前の推定値です。実際の価格と異なる場合があります。';

  @override
  String get ourRatings => 'お客さんの評価';

  @override
  String get naverReviews => 'Naverのレビューを見る';

  @override
  String get directions => '経路';

  @override
  String get didYouVisit => '行ってきましたか？';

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
  String get reportButton => 'ひとりで行けない・閉店したお店です';

  @override
  String get reportWhat => '何が問題でしたか？';

  @override
  String reportDone(String reason, int n) {
    return '報告を受け付けました（$reason $n件）。確認して反映します。';
  }

  @override
  String get preCertCandidate => '未認証のお店です。「ひとりごはん・ひとり飲み」で検索されるお店なので候補として表示しています。違う場合は下から教えてください。';

  @override
  String get preCertFranchise => '未認証のお店です。おひとりさまが多いお店なので一緒に表示しています。';

  @override
  String get seat => '席';

  @override
  String get seatPromise => 'どの席にも座れます';

  @override
  String get meal => '料理';

  @override
  String get mealPromise => '1人前もきちんと出します';

  @override
  String get sameForSolo => '1人の注文も同じ内容で出ます';

  @override
  String get service => '接客';

  @override
  String get servicePromise => '気まずい思いはさせません';

  @override
  String get headsUp => '事前のお知らせ: {note}';

  @override
  String get noRatingsYet => 'まだ評価なし';

  @override
  String ratingLine(String avg, int n) {
    return '$avg点 · 評価 $n件';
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
  String get recTitle => '今日はどこでひとりごはん？';

  @override
  String get recSub => '現在地から3km以内で、いつもの価格帯・距離・評価・行ったお店をもとに選びました。';

  @override
  String get surpriseButton => '何を食べるか迷ってる';

  @override
  String get byScore => 'スコア順';

  @override
  String get all => 'すべて';

  @override
  String recError(String error) {
    return 'おすすめを読み込めませんでした: $error';
  }

  @override
  String get recEmpty => '近くに登録されたお店はまだありません';

  @override
  String get profileTitle => '自分と似た人が行ったお店も見る（任意）';

  @override
  String get similarTooltip => '自分と似た人のおすすめ';

  @override
  String soloMenuPrice(String price) {
    return '1人メニュー 約$price';
  }

  @override
  String get myTitle => 'マイひとりごはん記録';

  @override
  String get points => 'ポイント';

  @override
  String get ratings => '評価';

  @override
  String get visits => '行った店';

  @override
  String get badge => 'バッジ';

  @override
  String get notYet => 'まだ';

  @override
  String get pointsNote => 'お店ごとの初評価で100p、評価5・20・50店でバッジとボーナス。';

  @override
  String get favorites => 'マイ常連マップ（👍以上）';

  @override
  String get favoritesEmpty => 'まだありません。行ったお店に👍を付けるとここにたまります。';

  @override
  String get notAgain => 'もう行かない店';

  @override
  String get visitsHeader => '行った店（GPS自動記録）';

  @override
  String get visitsNote => 'アプリを開いている間、いちばん近いお店で記録されます。間違っていたら ✕ で削除してください。削除した記録はサーバーからも消えます。';

  @override
  String get auto => '自動';

  @override
  String get manual => '手動';

  @override
  String get areYouOwner => '店主の方ですか？';

  @override
  String get ownerArea => '店主ページ';

  @override
  String get adRequest => '広告申請';

  @override
  String get registerTitle => 'うちの店を登録';

  @override
  String get myRegistrations => '自分の登録';

  @override
  String get promise3 => 'ひとりごはんの3つの約束';

  @override
  String get promise3Body => '① どの席でもおひとりさま歓迎 ② 1人前もきちんと（変わる点は事前にお知らせ） ③ 気まずい思いをさせない';

  @override
  String get storeName => '店名';

  @override
  String get phoneOptional => '電話番号（任意）';

  @override
  String get kind => '種類';

  @override
  String get cuisinesMulti => '料理ジャンル（複数可）';

  @override
  String get drinksMulti => 'お酒（複数可）';

  @override
  String get seatQuestion => '席 — 混雑時に相席をお願いすることがありますか？';

  @override
  String get shareNoteHint => 'いつ・どの席か（例: 平日ランチの4人席）';

  @override
  String get soloNoteHint => '1人の注文で変わる点（例: おかず4品 → 3品）。なければ空欄のままで';

  @override
  String get bizDocRequired => '事業者登録証の写真（必須）';

  @override
  String get bizDocNote => '写真はサーバーにアップされ、サーバーで事業者番号・商号・代表者を自動で読み取り、韓国国税庁の登録情報と照合してから承認します。写真は非公開で保管して確認にのみ使い、アカウントを削除すると一緒に削除されます。';

  @override
  String get bizDocUpload => '事業者登録証をアップ';

  @override
  String get menuPhotosOptional => 'メニュー写真（任意・複数可）';

  @override
  String get menuPhotosNote => 'メニューと価格を読み取り、「1人メニュー」の案内とおすすめに使います。';

  @override
  String get submitRegister => '登録申請';

  @override
  String get registering => 'アップロード中…';

  @override
  String get registerFree => '登録は無料です。お客さんの評価が一定数以上たまったら登録料をご案内することがあり、その際は事前にお知らせします。';

  @override
  String get needNameAndDoc => '店名と事業者登録証の写真は必須です';

  @override
  String get accepted => '受け付けました';

  @override
  String get acceptedBody => '事業者登録証を確認し、通常は数分で地図に載ります。結果は下の「自分の登録」で確認できます。';

  @override
  String registerFailed(String error) {
    return '受付失敗: $error';
  }

  @override
  String get takePhoto => '撮影';

  @override
  String get fromGallery => 'アルバムから選ぶ';

  @override
  String get regApproved => '承認済み · 地図に掲載されました';

  @override
  String regRejected(String reason) {
    return '差し戻し · $reason';
  }

  @override
  String get regError => '確認中（エラーのため再試行）';

  @override
  String get regPending => '確認中 · 通常は数分で終わります';

  @override
  String get adTitle => '広告申請';

  @override
  String get adWhich => 'どの広告をご希望ですか？';

  @override
  String get adPlanTopLocal => 'エリア共同の上位表示';

  @override
  String get adPlanTopLocalDesc => '同じエリアのお店5〜10店が交代で「何食べる？」・検索結果のいちばん上に表示されます。最安。';

  @override
  String get adPlanTopSolo => '単独の上位表示';

  @override
  String get adPlanTopSoloDesc => '自分のお店だけが「スポンサー」表示付きで検索・おすすめのいちばん上に。';

  @override
  String get adPlanCoupon => '割引クーポン';

  @override
  String get adPlanCouponDesc => 'お店の詳細ページにクーポンを掲載し、お客さんがレビューポイントで受け取ります。';

  @override
  String get adPlanInsta => 'Instagram地域広告の代行';

  @override
  String get adPlanInstaDesc => '「○○エリアのひとりごはん・ひとり飲みの名店」として地域ターゲット広告を代わりに作って配信します。';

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
  String get adNote => 'スポンサー店は結果に「スポンサー」と表示され、お客さんの評価・認証の順位とは混ぜません。料金はご連絡の際にご案内します。';

  @override
  String get adAccepted => '申し込みました';

  @override
  String get adAcceptedBody => '1日以内にご連絡して料金と開始日を決め、お支払いはその際にご案内します。';

  @override
  String get adNeedNameContact => '店名と連絡先を入力してください';

  @override
  String adFailed(String error) {
    return '申し込み失敗: $error';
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
    return '$kind OK';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind候補';
  }

  @override
  String get myLocation => '現在地';

  @override
  String get locationDenied => '位置情報の権限がオフのため、現在地を使えません。設定で許可してください。';

  @override
  String get locationOff => '位置情報サービスがオフです。設定でオンにしてください。';

  @override
  String get locationFailed => '現在地を取得できませんでした。少ししてからもう一度タップしてください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get findNearby => '近くのお店をさがす';

  @override
  String get noStoresHint => '地図を動かすか、絞り込みを減らしてみてください。';

  @override
  String get deleteMyData => '自分の記録をすべて削除';

  @override
  String get deleteMyDataBody => '自分の評価・訪問記録・ポイント・性別と年代がサーバーからすべて削除され、元に戻せません。';

  @override
  String get deleteMyDataDone => '記録をすべて削除しました。';

  @override
  String get loadFailed => '読み込めませんでした。接続を確認してください。';

  @override
  String get ownerSignIn => '店主ログイン・登録';

  @override
  String get ownerGate => 'お店を登録・管理するにはログインしてください。登録は無料です。';

  @override
  String get agreeTerms => '利用規約とプライバシーポリシーに同意します';

  @override
  String get needAgree => '利用規約とプライバシーポリシーに同意してください。';

  @override
  String get soloMainLegend => '👍 = ひとりで食べやすい看板メニュー';

  @override
  String get noRatingsHint => 'まだ評価がありません。行ったことがあれば最初の評価を残してください。';

  @override
  String get navDefault => '標準の地図';

  @override
  String get tooMany => 'リクエストが多すぎます。しばらくしてからもう一度お試しください。';

  @override
  String get tierCertified => 'ひとりごはん認証';

  @override
  String get tierPartner => '提携ブランド';

  @override
  String get tierFranchise => 'ひとりごはんOK';

  @override
  String get tierCandidate => 'ひとりごはん候補';

  @override
  String get kindHonbap => 'ひとりごはん';

  @override
  String get kindHonsul => 'ひとり飲み';

  @override
  String get kindBoth => 'ごはん・お酒';

  @override
  String get cuisineKorean => '韓国料理';

  @override
  String get cuisineChinese => '中華';

  @override
  String get cuisineJapanese => '和食';

  @override
  String get cuisineWestern => '洋食';

  @override
  String get cuisineSnack => '粉食・軽食';

  @override
  String get cuisineMeat => '焼肉・グリル';

  @override
  String get cuisineChicken => 'チキン';

  @override
  String get cuisineBurgerPizza => 'バーガー・ピザ';

  @override
  String get cuisineAsian => 'アジア料理';

  @override
  String get cuisineCafe => 'カフェ・デザート';

  @override
  String get cuisineBar => '居酒屋・バー';

  @override
  String get drinkSoju => '焼酎（ソジュ）';

  @override
  String get drinkBeer => 'ビール';

  @override
  String get drinkMakgeolli => 'マッコリ';

  @override
  String get drinkWine => 'ワイン';

  @override
  String get drinkWhisky => '洋酒';

  @override
  String get drinkSake => '日本酒';

  @override
  String get drinkCocktail => 'カクテル';

  @override
  String get reportNoSolo => 'ひとりでは無理';

  @override
  String get reportClosed => '閉店した';

  @override
  String get reportMoved => '移転した';

  @override
  String get reportOther => 'その他';

  @override
  String get shareNever => '相席のお願いなし';

  @override
  String get shareBusyHours => '混雑時のみ相席のお願いあり';

  @override
  String get shareSometimes => '相席のお願いがある場合あり';

  @override
  String get rateTwoDown => 'もう行かない';

  @override
  String get rateOneDown => 'お腹がすいて他になければ行く';

  @override
  String get rateOneUp => '常連になりそう';

  @override
  String get rateTwoUp => '友達を連れてくる。こういうお店は続いてほしい';

  @override
  String get rateTwoDownShort => 'もう行かない';

  @override
  String get rateOneDownShort => '他になければ';

  @override
  String get rateOneUpShort => '常連になる店';

  @override
  String get rateTwoUpShort => '友達を連れてくる';

  @override
  String get genderF => '女性';

  @override
  String get genderM => '男性';

  @override
  String get age10s => '10代';

  @override
  String get age20s => '20代';

  @override
  String get age30s => '30代';

  @override
  String get age40s => '40代';

  @override
  String get age50s => '50代';

  @override
  String get age60s => '60代以上';
}
