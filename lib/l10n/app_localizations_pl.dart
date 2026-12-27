// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Szukaj';

  @override
  String get tabRecommend => 'Dla Ciebie';

  @override
  String get tabMy => 'Mój dziennik';

  @override
  String get tabOwner => 'Właściciel';

  @override
  String get language => 'Język';

  @override
  String get langSystem => 'Systemowy';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Anuluj';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Zamknij';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get onboardTitle =>
      'Tylko miejsca, które chętnie przyjmują gości w pojedynkę';

  @override
  String get onboardSub =>
      'Lokale z certyfikatem obiecały te trzy rzeczy. Pozostałe to kandydaci, którzy wyglądają na dobre miejsca do jedzenia w pojedynkę.';

  @override
  String get principleSeatTitle => 'Dowolne miejsce';

  @override
  String get principleSeatBody =>
      'Nawet w pojedynkę możesz zająć wolny stolik dla 2 lub 4 osób. Lokale, które mogą poprosić o dosiadkę, informują o tym z góry.';

  @override
  String get principleMealTitle => 'Pełna porcja dla jednej osoby';

  @override
  String get principleMealBody =>
      'Pojedyncze porcje są mile widziane. Lokale, które podają wtedy mniej przystawek, informują o tym z góry.';

  @override
  String get principleRespectTitle => 'Bez presji';

  @override
  String get principleRespectBody =>
      'Nikt Cię nie pogania ani nie prosi o zmianę miejsca.';

  @override
  String get onboardLocation =>
      'Zezwól na lokalizację, aby dostawać propozycje w pobliżu. Gdy aplikacja jest otwarta, pobyt 10+ minut przy lokalu zapisuje się jako „odwiedzony” – każdą wizytę możesz usunąć w Moim dzienniku.';

  @override
  String get start => 'Zaczynamy';

  @override
  String get roleTitle => 'Jak chcesz korzystać z aplikacji?';

  @override
  String get roleCustomer => 'Jestem gościem';

  @override
  String get roleCustomerBody =>
      'Bez rejestracji. Oceny i wizyty są przechowywane na naszym serwerze pod anonimowym ID urządzenia. Wszystko możesz usunąć w Moim dzienniku.';

  @override
  String get roleOwner => 'Logowanie dla właścicieli';

  @override
  String get roleOwnerBody =>
      'Zarejestruj lokal na podstawie zaświadczenia o działalności i zarządzaj menu oraz kodami QR.';

  @override
  String get ownerLoginTitle => 'Logowanie dla właścicieli';

  @override
  String get ownerSignupTitle => 'Rejestracja dla właścicieli';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Hasło';

  @override
  String get passwordHint => 'Min. 8 znaków';

  @override
  String get ownerName => 'Imię i nazwisko lub nazwa lokalu';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get switchToSignup => 'Nie masz konta · Zarejestruj się';

  @override
  String get switchToLogin => 'Masz już konto · Zaloguj się';

  @override
  String get loginFailed => 'Nieprawidłowy e-mail lub hasło';

  @override
  String get emailExists => 'Ten e-mail jest już zarejestrowany';

  @override
  String authFailed(String error) {
    return 'Nie udało się zalogować: $error';
  }

  @override
  String get ownerTerms =>
      'Rejestrując się, zgadzasz się na weryfikację danych firmy w koreańskim urzędzie skarbowym (NTS).';

  @override
  String get ownerHomeTitle => 'Właściciel';

  @override
  String get howItWorks =>
      'Zarejestruj lokal (za darmo) → zaświadczenie o działalności zostanie sprawdzone automatycznie → po zatwierdzeniu lokal pojawi się na mapie jako „certyfikat: przyjazny solo”.';

  @override
  String get myStores => 'Moje lokale';

  @override
  String get noStores =>
      'Brak lokali. Prześlij zdjęcie zaświadczenia o działalności, a w kilka minut pojawisz się na liście.';

  @override
  String get registerStore => 'Zarejestruj lokal';

  @override
  String get free => 'Za darmo';

  @override
  String get sponsorBuy => 'Kup miejsce sponsorowane';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsorowane do $date';
  }

  @override
  String get notSponsored => 'Bez sponsoringu';

  @override
  String get registrationsHeader => 'Wnioski o rejestrację';

  @override
  String get ordersHeader => 'Płatności';

  @override
  String get orderPaid => 'Opłacone';

  @override
  String get orderPending => 'Oczekuje';

  @override
  String get orderFailed => 'Nieudane';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountBody =>
      'E-mail, hasło, imię i nazwisko, numer telefonu, wnioski o rejestrację (w tym zaświadczenie o działalności i zdjęcia menu) oraz zgłoszenia reklamowe zostaną od razu usunięte bez możliwości przywrócenia. Zatwierdzone lokale zostaną na mapie, ale nie będą już powiązane z tym kontem. Dane o płatnościach są przechowywane przez okres wymagany prawem.';

  @override
  String get deleteAccountDone => 'Konto zostało usunięte.';

  @override
  String get deleteAccountFailed =>
      'Nie udało się usunąć konta. Spróbuj ponownie za chwilę.';

  @override
  String get privacyPolicy => 'Prywatność';

  @override
  String get termsOfUse => 'Regulamin';

  @override
  String get support => 'Pomoc';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get adInquiry => 'Zapytanie o kupony i reklamy na Instagramie';

  @override
  String loggedInAs(String email) {
    return 'Zalogowano jako $email';
  }

  @override
  String get payTitle => 'Miejsce sponsorowane';

  @override
  String get chooseStore => 'Który lokal?';

  @override
  String get chooseProduct => 'Produkt';

  @override
  String get duration => 'Okres';

  @override
  String monthsN(int n) {
    return '$n mies.';
  }

  @override
  String perMonth(String price) {
    return '$price/mies.';
  }

  @override
  String total(String amount) {
    return 'Razem $amount';
  }

  @override
  String get payNow => 'Zapłać';

  @override
  String get payOpening =>
      'Strona płatności otworzyła się w przeglądarce. Wróć tutaj po zakończeniu.';

  @override
  String get payWaiting => 'Czekamy na płatność…';

  @override
  String get payDone => 'Opłacono. Twoje miejsce sponsorowane jest aktywne.';

  @override
  String payFailed(String reason) {
    return 'Płatność nieudana: $reason';
  }

  @override
  String get payNeedStore =>
      'Najpierw zarejestruj lokal i poczekaj na zatwierdzenie.';

  @override
  String get payTestNote => 'Tryb testowy – bez rzeczywistego obciążenia.';

  @override
  String get priceOnRequest => 'Na zapytanie';

  @override
  String get sponsorExplain =>
      'Lokale sponsorowane są pierwsze w wyszukiwaniu i w zakładce „Dla Ciebie”, zawsze z oznaczeniem „Sponsorowane”. Nie mają wpływu na oceny gości.';

  @override
  String get searchHint => 'Lokal, danie, okolica lub stacja';

  @override
  String get placesHeader => 'Miejsca';

  @override
  String get storesHeader => 'Lokale';

  @override
  String get noStoresYet => 'Brak pasujących lokali';

  @override
  String searchNothing(String q) {
    return 'Brak wyników dla „$q”';
  }

  @override
  String get filterHonbap => 'Jedzenie solo';

  @override
  String get filterHonsul => 'Picie solo';

  @override
  String get reset => 'Wyczyść';

  @override
  String get registerMyStore => 'Zarejestruj mój lokal';

  @override
  String get sponsored => 'Sponsorowane';

  @override
  String get visitedBefore => 'Już odwiedzony';

  @override
  String menuMatch(String menu) {
    return 'Danie: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Dodaj Naver Map Client ID, aby zobaczyć tu mapę.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Obietnica solo';

  @override
  String get soloMenu => 'Danie dla jednej osoby';

  @override
  String get approx => 'ok. ';

  @override
  String get estimateNote =>
      'Ceny oznaczone „ok.” są szacunkowe i nie zostały jeszcze potwierdzone przez lokal. Rzeczywiste ceny mogą się różnić.';

  @override
  String get ourRatings => 'Oceny gości';

  @override
  String get naverReviews => 'Opinie w Naver';

  @override
  String get directions => 'Trasa';

  @override
  String get didYouVisit => 'Byłeś/aś tu?';

  @override
  String get myRating => 'Moja ocena (dotknij, aby zmienić)';

  @override
  String get markVisited => 'Oznacz jako odwiedzony';

  @override
  String get markedVisited => 'Odwiedzony (dotknij, aby usunąć)';

  @override
  String get visitedSaved => 'Zapisano jako odwiedzony';

  @override
  String get visitedRemoved => 'Usunięto wizytę';

  @override
  String get reportButton => 'Nieprzyjazny dla solo lub zamknięty';

  @override
  String get reportWhat => 'Co było nie tak?';

  @override
  String reportDone(String reason, int n) {
    return 'Zgłoszono ($reason, łącznie zgłoszeń: $n). Sprawdzimy i zaktualizujemy.';
  }

  @override
  String get preCertCandidate =>
      'Jeszcze bez certyfikatu. Pokazany jako kandydat, bo ludzie szukają go hasłem „jedzenie solo”. Jeśli to błąd, daj nam znać poniżej.';

  @override
  String get preCertFranchise =>
      'Jeszcze bez certyfikatu, ale często jada się tu w pojedynkę.';

  @override
  String get seat => 'Miejsce';

  @override
  String get seatPromise => 'Siadaj, gdzie chcesz';

  @override
  String get meal => 'Posiłek';

  @override
  String get mealPromise => 'Pełna porcja dla jednej osoby';

  @override
  String get sameForSolo => 'Zamówienia dla jednej osoby podawane tak samo';

  @override
  String get service => 'Obsługa';

  @override
  String get servicePromise => 'Bez presji';

  @override
  String headsUp(Object note) {
    return 'Uwaga: $note';
  }

  @override
  String get noRatingsYet => 'Brak ocen';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · ocen: $n';
  }

  @override
  String howWasIt(String name) {
    return 'Jak oceniasz $name?';
  }

  @override
  String get tapOnce => 'Wystarczy jedno dotknięcie. Za pierwszą ocenę 100p.';

  @override
  String get later => 'Później';

  @override
  String get recTitle => 'Gdzie dziś zjesz w pojedynkę?';

  @override
  String get recSub =>
      'W promieniu 3 km bierzemy pod uwagę Twój zwykły przedział cen, odległość, oceny i miejsca, w których już byłeś/aś.';

  @override
  String get surpriseButton => 'Zaskocz mnie';

  @override
  String get byScore => 'Wg punktów';

  @override
  String get all => 'Wszystkie';

  @override
  String recError(String error) {
    return 'Nie udało się wczytać propozycji: $error';
  }

  @override
  String get recEmpty => 'W pobliżu nie ma jeszcze zarejestrowanych lokali';

  @override
  String get profileTitle =>
      'Zobacz, gdzie chodzą osoby podobne do Ciebie (opcjonalnie)';

  @override
  String get similarTooltip => 'Propozycje od podobnych osób';

  @override
  String soloMenuPrice(String price) {
    return 'danie dla jednej osoby ok. $price';
  }

  @override
  String get myTitle => 'Mój dziennik solo';

  @override
  String get points => 'Punkty';

  @override
  String get ratings => 'Oceny';

  @override
  String get visits => 'Odwiedzone';

  @override
  String get badge => 'Odznaka';

  @override
  String get notYet => 'brak';

  @override
  String get pointsNote =>
      '100p za pierwszą ocenę każdego lokalu, odznaki i bonusy przy 5 · 20 · 50 ocenach.';

  @override
  String get favorites => 'Moje ulubione (👍 i wyżej)';

  @override
  String get favoritesEmpty =>
      'Na razie pusto. Daj 👍 odwiedzonemu lokalowi, a pojawi się tutaj.';

  @override
  String get notAgain => 'Nigdy więcej';

  @override
  String get visitsHeader => 'Odwiedzone (automatycznie przez GPS)';

  @override
  String get visitsNote =>
      'Zapisywane przy otwartej aplikacji, według najbliższego lokalu. Złe miejsce? Dotknij ✕ – zostanie usunięte także z serwera.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'ręcznie';

  @override
  String get areYouOwner => 'Jesteś właścicielem lokalu?';

  @override
  String get ownerArea => 'Strona właściciela';

  @override
  String get adRequest => 'Zamów reklamę';

  @override
  String get registerTitle => 'Zarejestruj mój lokal';

  @override
  String get myRegistrations => 'Moje wnioski';

  @override
  String get promise3 => 'Trzy obietnice solo';

  @override
  String get promise3Body =>
      '① Goście w pojedynkę mile widziani przy każdym stoliku ② Pełna porcja dla jednej osoby (różnice podane z góry) ③ Bez presji';

  @override
  String get storeName => 'Nazwa lokalu';

  @override
  String get phoneOptional => 'Telefon (opcjonalnie)';

  @override
  String get kind => 'Rodzaj';

  @override
  String get cuisinesMulti => 'Kuchnia (można kilka)';

  @override
  String get drinksMulti => 'Napoje (można kilka)';

  @override
  String get seatQuestion =>
      'Miejsca – czy w godzinach szczytu możecie poprosić gości w pojedynkę o dosiadkę?';

  @override
  String get shareNoteHint =>
      'Kiedy i przy których stolikach (np. lunch w dni robocze, stoliki 4-osobowe)';

  @override
  String get soloNoteHint =>
      'Co się zmienia przy zamówieniu dla jednej osoby (np. 4 przystawki → 3). Zostaw puste, jeśli nic';

  @override
  String get bizDocRequired =>
      'Zdjęcie zaświadczenia o działalności (wymagane)';

  @override
  String get bizDocNote =>
      'Zdjęcie jest przesyłane i automatycznie odczytywane na naszym serwerze (numer rejestracyjny, nazwa, właściciel), a następnie porównywane z danymi koreańskiego urzędu skarbowego (NTS). Jest przechowywane prywatnie, używane tylko do tej weryfikacji i usuwane razem z kontem.';

  @override
  String get bizDocUpload => 'Prześlij zaświadczenie o działalności';

  @override
  String get menuPhotosOptional => 'Zdjęcia menu (opcjonalnie, kilka)';

  @override
  String get menuPhotosNote =>
      'Odczytujemy nazwy dań i ceny na potrzeby „dania dla jednej osoby” i propozycji.';

  @override
  String get submitRegister => 'Wyślij';

  @override
  String get registering => 'Przesyłanie…';

  @override
  String get registerFree =>
      'Rejestracja jest bezpłatna. Gdy lokal zbierze określoną liczbę ocen, możemy wprowadzić opłatę – poinformujemy o tym z wyprzedzeniem.';

  @override
  String get needNameAndDoc =>
      'Nazwa lokalu i zdjęcie zaświadczenia o działalności są wymagane';

  @override
  String get accepted => 'Przyjęto';

  @override
  String get acceptedBody =>
      'Sprawdzamy zaświadczenie o działalności – zwykle lokal pojawia się w ciągu kilku minut. Wynik znajdziesz poniżej w „Moich wnioskach”.';

  @override
  String registerFailed(String error) {
    return 'Nie udało się wysłać: $error';
  }

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get fromGallery => 'Wybierz z galerii';

  @override
  String get regApproved => 'Zatwierdzono · na mapie';

  @override
  String regRejected(String reason) {
    return 'Odrzucono · $reason';
  }

  @override
  String get regError => 'Sprawdzanie (ponowna próba po błędzie)';

  @override
  String get regPending => 'Sprawdzanie · zwykle kilka minut';

  @override
  String get adTitle => 'Zamów reklamę';

  @override
  String get adWhich => 'Jakiej reklamy potrzebujesz?';

  @override
  String get adPlanTopLocal => 'Miejsce sponsorowane w okolicy';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 pobliskich lokali na zmianę na górze „Co zjeść?” i wyszukiwania. Najtańsza opcja.';

  @override
  String get adPlanTopSolo => 'Wyłączne miejsce sponsorowane';

  @override
  String get adPlanTopSoloDesc =>
      'Tylko Twój lokal na górze wyszukiwania i zakładki „Dla Ciebie”, z oznaczeniem „Sponsorowane”.';

  @override
  String get adPlanCoupon => 'Kupon rabatowy';

  @override
  String get adPlanCouponDesc =>
      'Kupon na stronie lokalu, który goście realizują za punkty z ocen.';

  @override
  String get adPlanInsta => 'Lokalne reklamy na Instagramie';

  @override
  String get adPlanInstaDesc =>
      'Przygotujemy i poprowadzimy dla Ciebie kampanię na Instagramie kierowaną na okolicę.';

  @override
  String get period => 'Okres';

  @override
  String get contact => 'Kontakt (telefon lub e-mail)';

  @override
  String get noteOptional => 'Uwagi (opcjonalnie)';

  @override
  String get submit => 'Wyślij';

  @override
  String get sending => 'Wysyłanie…';

  @override
  String get adNote =>
      'Lokale sponsorowane mają oznaczenie „Sponsorowane” i nigdy nie są mieszane z ocenami gości ani rankingiem certyfikatów. Cenę podamy telefonicznie.';

  @override
  String get adAccepted => 'Wysłano zgłoszenie';

  @override
  String get adAcceptedBody =>
      'Skontaktujemy się w ciągu doby, aby ustalić cenę i datę startu, i wtedy wyjaśnimy płatność.';

  @override
  String get adNeedNameContact => 'Podaj nazwę lokalu i dane kontaktowe';

  @override
  String adFailed(String error) {
    return 'Nie udało się wysłać: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certyfikat: $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marka partnerska · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Przyjazny solo';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Niezweryfikowany';
  }

  @override
  String get myLocation => 'Moja lokalizacja';

  @override
  String get locationDenied =>
      'Dostęp do lokalizacji jest wyłączony, więc nie możemy Cię znaleźć. Włącz go w Ustawieniach.';

  @override
  String get locationOff =>
      'Usługi lokalizacji są wyłączone. Włącz je w Ustawieniach.';

  @override
  String get locationFailed =>
      'Nie udało się ustalić lokalizacji. Spróbuj ponownie za chwilę.';

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get findNearby => 'Znajdź lokale w pobliżu';

  @override
  String get noStoresHint => 'Przesuń mapę lub użyj mniejszej liczby filtrów.';

  @override
  String get deleteMyData => 'Usuń wszystkie moje dane';

  @override
  String get deleteMyDataBody =>
      'Twoje oceny, wizyty, punkty, płeć i przedział wiekowy zostaną usunięte z naszego serwera bez możliwości przywrócenia.';

  @override
  String get deleteMyDataDone => 'Wszystkie Twoje dane zostały usunięte.';

  @override
  String get loadFailed => 'Nie udało się wczytać. Sprawdź połączenie.';

  @override
  String get ownerSignIn => 'Logowanie dla właścicieli';

  @override
  String get ownerGate =>
      'Zaloguj się, aby zarejestrować lokal i nim zarządzać. Rejestracja jest bezpłatna.';

  @override
  String get agreeTerms => 'Akceptuję Regulamin i Politykę prywatności';

  @override
  String get needAgree => 'Zaakceptuj Regulamin i Politykę prywatności.';

  @override
  String get soloMainLegend => '👍 = dobre danie główne dla jednej osoby';

  @override
  String get noRatingsHint => 'Brak ocen. Jeśli tu byłeś/aś, dodaj pierwszą.';

  @override
  String get navDefault => 'Mapy';

  @override
  String get tooMany => 'Zbyt wiele żądań. Spróbuj ponownie później.';

  @override
  String get reachWalk => 'Pieszo';

  @override
  String reachCar(int n) {
    return 'Autem $n min';
  }

  @override
  String get reachCarHour => 'Autem 1 godz.';

  @override
  String etaCar(int n) {
    return '~$n min autem';
  }

  @override
  String etaWalk(int n) {
    return '~$n min pieszo';
  }

  @override
  String get navTransit => 'Komunikacja i pieszo';

  @override
  String get navCar => 'Samochód (nawigacja)';

  @override
  String get partnerRequest => 'Poproś o partnerstwo';

  @override
  String get partnerTitle => 'Wniosek o partnerstwo';

  @override
  String get partnerIntro =>
      'Lokale, które obiecają trzy zasady, otrzymują oznaczenie „certyfikat: przyjazny solo” i naklejkę na drzwi. Na razie jest to bezpłatne. Potrzebne jest tylko zdjęcie zaświadczenia o działalności. Odczytamy z niego nazwę i adres lokalu.';

  @override
  String get partnerP1 =>
      'Miejsca – goście w pojedynkę mogą zająć każde wolne miejsce. Jeśli możemy poprosić o dosiadkę, mówimy o tym z góry.';

  @override
  String get partnerP2 =>
      'Porcje – przyjmujemy zamówienia dla jednej osoby. Różnice podajemy w menu i w aplikacji.';

  @override
  String get partnerP3 =>
      'Obsługa – bez presji, bez poganiania, takie samo przyjęcie.';

  @override
  String get partnerPhone => 'Telefon';

  @override
  String get partnerContact => 'Osoba kontaktowa';

  @override
  String get partnerNote => 'Uwagi (opcjonalnie)';

  @override
  String get partnerSubmit => 'Wyślij wniosek';

  @override
  String get partnerNeedAgree => 'Zaakceptuj wszystkie trzy zasady.';

  @override
  String partnerDone(String no) {
    return 'Numer wniosku $no\nNasz zespół go sprawdzi i zatwierdzi. Podaj ten numer, kontaktując się z nami.';
  }

  @override
  String get partnersHeader => 'Wnioski o partnerstwo';

  @override
  String get partnerPending => 'W trakcie weryfikacji';

  @override
  String get partnerApproved => 'Zatwierdzono';

  @override
  String partnerRejected(String reason) {
    return 'Wstrzymano: $reason';
  }

  @override
  String get partnerFailed =>
      'Nie udało się wysłać wniosku. Spróbuj ponownie za chwilę.';

  @override
  String get partnerBizDoc => 'Zaświadczenie o działalności';

  @override
  String get partnerBizHint => 'Zrób zdjęcie na wprost, aby tekst był wyraźny.';

  @override
  String get partnerNeedDoc => 'Dodaj zdjęcie zaświadczenia i numer telefonu.';

  @override
  String get qrLink => 'Połącz naklejki QR';

  @override
  String get qrIntro =>
      'Przyklej naklejkę, a potem zeskanuj ją tutaj, aby połączyć ją z tym lokalem. Przy naklejkach na stoliki najpierw wybierz numer; po każdym skanie zwiększa się o jeden.';

  @override
  String get qrDoor => 'Drzwi';

  @override
  String get qrTable => 'Stolik';

  @override
  String get qrCodeHint => '6-znakowy kod naklejki (jeśli aparat nie działa)';

  @override
  String get qrLinkManual => 'Połącz kodem';

  @override
  String get qrNone => 'Brak połączonych naklejek.';

  @override
  String get qrFail => 'Nie udało się połączyć. Sprawdź kod naklejki.';

  @override
  String qrLinked(String where, String code) {
    return 'Połączono: $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Stolik $n';
  }

  @override
  String qrScans(String n, String m) {
    return 'Skany: $n · $m w 30 dni';
  }

  @override
  String get travelerMode => 'Tryb podróżnika';

  @override
  String get travelerHint =>
      'Najpierw lokalne specjały, potem koreańskie dania najczęściej opisywane na blogach kulinarnych.';

  @override
  String get googleReviews => 'Opinie w Mapach Google';

  @override
  String get countryLabel => 'Skąd jesteś? (opcjonalnie)';

  @override
  String get ratingsByCountry => 'Oceny według narodowości';

  @override
  String dishFind(String name) {
    return 'Znajdź lokale z daniem $name';
  }

  @override
  String get dishKnownFor => 'Znany z';

  @override
  String get dishKoreanName => 'Nazwa koreańska';

  @override
  String get dishGuess =>
      'Ustalone na podstawie nazwy i kategorii lokalu, więc rzeczywiste menu może się różnić.';

  @override
  String get partnerStoreName => 'Nazwa lokalu';

  @override
  String get partnerBizLater =>
      'Zaświadczenia o działalności nie musisz dodawać teraz — możesz to zrobić później.';

  @override
  String get partnerNeedName => 'Podaj nazwę lokalu i numer telefonu.';

  @override
  String get partnerAddBiz => 'Dodaj zaświadczenie o działalności';

  @override
  String get partnerAddMenu => 'Dodaj zdjęcia menu';

  @override
  String get partnerAttached => 'Przesłano.';

  @override
  String get closedNow => 'Zamknięte';

  @override
  String get openOnly => 'Pokaż tylko otwarte miejsca';

  @override
  String showClosed(int n) {
    return 'Pokaż też zamknięte miejsca: $n';
  }

  @override
  String continueWith(String name) {
    return 'Kontynuuj z $name';
  }

  @override
  String get orEmail => 'lub użyj e-maila';

  @override
  String get socialAgree =>
      'Kontynuując, akceptujesz Regulamin i Politykę prywatności.';

  @override
  String get loginCancelled => 'Logowanie zostało anulowane.';

  @override
  String get viewAsGuest => 'Zobacz widok gościa';

  @override
  String get ownerAlsoGuest =>
      'Konto właściciela działa też jako konto gościa — karty Szukaj, Propozycje i Mój dziennik są do Twojej dyspozycji.';

  @override
  String get menuManage => 'Menu i tłumaczenie';

  @override
  String get menuIntro =>
      'Dodaj dania i ceny. Każdą nazwę sprawdzamy w naszym słowniku potraw i pokazujemy gościom w 30 językach.';

  @override
  String get menuAdd => 'Dodaj pozycję';

  @override
  String get menuEdit => 'Edytuj pozycję';

  @override
  String get menuName => 'Nazwa (po koreańsku)';

  @override
  String get menuPrice => 'Cena (wony)';

  @override
  String get menuEnName => 'Nazwa angielska (opcjonalnie)';

  @override
  String get menuEnHint =>
      'Wypełnij, jeśli tłumaczenie jest błędne lub go brakuje.';

  @override
  String get menuSolo => 'Dla jednej osoby';

  @override
  String get menuSide => 'Dodatek lub napój';

  @override
  String get menuSave => 'Zapisz i przetłumacz';

  @override
  String get menuSaved => 'Zapisano.';

  @override
  String get menuUnsaved => 'Masz niezapisane zmiany.';

  @override
  String get menuEmpty => 'Brak pozycji. Dodaj pierwsze danie.';

  @override
  String get menuPreviewLang => 'Język podglądu';

  @override
  String get menuHowDict => 'Słownik';

  @override
  String get menuHowPart => 'Sprawdź';

  @override
  String get menuHowOwner => 'Twój tekst';

  @override
  String get menuHowRoman => 'Tylko brzmienie';

  @override
  String get menuHowHelp =>
      'Pozycji oznaczonych „Sprawdź” lub „Tylko brzmienie” nie znaleziono dokładnie w słowniku. Stuknij pozycję i dodaj nazwę angielską.';

  @override
  String get menuOpenGuest => 'Menu dla gości';

  @override
  String get menuOpenPrint => 'Drukuj menu (PDF)';

  @override
  String get menuNeedQr =>
      'Najpierw utwórz QR — menu otwiera się z jego linku.';

  @override
  String get menuBadInput => 'Wpisz nazwę i cenę.';

  @override
  String menuSaveFail(String reason) {
    return 'Nie udało się zapisać. $reason';
  }

  @override
  String get menuDelete => 'Usuń';

  @override
  String get menuDone => 'Gotowe';

  @override
  String get qrMake => 'Utwórz QR';

  @override
  String get qrMakeIntro =>
      'Utwórz QR na drzwi lub na każdy stolik i wydrukuj samodzielnie. Goście skanują go, by przeczytać menu w swoim języku.';

  @override
  String qrMakeButton(String where) {
    return 'Utwórz QR: $where';
  }

  @override
  String get qrMadeNone => 'Nie ma jeszcze QR.';

  @override
  String get qrOpenImage => 'Otwórz obraz QR';

  @override
  String get qrCopy => 'Kopiuj link';

  @override
  String get qrCopied => 'Skopiowano.';

  @override
  String get qrMakeFail => 'Nie udało się utworzyć QR. Spróbuj ponownie.';
}
