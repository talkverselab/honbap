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
  String get tabOwner => 'Владельцу';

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
  String get onboardTitle => 'Только места, где рады гостям без компании';

  @override
  String get onboardSub =>
      'Сертифицированные заведения пообещали три вещи. Остальные — кандидаты, которые, судя по всему, подходят для еды в одиночку.';

  @override
  String get principleSeatTitle => 'Любое место';

  @override
  String get principleSeatBody =>
      'Гость без компании может сесть за свободный стол на 2 или 4 человека. Если вас могут попросить подсесть к другим, заведение предупредит заранее.';

  @override
  String get principleMealTitle => 'Полноценная порция на одного';

  @override
  String get principleMealBody =>
      'Порцию на одного принимают охотно. Если гарниров и закусок будет меньше, об этом скажут заранее.';

  @override
  String get principleRespectTitle => 'Без давления';

  @override
  String get principleRespectBody => 'Никто не торопит и не просит пересесть.';

  @override
  String get onboardLocation =>
      'Разрешите доступ к геолокации, чтобы видеть подборки рядом. Пока приложение открыто, если вы пробудете у заведения больше 10 минут, оно отметится как «Был(а) здесь». Любое посещение можно удалить в «Моём журнале».';

  @override
  String get start => 'Начать';

  @override
  String get roleTitle => 'Как вы будете пользоваться приложением?';

  @override
  String get roleCustomer => 'Я гость';

  @override
  String get roleCustomerBody =>
      'Без регистрации. Оценки и посещения хранятся на сервере под анонимным ID устройства, и все их можно удалить в «Моём журнале».';

  @override
  String get roleOwner => 'Вход для владельцев';

  @override
  String get roleOwnerBody =>
      'Зарегистрируйте заведение по свидетельству о регистрации бизнеса и покупайте спонсорские места.';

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
  String get loginFailed => 'Неверная почта или пароль';

  @override
  String get emailExists => 'Эта почта уже зарегистрирована';

  @override
  String authFailed(String error) {
    return 'Не удалось войти: $error';
  }

  @override
  String get ownerTerms =>
      'Регистрируясь, вы соглашаетесь на проверку данных вашего бизнеса в Налоговой службе Кореи.';

  @override
  String get ownerHomeTitle => 'Владельцу';

  @override
  String get howItWorks =>
      'Зарегистрируйте заведение (бесплатно) → свидетельство проверяется автоматически → после одобрения оно появится на карте с отметкой «Сертифицировано для гостей без компании».';

  @override
  String get myStores => 'Мои заведения';

  @override
  String get noStores =>
      'Заведений пока нет. Загрузите фото свидетельства о регистрации бизнеса — и через несколько минут вы на карте.';

  @override
  String get registerStore => 'Зарегистрировать заведение';

  @override
  String get free => 'Бесплатно';

  @override
  String get sponsorBuy => 'Купить спонсорское место';

  @override
  String sponsoredUntil(String date) {
    return 'Спонсорское место до $date';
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
  String get deleteAccountBody =>
      'Ваша почта, пароль, имя, номер телефона, заявки на регистрацию (включая фото свидетельства и меню) и заявки на рекламу будут удалены сразу и без возможности восстановления. Одобренные заведения останутся на карте, но больше не будут связаны с этим аккаунтом. Записи о платежах хранятся в течение срока, установленного законом.';

  @override
  String get deleteAccountDone => 'Аккаунт удалён.';

  @override
  String get deleteAccountFailed =>
      'Не удалось удалить аккаунт. Попробуйте чуть позже.';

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
  String get payTitle => 'Спонсорское место';

  @override
  String get chooseStore => 'Какое заведение?';

  @override
  String get chooseProduct => 'Услуга';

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
  String get payOpening =>
      'Страница оплаты открылась в браузере. Вернитесь сюда после оплаты.';

  @override
  String get payWaiting => 'Ожидаем оплату…';

  @override
  String get payDone => 'Оплачено. Спонсорское место уже работает.';

  @override
  String payFailed(String reason) {
    return 'Оплата не прошла: $reason';
  }

  @override
  String get payNeedStore =>
      'Сначала зарегистрируйте заведение и дождитесь одобрения.';

  @override
  String get payTestNote => 'Тестовый режим оплаты — деньги не списываются.';

  @override
  String get priceOnRequest => 'По запросу';

  @override
  String get sponsorExplain =>
      'Спонсорские заведения показываются первыми в поиске и подборках «Для вас» и всегда помечены «Спонсор». С оценками гостей это не смешивается.';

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
    return 'По запросу «$q» ничего не найдено';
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
  String get sponsored => 'Спонсор';

  @override
  String get visitedBefore => 'Был(а) здесь';

  @override
  String menuMatch(String menu) {
    return 'Меню: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Добавьте Client ID Naver Map, чтобы здесь появилась карта.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Обещание гостю';

  @override
  String get soloMenu => 'Меню на одного';

  @override
  String get approx => 'ок. ';

  @override
  String get estimateNote =>
      'Цены с пометкой «ок.» — примерные, заведение их ещё не подтвердило. Реальные цены могут отличаться.';

  @override
  String get ourRatings => 'Оценки гостей';

  @override
  String get naverReviews => 'Отзывы в Naver';

  @override
  String get directions => 'Маршрут';

  @override
  String get didYouVisit => 'Были здесь?';

  @override
  String get myRating => 'Моя оценка (нажмите, чтобы изменить)';

  @override
  String get markVisited => 'Отметить посещение';

  @override
  String get markedVisited => 'Посещение отмечено (нажмите, чтобы убрать)';

  @override
  String get visitedSaved => 'Посещение сохранено';

  @override
  String get visitedRemoved => 'Посещение удалено';

  @override
  String get reportButton => 'Не подходит для одного или закрыто';

  @override
  String get reportWhat => 'Что не так?';

  @override
  String reportDone(String reason, int n) {
    return 'Жалоба принята ($reason, всего $n). Проверим и обновим.';
  }

  @override
  String get preCertCandidate =>
      'Ещё не сертифицировано. Показываем как кандидата, потому что это место ищут по запросу «поесть одному». Если это не так, сообщите ниже.';

  @override
  String get preCertFranchise =>
      'Ещё не сертифицировано, но гости без компании здесь обычное дело.';

  @override
  String get seat => 'Место';

  @override
  String get seatPromise => 'Садитесь куда угодно';

  @override
  String get meal => 'Еда';

  @override
  String get mealPromise => 'Полноценная порция на одного';

  @override
  String get sameForSolo => 'Заказ на одного подают так же';

  @override
  String get service => 'Обслуживание';

  @override
  String get servicePromise => 'Без давления';

  @override
  String headsUp(Object note) {
    return 'Важно: $note';
  }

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
  String get tapOnce => 'Всего одно касание. За первую оценку — 100p.';

  @override
  String get later => 'Позже';

  @override
  String get recTitle => 'Где сегодня поедите в одиночку?';

  @override
  String get recSub =>
      'В радиусе 3 км мы учитываем ваш привычный ценовой диапазон, расстояние, оценки и места, где вы уже были.';

  @override
  String get surpriseButton => 'Удивите меня';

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
  String get profileTitle => 'Смотреть, куда ходят похожие на вас (по желанию)';

  @override
  String get similarTooltip => 'Подборка от похожих на меня';

  @override
  String soloMenuPrice(String price) {
    return 'меню на одного ок. $price';
  }

  @override
  String get myTitle => 'Мой журнал еды в одиночку';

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
  String get pointsNote =>
      '100p за первую оценку каждого заведения, значки и бонусы за 5 · 20 · 50 оценок.';

  @override
  String get favorites => 'Мои любимые места (👍 и выше)';

  @override
  String get favoritesEmpty =>
      'Пока пусто. Поставьте 👍 заведению, где были, и оно появится здесь.';

  @override
  String get notAgain => 'Больше не пойду';

  @override
  String get visitsHeader => 'Посещения (автоматически по GPS)';

  @override
  String get visitsNote =>
      'Записывается, пока приложение открыто, по ближайшему заведению. Не то место? Нажмите ✕ — запись удалится и с сервера.';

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
  String get promise3 => 'Три обещания гостю без компании';

  @override
  String get promise3Body =>
      '① Гостю без компании рады за любым столом ② Полноценная порция на одного (об отличиях — заранее) ③ Без давления';

  @override
  String get storeName => 'Название заведения';

  @override
  String get phoneOptional => 'Телефон (по желанию)';

  @override
  String get kind => 'Тип';

  @override
  String get cuisinesMulti => 'Кухня (можно несколько)';

  @override
  String get drinksMulti => 'Напитки (можно несколько)';

  @override
  String get seatQuestion =>
      'Места — можете ли вы в час пик попросить гостя без компании подсесть к другим?';

  @override
  String get shareNoteHint =>
      'Когда и за какими столами (напр., в будни в обед, столы на 4)';

  @override
  String get soloNoteHint =>
      'Что меняется при заказе на одного (напр., 4 закуски → 3). Если ничего — оставьте пустым';

  @override
  String get bizDocRequired =>
      'Фото свидетельства о регистрации бизнеса (обязательно)';

  @override
  String get bizDocNote =>
      'Фото загружается на наш сервер и считывается автоматически (регистрационный номер, название, владелец), затем сверяется с данными Налоговой службы Кореи. Оно хранится закрыто, используется только для этой проверки и удаляется вместе с аккаунтом.';

  @override
  String get bizDocUpload => 'Загрузить свидетельство';

  @override
  String get menuPhotosOptional => 'Фото меню (по желанию, можно несколько)';

  @override
  String get menuPhotosNote =>
      'Мы считываем названия и цены блюд для «Меню на одного» и подборок.';

  @override
  String get submitRegister => 'Отправить';

  @override
  String get registering => 'Загрузка…';

  @override
  String get registerFree =>
      'Регистрация бесплатна. Когда у заведения наберётся определённое число оценок, может появиться плата — мы предупредим заранее.';

  @override
  String get needNameAndDoc => 'Нужны название заведения и фото свидетельства';

  @override
  String get accepted => 'Принято';

  @override
  String get acceptedBody =>
      'Мы проверим свидетельство, обычно заведение появляется на карте за несколько минут. Результат смотрите ниже в «Моих заявках».';

  @override
  String registerFailed(String error) {
    return 'Не удалось отправить: $error';
  }

  @override
  String get takePhoto => 'Сделать фото';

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
  String get regPending => 'Проверяем · обычно занимает несколько минут';

  @override
  String get adTitle => 'Заказать рекламу';

  @override
  String get adWhich => 'Какая реклама вам нужна?';

  @override
  String get adPlanTopLocal => 'Спонсорское место в районе';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 заведений по соседству по очереди показываются вверху «Что поесть?» и поиска. Самый дешёвый вариант.';

  @override
  String get adPlanTopSolo => 'Отдельное спонсорское место';

  @override
  String get adPlanTopSoloDesc =>
      'Только ваше заведение вверху поиска и подборок «Для вас», с пометкой «Спонсор».';

  @override
  String get adPlanCoupon => 'Купон на скидку';

  @override
  String get adPlanCouponDesc =>
      'Купон на странице заведения, который гости получают за баллы за отзывы.';

  @override
  String get adPlanInsta => 'Локальная реклама в Instagram';

  @override
  String get adPlanInstaDesc =>
      'Мы создадим и запустим для вас рекламу в Instagram с геотаргетингом.';

  @override
  String get period => 'Срок';

  @override
  String get contact => 'Контакт (телефон или почта)';

  @override
  String get noteOptional => 'Комментарий (по желанию)';

  @override
  String get submit => 'Отправить';

  @override
  String get sending => 'Отправка…';

  @override
  String get adNote =>
      'Спонсорские заведения помечены «Спонсор» и никогда не смешиваются с оценками гостей и рейтингом сертификации. Цену назовём при звонке.';

  @override
  String get adAccepted => 'Заявка отправлена';

  @override
  String get adAcceptedBody =>
      'Мы свяжемся с вами в течение дня, согласуем цену и дату начала и расскажем об оплате.';

  @override
  String get adNeedNameContact => 'Укажите название заведения и контакт';

  @override
  String adFailed(String error) {
    return 'Не удалось отправить: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Сертифицировано: $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Бренд-партнёр · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Удобно одному';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Не проверено';
  }

  @override
  String get myLocation => 'Моё местоположение';

  @override
  String get locationDenied =>
      'Доступ к геолокации выключен, поэтому мы не можем определить, где вы. Разрешите его в Настройках.';

  @override
  String get locationOff =>
      'Службы геолокации выключены. Включите их в Настройках.';

  @override
  String get locationFailed =>
      'Не удалось определить местоположение. Попробуйте ещё раз чуть позже.';

  @override
  String get openSettings => 'Открыть Настройки';

  @override
  String get findNearby => 'Найти места рядом';

  @override
  String get noStoresHint =>
      'Попробуйте сдвинуть карту или убрать часть фильтров.';

  @override
  String get deleteMyData => 'Удалить все мои записи';

  @override
  String get deleteMyDataBody =>
      'Ваши оценки, посещения, баллы, пол и возрастная группа будут удалены с сервера без возможности восстановления.';

  @override
  String get deleteMyDataDone => 'Все ваши записи удалены.';

  @override
  String get loadFailed => 'Не удалось загрузить. Проверьте подключение.';

  @override
  String get ownerSignIn => 'Вход для владельцев';

  @override
  String get ownerGate =>
      'Войдите, чтобы зарегистрировать заведение и управлять им. Регистрация бесплатна.';

  @override
  String get agreeTerms =>
      'Я принимаю Условия использования и Политику конфиденциальности';

  @override
  String get needAgree => 'Примите Условия и Политику конфиденциальности.';

  @override
  String get soloMainLegend => '👍 = хорошее основное блюдо на одного';

  @override
  String get noRatingsHint =>
      'Оценок пока нет. Если вы здесь были, оставьте первую.';

  @override
  String get navDefault => 'Карты';

  @override
  String get tooMany => 'Слишком много запросов. Попробуйте позже.';

  @override
  String get reachWalk => 'Пешком';

  @override
  String reachCar(int n) {
    return '$n мин на машине';
  }

  @override
  String get reachCarHour => '1 ч на машине';

  @override
  String etaCar(int n) {
    return '~$n мин на машине';
  }

  @override
  String etaWalk(int n) {
    return '~$n мин пешком';
  }

  @override
  String get navTransit => 'Транспорт и пешком';

  @override
  String get navCar => 'На машине (навигатор)';

  @override
  String get partnerRequest => 'Стать партнёром';

  @override
  String get partnerTitle => 'Заявка на партнёрство';

  @override
  String get partnerIntro =>
      'Заведения, которые обещают соблюдать три принципа, получают отметку «Сертифицировано для гостей без компании» и наклейку на дверь. Пока это бесплатно. Нужен только один документ — фото свидетельства о регистрации бизнеса. Название и адрес мы возьмём из него.';

  @override
  String get partnerP1 =>
      'Места — гость без компании может занять любое свободное место. Если мы можем попросить подсесть к другим, предупреждаем заранее.';

  @override
  String get partnerP2 =>
      'Порции — принимаем заказы на одного. Все отличия указаны в меню и в приложении.';

  @override
  String get partnerP3 =>
      'Обслуживание — без давления, без спешки, с тем же радушием.';

  @override
  String get partnerPhone => 'Телефон';

  @override
  String get partnerContact => 'Контактное лицо';

  @override
  String get partnerNote => 'Комментарий (по желанию)';

  @override
  String get partnerSubmit => 'Отправить заявку';

  @override
  String get partnerNeedAgree => 'Подтвердите все три принципа.';

  @override
  String partnerDone(String no) {
    return 'Номер заявки $no\nНаша команда проверит и одобрит её. Называйте этот номер, когда связываетесь с нами.';
  }

  @override
  String get partnersHeader => 'Заявки на партнёрство';

  @override
  String get partnerPending => 'На проверке';

  @override
  String get partnerApproved => 'Одобрено';

  @override
  String partnerRejected(String reason) {
    return 'Отложено: $reason';
  }

  @override
  String get partnerFailed =>
      'Не удалось отправить заявку. Попробуйте чуть позже.';

  @override
  String get partnerBizDoc => 'Свидетельство о регистрации бизнеса';

  @override
  String get partnerBizHint => 'Снимайте прямо, чтобы текст был чётким.';

  @override
  String get partnerNeedDoc => 'Добавьте фото свидетельства и номер телефона.';

  @override
  String get qrLink => 'Привязать QR-наклейки';

  @override
  String get qrIntro =>
      'Наклейте наклейку, затем отсканируйте её здесь, чтобы привязать к этому заведению. Для наклеек на столы сначала выберите номер — после каждого сканирования он увеличивается на один.';

  @override
  String get qrDoor => 'Дверь';

  @override
  String get qrTable => 'Стол';

  @override
  String get qrCodeHint => '6-значный код наклейки (если камера не работает)';

  @override
  String get qrLinkManual => 'Привязать по коду';

  @override
  String get qrNone => 'Привязанных наклеек пока нет.';

  @override
  String get qrFail => 'Не удалось привязать. Проверьте код наклейки.';

  @override
  String qrLinked(String where, String code) {
    return 'Привязано: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Стол $n';
  }

  @override
  String qrScans(String n, String m) {
    return 'Сканирований: $n · за 30 дней: $m';
  }

  @override
  String get travelerMode => 'Режим путешественника';

  @override
  String get travelerHint =>
      'Сначала местные фирменные блюда, затем корейские блюда, о которых чаще всего пишут фуд-блогеры.';

  @override
  String get googleReviews => 'Отзывы в Google Картах';

  @override
  String get countryLabel => 'Откуда вы? (по желанию)';

  @override
  String get ratingsByCountry => 'Оценки по странам';

  @override
  String dishFind(String name) {
    return 'Где поесть: $name';
  }

  @override
  String get dishKnownFor => 'Фирменное блюдо';

  @override
  String get dishKoreanName => 'Название по-корейски';

  @override
  String get dishGuess =>
      'Определено по названию и категории заведения, реальное меню может отличаться.';

  @override
  String get partnerStoreName => 'Название заведения';

  @override
  String get partnerBizLater =>
      'Свидетельство о регистрации бизнеса можно не загружать сейчас — добавите позже.';

  @override
  String get partnerNeedName => 'Укажите название заведения и номер телефона.';

  @override
  String get partnerAddBiz => 'Загрузить свидетельство';

  @override
  String get partnerAddMenu => 'Загрузить фото меню';

  @override
  String get partnerAttached => 'Загружено.';

  @override
  String get closedNow => 'Сейчас закрыто';

  @override
  String get openOnly => 'Только открытые';

  @override
  String showClosed(int n) {
    return 'Показать ещё $n закрытых';
  }

  @override
  String continueWith(String name) {
    return 'Продолжить через $name';
  }

  @override
  String get orEmail => 'или по эл. почте';

  @override
  String get socialAgree =>
      'Продолжая, вы принимаете Условия использования и Политику конфиденциальности.';

  @override
  String get loginCancelled => 'Вход отменён.';

  @override
  String get viewAsGuest => 'Как видят гости';

  @override
  String get ownerAlsoGuest =>
      'Аккаунт владельца работает и как гостевой: вкладки «Поиск», «Подборка» и «Мой дневник» доступны вам.';

  @override
  String get menuManage => 'Меню и перевод';

  @override
  String get menuIntro =>
      'Добавьте блюда и цены. Мы найдём каждое название в словаре блюд и покажем гостям на 30 языках.';

  @override
  String get menuAdd => 'Добавить блюдо';

  @override
  String get menuEdit => 'Изменить блюдо';

  @override
  String get menuName => 'Название (на корейском)';

  @override
  String get menuPrice => 'Цена (воны)';

  @override
  String get menuEnName => 'Название на английском (необязательно)';

  @override
  String get menuEnHint => 'Заполните, если перевод неверный или его нет.';

  @override
  String get menuSolo => 'Можно на одного';

  @override
  String get menuSide => 'Гарнир или напиток';

  @override
  String get menuSave => 'Сохранить и перевести';

  @override
  String get menuSaved => 'Сохранено.';

  @override
  String get menuUnsaved => 'Есть несохранённые изменения.';

  @override
  String get menuEmpty => 'Блюд пока нет. Добавьте первое.';

  @override
  String get menuPreviewLang => 'Язык предпросмотра';

  @override
  String get menuHowDict => 'Словарь';

  @override
  String get menuHowPart => 'Проверьте';

  @override
  String get menuHowOwner => 'Ваш вариант';

  @override
  String get menuHowRoman => 'Только звучание';

  @override
  String get menuHowHelp =>
      'Блюда с пометкой «Проверьте» или «Только звучание» не найдены в словаре точно. Нажмите на блюдо и добавьте название на английском.';

  @override
  String get menuOpenGuest => 'Меню для гостей';

  @override
  String get menuOpenPrint => 'Печать меню (PDF)';

  @override
  String get menuNeedQr =>
      'Сначала создайте QR — меню открывается по его ссылке.';

  @override
  String get menuBadInput => 'Введите название и цену.';

  @override
  String menuSaveFail(String reason) {
    return 'Не удалось сохранить. $reason';
  }

  @override
  String get menuDelete => 'Удалить';

  @override
  String get menuDone => 'Готово';

  @override
  String get qrMake => 'Создать QR';

  @override
  String get qrMakeIntro =>
      'Создайте QR для двери или для каждого стола и распечатайте сами. Гости сканируют его и читают меню на своём языке.';

  @override
  String qrMakeButton(String where) {
    return 'Создать QR: $where';
  }

  @override
  String get qrMadeNone => 'QR пока нет.';

  @override
  String get qrOpenImage => 'Открыть изображение QR';

  @override
  String get qrCopy => 'Копировать ссылку';

  @override
  String get qrCopied => 'Скопировано.';

  @override
  String get qrMakeFail => 'Не удалось создать QR. Попробуйте ещё раз.';
}
