// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Поиск';

  @override
  String get tabRecommend => 'Для вас';

  @override
  String get tabMy => 'Мой журнал';

  @override
  String get tabOwner => 'Владелец';

  @override
  String get language => 'Язык';

  @override
  String get langSystem => 'Как в системе';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Отмена';

  @override
  String get confirm => 'ОК';

  @override
  String get close => 'Закрыть';

  @override
  String get retry => 'Повторить';

  @override
  String get onboardTitle => 'Только места, где рады гостям в одиночку';

  @override
  String get onboardSub => 'Сертифицированные заведения пообещали три вещи. Остальные — кандидаты, которые, похоже, подходят для визита в одиночку.';

  @override
  String get principleSeatTitle => 'Любое место';

  @override
  String get principleSeatBody => 'Гость в одиночку может занять свободный столик на 2 или 4 человека. Заведения, где могут попросить подсесть к другим, предупреждают заранее.';

  @override
  String get principleMealTitle => 'Полноценная порция на одного';

  @override
  String get principleMealBody => 'Заказ на одного принимают. Если закусок к блюду будет меньше, вас предупредят заранее.';

  @override
  String get principleRespectTitle => 'Без неловкости';

  @override
  String get principleRespectBody => 'Вас не торопят и не просят пересесть.';

  @override
  String get onboardLocation => 'Разрешите доступ к геопозиции, чтобы видеть места рядом. Пока приложение открыто, если вы пробудете у заведения больше 10 минут, оно запишется как «посещённое». Любую запись можно удалить в «Моём журнале».';

  @override
  String get start => 'Начать';

  @override
  String get roleTitle => 'Как вы будете пользоваться приложением?';

  @override
  String get roleCustomer => 'Я гость';

  @override
  String get roleCustomerBody => 'Без регистрации. Оценки и посещения хранятся на сервере под анонимным ID устройства, и все их можно удалить в «Моём журнале».';

  @override
  String get roleOwner => 'Вход для владельцев';

  @override
  String get roleOwnerBody => 'Зарегистрируйте заведение по свидетельству о регистрации бизнеса и оплачивайте спонсорский показ.';

  @override
  String get ownerLoginTitle => 'Вход для владельца';

  @override
  String get ownerSignupTitle => 'Регистрация владельца';

  @override
  String get email => 'Эл. почта';

  @override
  String get password => 'Пароль';

  @override
  String get passwordHint => 'Не менее 8 символов';

  @override
  String get ownerName => 'Имя или название заведения';

  @override
  String get phone => 'Телефон';

  @override
  String get signIn => 'Войти';

  @override
  String get signUp => 'Зарегистрироваться';

  @override
  String get switchToSignup => 'Нет аккаунта · Регистрация';

  @override
  String get switchToLogin => 'Уже есть аккаунт · Войти';

  @override
  String get loginFailed => 'Неверная эл. почта или пароль';

  @override
  String get emailExists => 'Эта эл. почта уже зарегистрирована';

  @override
  String authFailed(String error) {
    return 'Не удалось войти: $error';
  }

  @override
  String get ownerTerms => 'Регистрируясь, вы соглашаетесь на проверку данных о бизнесе в Национальной налоговой службе Кореи.';

  @override
  String get ownerHomeTitle => 'Владелец';

  @override
  String get howItWorks => 'Регистрация заведения (бесплатно) → автоматическая проверка свидетельства о регистрации бизнеса → после одобрения оно появится на карте как сертифицированное место для одиночных визитов.';

  @override
  String get myStores => 'Мои заведения';

  @override
  String get noStores => 'Заведений пока нет. Загрузите фото свидетельства о регистрации бизнеса — и через несколько минут вы на карте.';

  @override
  String get registerStore => 'Добавить заведение';

  @override
  String get free => 'Бесплатно';

  @override
  String get sponsorBuy => 'Оплатить спонсорский показ';

  @override
  String sponsoredUntil(String date) {
    return 'Спонсорский показ до $date';
  }

  @override
  String get notSponsored => 'Без спонсорства';

  @override
  String get registrationsHeader => 'Заявки на регистрацию';

  @override
  String get ordersHeader => 'Платежи';

  @override
  String get orderPaid => 'Оплачено';

  @override
  String get orderPending => 'Не оплачено';

  @override
  String get orderFailed => 'Ошибка';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountBody => 'Ваша эл. почта, пароль, имя, телефон, заявки на регистрацию (включая фото свидетельства и меню) и заявки на рекламу будут сразу удалены без возможности восстановления. Одобренные заведения останутся на карте, но больше не будут связаны с этим аккаунтом. Платёжные записи хранятся в течение срока, установленного законом.';

  @override
  String get deleteAccountDone => 'Аккаунт удалён.';

  @override
  String get deleteAccountFailed => 'Не удалось удалить аккаунт. Попробуйте чуть позже.';

  @override
  String get privacyPolicy => 'Конфиденциальность';

  @override
  String get termsOfUse => 'Условия';

  @override
  String get support => 'Поддержка';

  @override
  String get signOut => 'Выйти';

  @override
  String get adInquiry => 'Купоны и реклама в Instagram';

  @override
  String loggedInAs(String email) {
    return 'Вы вошли как $email';
  }

  @override
  String get payTitle => 'Спонсорский показ';

  @override
  String get chooseStore => 'Какое заведение?';

  @override
  String get chooseProduct => 'Тариф';

  @override
  String get duration => 'Срок';

  @override
  String monthsN(int n) {
    return '$n мес.';
  }

  @override
  String perMonth(String price) {
    return '$price/мес.';
  }

  @override
  String total(String amount) {
    return 'Итого $amount';
  }

  @override
  String get payNow => 'Оплатить';

  @override
  String get payOpening => 'Страница оплаты открылась в браузере. Вернитесь сюда после оплаты.';

  @override
  String get payWaiting => 'Проверяем оплату…';

  @override
  String get payDone => 'Оплачено. Спонсорский показ запущен.';

  @override
  String payFailed(String reason) {
    return 'Оплата не прошла: $reason';
  }

  @override
  String get payNeedStore => 'Сначала добавьте заведение и дождитесь одобрения.';

  @override
  String get payTestNote => 'Сейчас тестовый режим оплаты — деньги не списываются.';

  @override
  String get priceOnRequest => 'По запросу';

  @override
  String get sponsorExplain => 'Спонсорские заведения показываются первыми в поиске и в разделе «Для вас» и всегда помечены «Реклама». С оценками гостей они не смешиваются.';

  @override
  String get searchHint => 'Заведение, блюдо, район или станция';

  @override
  String get placesHeader => 'Места';

  @override
  String get storesHeader => 'Заведения';

  @override
  String get noStoresYet => 'Подходящих заведений пока нет';

  @override
  String searchNothing(String q) {
    return 'По запросу «$q» ничего нет';
  }

  @override
  String get filterHonbap => 'Поесть одному';

  @override
  String get filterHonsul => 'Выпить одному';

  @override
  String get reset => 'Сбросить';

  @override
  String get registerMyStore => 'Добавить моё заведение';

  @override
  String get sponsored => 'Реклама';

  @override
  String get visitedBefore => 'Вы тут были';

  @override
  String menuMatch(String menu) {
    return 'Меню: $menu';
  }

  @override
  String get mapNeedsKey => 'Добавьте Client ID для карт Naver, чтобы здесь появилась карта.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Обещание для гостей в одиночку';

  @override
  String get soloMenu => 'Меню на одного';

  @override
  String get approx => 'ок. ';

  @override
  String get estimateNote => 'Цены с пометкой «ок.» — оценка, ещё не подтверждённая заведением. Реальные цены могут отличаться.';

  @override
  String get ourRatings => 'Оценки гостей';

  @override
  String get naverReviews => 'Отзывы на Naver';

  @override
  String get directions => 'Маршрут';

  @override
  String get didYouVisit => 'Были здесь?';

  @override
  String get myRating => 'Моя оценка (нажмите, чтобы изменить)';

  @override
  String get markVisited => 'Отметить как посещённое';

  @override
  String get markedVisited => 'Посещено (нажмите, чтобы убрать)';

  @override
  String get visitedSaved => 'Отмечено как посещённое';

  @override
  String get visitedRemoved => 'Запись удалена';

  @override
  String get reportButton => 'Не подходит для одного или закрыто';

  @override
  String get reportWhat => 'Что не так?';

  @override
  String reportDone(String reason, int n) {
    return 'Жалоба принята ($reason, всего $n). Проверим и обновим.';
  }

  @override
  String get preCertCandidate => 'Ещё не сертифицировано. Показываем как кандидата: его ищут по запросу «поесть одному». Если это не так, сообщите ниже.';

  @override
  String get preCertFranchise => 'Ещё не сертифицировано, но гости в одиночку здесь обычное дело.';

  @override
  String get seat => 'Места';

  @override
  String get seatPromise => 'Можно сесть за любой стол';

  @override
  String get meal => 'Подача';

  @override
  String get mealPromise => 'Полноценная порция на одного';

  @override
  String get sameForSolo => 'Заказ на одного подают так же';

  @override
  String get service => 'Обслуживание';

  @override
  String get servicePromise => 'Без неловкости';

  @override
  String get headsUp => 'Заранее: {note}';

  @override
  String get noRatingsYet => 'Оценок пока нет';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · оценок: $n';
  }

  @override
  String howWasIt(String name) {
    return 'Как вам $name?';
  }

  @override
  String get tapOnce => 'Всего одно нажатие. За первую оценку — 100p.';

  @override
  String get later => 'Позже';

  @override
  String get recTitle => 'Где поедите сегодня в одиночку?';

  @override
  String get recSub => 'В радиусе 3 км учли ваш обычный ценовой диапазон, расстояние, оценки и места, где вы бывали.';

  @override
  String get surpriseButton => 'Не знаю, что съесть';

  @override
  String get byScore => 'По рейтингу';

  @override
  String get all => 'Все';

  @override
  String recError(String error) {
    return 'Не удалось загрузить подборку: $error';
  }

  @override
  String get recEmpty => 'Рядом пока нет зарегистрированных заведений';

  @override
  String get profileTitle => 'Куда ходят люди, похожие на вас (по желанию)';

  @override
  String get similarTooltip => 'Советы от похожих на меня';

  @override
  String soloMenuPrice(String price) {
    return 'меню на одного ок. $price';
  }

  @override
  String get myTitle => 'Мой журнал';

  @override
  String get points => 'Баллы';

  @override
  String get ratings => 'Оценки';

  @override
  String get visits => 'Посещения';

  @override
  String get badge => 'Значок';

  @override
  String get notYet => 'нет';

  @override
  String get pointsNote => '100p за первую оценку каждого заведения, значки и бонусы за 5 · 20 · 50 оценок.';

  @override
  String get favorites => 'Мои любимые места (👍 и выше)';

  @override
  String get favoritesEmpty => 'Пока пусто. Поставьте 👍 заведению, где вы были, и оно появится здесь.';

  @override
  String get notAgain => 'Больше не пойду';

  @override
  String get visitsHeader => 'Посещения (по GPS)';

  @override
  String get visitsNote => 'Записывается ближайшее заведение, пока приложение открыто. Ошиблись? Нажмите ✕ — запись удалится и с сервера.';

  @override
  String get auto => 'авто';

  @override
  String get manual => 'вручную';

  @override
  String get areYouOwner => 'Вы владелец заведения?';

  @override
  String get ownerArea => 'Страница владельца';

  @override
  String get adRequest => 'Заказать рекламу';

  @override
  String get registerTitle => 'Добавить моё заведение';

  @override
  String get myRegistrations => 'Мои заявки';

  @override
  String get promise3 => 'Три обещания для гостей в одиночку';

  @override
  String get promise3Body => '① Гостям в одиночку рады за любым столом ② Полноценная порция на одного (об отличиях — заранее) ③ Без неловкости';

  @override
  String get storeName => 'Название заведения';

  @override
  String get phoneOptional => 'Телефон (необязательно)';

  @override
  String get kind => 'Тип';

  @override
  String get cuisinesMulti => 'Кухня (можно несколько)';

  @override
  String get drinksMulti => 'Напитки (можно несколько)';

  @override
  String get seatQuestion => 'Места — можете ли вы в часы пик попросить гостя подсесть к другим?';

  @override
  String get shareNoteHint => 'Когда и какие столы (напр. обед в будни, столы на 4)';

  @override
  String get soloNoteHint => 'Что меняется при заказе на одного (напр. 4 закуски → 3). Если ничего — оставьте пустым';

  @override
  String get bizDocRequired => 'Фото свидетельства о регистрации бизнеса (обязательно)';

  @override
  String get bizDocNote => 'Фото загружается на наш сервер, где автоматически считываются регистрационный номер, название и имя владельца и сверяются с данными Национальной налоговой службы. Фото хранится закрыто, используется только для проверки и удаляется вместе с аккаунтом.';

  @override
  String get bizDocUpload => 'Загрузить свидетельство';

  @override
  String get menuPhotosOptional => 'Фото меню (необязательно, можно несколько)';

  @override
  String get menuPhotosNote => 'Мы считываем блюда и цены для «меню на одного» и подборок.';

  @override
  String get submitRegister => 'Отправить заявку';

  @override
  String get registering => 'Загрузка…';

  @override
  String get registerFree => 'Регистрация бесплатна. Когда у заведения наберётся определённое число оценок, может появиться плата — мы предупредим заранее.';

  @override
  String get needNameAndDoc => 'Нужны название заведения и фото свидетельства о регистрации бизнеса';

  @override
  String get accepted => 'Заявка принята';

  @override
  String get acceptedBody => 'Мы проверим свидетельство, и обычно через несколько минут заведение появится на карте. Результат — в разделе «Мои заявки» ниже.';

  @override
  String registerFailed(String error) {
    return 'Не удалось отправить: $error';
  }

  @override
  String get takePhoto => 'Сфотографировать';

  @override
  String get fromGallery => 'Выбрать из галереи';

  @override
  String get regApproved => 'Одобрено · на карте';

  @override
  String regRejected(String reason) {
    return 'Отклонено · $reason';
  }

  @override
  String get regError => 'Проверяем (повтор после ошибки)';

  @override
  String get regPending => 'Проверяем · обычно несколько минут';

  @override
  String get adTitle => 'Заказать рекламу';

  @override
  String get adWhich => 'Какая реклама вам нужна?';

  @override
  String get adPlanTopLocal => 'Общий показ в районе';

  @override
  String get adPlanTopLocalDesc => '5–10 заведений по соседству по очереди показываются вверху «Что поесть?» и поиска. Дешевле всего.';

  @override
  String get adPlanTopSolo => 'Единоличный показ';

  @override
  String get adPlanTopSoloDesc => 'Только ваше заведение вверху поиска и раздела «Для вас», с пометкой «Реклама».';

  @override
  String get adPlanCoupon => 'Купон на скидку';

  @override
  String get adPlanCouponDesc => 'Купон на странице заведения, который гости получают за баллы за отзывы.';

  @override
  String get adPlanInsta => 'Местная реклама в Instagram';

  @override
  String get adPlanInstaDesc => 'Мы создадим и запустим для вас рекламу в Instagram с таргетингом на ваш район.';

  @override
  String get period => 'Срок';

  @override
  String get contact => 'Контакт (телефон или эл. почта)';

  @override
  String get noteOptional => 'Комментарий (необязательно)';

  @override
  String get submit => 'Отправить';

  @override
  String get sending => 'Отправка…';

  @override
  String get adNote => 'Спонсорские заведения помечаются «Реклама» и не смешиваются с оценками гостей и рейтингом сертификации. Цену назовём при звонке.';

  @override
  String get adAccepted => 'Заявка отправлена';

  @override
  String get adAcceptedBody => 'Мы свяжемся с вами в течение дня, согласуем цену и дату начала и расскажем об оплате.';

  @override
  String get adNeedNameContact => 'Укажите название заведения и контакт';

  @override
  String adFailed(String error) {
    return 'Не удалось отправить: $error';
  }

  @override
  String badgeCertified(String kind) {
    return '$kind: сертифицировано';
  }

  @override
  String badgePartner(String kind) {
    return 'Партнёрский бренд · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind: подходит';
  }

  @override
  String badgeCandidate(String kind) {
    return '$kind: кандидат';
  }

  @override
  String get myLocation => 'Моё местоположение';

  @override
  String get locationDenied => 'Доступ к геопозиции выключен, поэтому мы не можем определить, где вы. Разрешите его в настройках.';

  @override
  String get locationOff => 'Службы геолокации выключены. Включите их в настройках.';

  @override
  String get locationFailed => 'Не удалось определить местоположение. Попробуйте ещё раз чуть позже.';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get findNearby => 'Найти места рядом';

  @override
  String get noStoresHint => 'Сдвиньте карту или уберите часть фильтров.';

  @override
  String get deleteMyData => 'Удалить все мои записи';

  @override
  String get deleteMyDataBody => 'Ваши оценки, посещения, баллы, пол и возрастная группа будут удалены с сервера без возможности восстановления.';

  @override
  String get deleteMyDataDone => 'Все записи удалены.';

  @override
  String get loadFailed => 'Не удалось загрузить. Проверьте подключение.';

  @override
  String get ownerSignIn => 'Вход для владельцев';

  @override
  String get ownerGate => 'Войдите, чтобы добавить заведение и управлять им. Регистрация бесплатна.';

  @override
  String get agreeTerms => 'Я принимаю Условия использования и Политику конфиденциальности';

  @override
  String get needAgree => 'Примите Условия и Политику конфиденциальности.';

  @override
  String get soloMainLegend => '👍 = хорошее основное блюдо на одного';

  @override
  String get noRatingsHint => 'Оценок пока нет. Если вы здесь были, оставьте первую.';

  @override
  String get navDefault => 'Карты';

  @override
  String get tooMany => 'Слишком много запросов. Попробуйте позже.';

  @override
  String get tierCertified => 'Сертифицировано';

  @override
  String get tierPartner => 'Партнёрский бренд';

  @override
  String get tierFranchise => 'Подходит';

  @override
  String get tierCandidate => 'Кандидат';

  @override
  String get kindHonbap => 'Поесть одному';

  @override
  String get kindHonsul => 'Выпить одному';

  @override
  String get kindBoth => 'Еда и выпивка';

  @override
  String get cuisineKorean => 'Корейская';

  @override
  String get cuisineChinese => 'Китайская';

  @override
  String get cuisineJapanese => 'Японская';

  @override
  String get cuisineWestern => 'Европейская';

  @override
  String get cuisineSnack => 'Корейский стритфуд';

  @override
  String get cuisineMeat => 'Мясо и гриль';

  @override
  String get cuisineChicken => 'Курица';

  @override
  String get cuisineBurgerPizza => 'Бургеры и пицца';

  @override
  String get cuisineAsian => 'Азиатская';

  @override
  String get cuisineCafe => 'Кафе и десерты';

  @override
  String get cuisineBar => 'Бар';

  @override
  String get drinkSoju => 'Соджу';

  @override
  String get drinkBeer => 'Пиво';

  @override
  String get drinkMakgeolli => 'Макколли';

  @override
  String get drinkWine => 'Вино';

  @override
  String get drinkWhisky => 'Виски';

  @override
  String get drinkSake => 'Саке';

  @override
  String get drinkCocktail => 'Коктейли';

  @override
  String get reportNoSolo => 'Не для одного';

  @override
  String get reportClosed => 'Закрылось';

  @override
  String get reportMoved => 'Переехало';

  @override
  String get reportOther => 'Другое';

  @override
  String get shareNever => 'Не просим подсесть';

  @override
  String get shareBusyHours => 'Подсесть — только в часы пик';

  @override
  String get shareSometimes => 'Могут попросить подсесть';

  @override
  String get rateTwoDown => 'Больше не пойду';

  @override
  String get rateOneDown => 'Только если голоден и нет вариантов';

  @override
  String get rateOneUp => 'Буду постоянным гостем';

  @override
  String get rateTwoUp => 'Приведу друга. Такие места должны жить';

  @override
  String get rateTwoDownShort => 'Не вернусь';

  @override
  String get rateOneDownShort => 'Если нет выбора';

  @override
  String get rateOneUpShort => 'Постоянное';

  @override
  String get rateTwoUpShort => 'С другом';

  @override
  String get genderF => 'Женщины';

  @override
  String get genderM => 'Мужчины';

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
