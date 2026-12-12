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
  String get tabRecommend => 'Dla ciebie';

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
  String get retry => 'Ponów';

  @override
  String get onboardTitle => 'Tylko miejsca, gdzie dobrze jest przyjść samemu';

  @override
  String get onboardSub => 'Certyfikowane lokale obiecały te trzy rzeczy. Pozostałe to kandydaci, którzy wydają się dobrzy dla osób przychodzących w pojedynkę.';

  @override
  String get principleSeatTitle => 'Dowolne miejsce';

  @override
  String get principleSeatBody => 'Także w pojedynkę możesz usiąść przy wolnym stoliku dla 2 lub 4 osób. Lokale, które mogą poprosić o dosiadkę, mówią o tym z góry.';

  @override
  String get principleMealTitle => 'Porządna porcja dla jednej osoby';

  @override
  String get principleMealBody => 'Można zamówić dla jednej osoby. Lokale, które podają wtedy mniej dodatków, mówią o tym z góry.';

  @override
  String get principleRespectTitle => 'Bez presji';

  @override
  String get principleRespectBody => 'Nikt cię nie pogania ani nie każe się przesiadać.';

  @override
  String get onboardLocation => 'Gdy zezwolisz na lokalizację, polecimy lokale w pobliżu. Gdy aplikacja jest otwarta, a ty spędzisz ponad 10 minut przy lokalu, zapiszemy go jako „odwiedzony”. Wizyty możesz w każdej chwili usunąć w dzienniku.';

  @override
  String get start => 'Zaczynamy';

  @override
  String get roleTitle => 'Jak chcesz korzystać z aplikacji?';

  @override
  String get roleCustomer => 'Zacznij jako gość';

  @override
  String get roleCustomerBody => 'Bez rejestracji. Oceny i wizyty są zapisywane na serwerze tylko pod anonimowym ID urządzenia i możesz je wszystkie usunąć w dzienniku.';

  @override
  String get roleOwner => 'Logowanie / rejestracja właściciela';

  @override
  String get roleOwnerBody => 'Zarejestruj lokal na podstawie zaświadczenia o rejestracji działalności i wykup miejsca sponsorowane.';

  @override
  String get ownerLoginTitle => 'Logowanie właściciela';

  @override
  String get ownerSignupTitle => 'Rejestracja właściciela';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Hasło';

  @override
  String get passwordHint => 'Co najmniej 8 znaków';

  @override
  String get ownerName => 'Imię i nazwisko lub nazwa lokalu';

  @override
  String get phone => 'Telefon';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get switchToSignup => 'Nie mam konta · Rejestracja';

  @override
  String get switchToLogin => 'Mam już konto · Logowanie';

  @override
  String get loginFailed => 'Nieprawidłowy e-mail lub hasło';

  @override
  String get emailExists => 'Ten e-mail jest już zarejestrowany';

  @override
  String authFailed(String error) {
    return 'Nie udało się zalogować: $error';
  }

  @override
  String get ownerTerms => 'Rejestrując się, zgadzasz się na sprawdzenie danych firmy w koreańskim urzędzie skarbowym.';

  @override
  String get ownerHomeTitle => 'Właściciel';

  @override
  String get howItWorks => 'Zarejestruj lokal (za darmo) → zaświadczenie o działalności zostanie sprawdzone automatycznie → po zatwierdzeniu lokal pojawi się na mapie jako certyfikowany dla osób jedzących w pojedynkę.';

  @override
  String get myStores => 'Moje lokale';

  @override
  String get noStores => 'Nie masz jeszcze lokali. Prześlij zdjęcie zaświadczenia o rejestracji działalności, a w ciągu kilku minut pojawisz się na mapie.';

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
  String get notSponsored => 'Niesponsorowane';

  @override
  String get registrationsHeader => 'Zgłoszenia rejestracji';

  @override
  String get ordersHeader => 'Płatności';

  @override
  String get orderPaid => 'Opłacone';

  @override
  String get orderPending => 'Nieopłacone';

  @override
  String get orderFailed => 'Nieudane';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountBody => 'E-mail, hasło, imię, numer telefonu, zgłoszenia rejestracji (wraz ze zdjęciami zaświadczenia i menu) oraz zgłoszenia reklamowe zostaną od razu usunięte bez możliwości przywrócenia. Zatwierdzone lokale zostaną na mapie, ale nie będą już powiązane z tym kontem. Historia płatności jest przechowywana przez okres wymagany prawem.';

  @override
  String get deleteAccountDone => 'Konto zostało usunięte.';

  @override
  String get deleteAccountFailed => 'Nie udało się usunąć konta. Spróbuj ponownie za chwilę.';

  @override
  String get privacyPolicy => 'Prywatność';

  @override
  String get termsOfUse => 'Regulamin';

  @override
  String get support => 'Pomoc';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get adInquiry => 'Kupony i reklamy na Instagramie';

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
    return 'Do zapłaty $amount';
  }

  @override
  String get payNow => 'Zapłać';

  @override
  String get payOpening => 'Strona płatności otworzyła się w przeglądarce. Po zakończeniu wróć tutaj.';

  @override
  String get payWaiting => 'Sprawdzanie płatności…';

  @override
  String get payDone => 'Opłacono. Twoje miejsce sponsorowane jest aktywne.';

  @override
  String payFailed(String reason) {
    return 'Płatność nieudana: $reason';
  }

  @override
  String get payNeedStore => 'Najpierw zarejestruj lokal i poczekaj na zatwierdzenie.';

  @override
  String get payTestNote => 'Tryb płatności testowych — bez prawdziwego obciążenia.';

  @override
  String get priceOnRequest => 'Na zapytanie';

  @override
  String get sponsorExplain => 'Lokale sponsorowane są wyświetlane jako pierwsze w wyszukiwaniu i w „Dla ciebie”, zawsze z oznaczeniem „Sponsorowane”. Nigdy nie mieszamy ich z ocenami gości.';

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
  String get visitedBefore => 'Odwiedzone';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey => 'Dodaj Client ID mapy Naver, aby zobaczyć tu mapę.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Obietnica solo';

  @override
  String get soloMenu => 'Menu dla jednej osoby';

  @override
  String get approx => 'ok.';

  @override
  String get estimateNote => 'Ceny z „ok.” to szacunki jeszcze niepotwierdzone przez lokal. Rzeczywista cena może się różnić.';

  @override
  String get ourRatings => 'Oceny gości';

  @override
  String get naverReviews => 'Opinie w Naver';

  @override
  String get directions => 'Trasa';

  @override
  String get didYouVisit => 'Odwiedzone?';

  @override
  String get myRating => 'Moja ocena (dotknij, aby zmienić)';

  @override
  String get markVisited => 'Oznacz jako odwiedzone';

  @override
  String get markedVisited => 'Odwiedzone (dotknij, aby usunąć)';

  @override
  String get visitedSaved => 'Zapisano jako odwiedzone';

  @override
  String get visitedRemoved => 'Usunięto wizytę';

  @override
  String get reportButton => 'Nie dla osób solo albo zamknięte';

  @override
  String get reportWhat => 'Co było nie tak?';

  @override
  String reportDone(String reason, int n) {
    return 'Zgłoszono ($reason, łącznie $n). Sprawdzimy i zaktualizujemy.';
  }

  @override
  String get preCertCandidate => 'Jeszcze bez certyfikatu. Pokazujemy jako kandydata, bo ludzie szukają tego miejsca, by zjeść lub wypić w pojedynkę. Jeśli to błąd, daj znać poniżej.';

  @override
  String get preCertFranchise => 'Jeszcze bez certyfikatu, ale goście w pojedynkę są tu częstym widokiem.';

  @override
  String get seat => 'Miejsce';

  @override
  String get seatPromise => 'Siadaj, gdzie chcesz';

  @override
  String get meal => 'Posiłek';

  @override
  String get mealPromise => 'Porządna porcja dla jednej osoby';

  @override
  String get sameForSolo => 'Zamówienia dla jednej osoby wyglądają tak samo';

  @override
  String get service => 'Obsługa';

  @override
  String get servicePromise => 'Bez presji';

  @override
  String get headsUp => 'Uwaga: {note}';

  @override
  String get noRatingsYet => 'Brak ocen';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · ocen: $n';
  }

  @override
  String howWasIt(String name) {
    return 'Jak było w $name?';
  }

  @override
  String get tapOnce => 'Wystarczy jedno dotknięcie. Pierwsza ocena to 100p.';

  @override
  String get later => 'Później';

  @override
  String get recTitle => 'Gdzie dziś zjesz w pojedynkę?';

  @override
  String get recSub => 'W promieniu 3 km bierzemy pod uwagę twój zwykły przedział cenowy, odległość, oceny i odwiedzone miejsca.';

  @override
  String get surpriseButton => 'Zaskocz mnie';

  @override
  String get byScore => 'Wg oceny';

  @override
  String get all => 'Wszystko';

  @override
  String recError(String error) {
    return 'Nie udało się wczytać poleceń: $error';
  }

  @override
  String get recEmpty => 'W pobliżu nie ma jeszcze zarejestrowanych lokali';

  @override
  String get profileTitle => 'Zobacz, dokąd chodzą osoby podobne do ciebie (opcjonalnie)';

  @override
  String get similarTooltip => 'Polecenia od osób podobnych do mnie';

  @override
  String soloMenuPrice(String price) {
    return 'menu dla jednej osoby ok. $price';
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
  String get pointsNote => '100p za pierwszą ocenę każdego lokalu, odznaki i bonusy przy 5 · 20 · 50 ocenach.';

  @override
  String get favorites => 'Moje stałe miejsca (👍 i wyżej)';

  @override
  String get favoritesEmpty => 'Na razie nic. Daj 👍 odwiedzonemu lokalowi, a pojawi się tutaj.';

  @override
  String get notAgain => 'Nigdy więcej';

  @override
  String get visitsHeader => 'Odwiedzone (automatycznie przez GPS)';

  @override
  String get visitsNote => 'Zapisywane, gdy aplikacja jest otwarta, według najbliższego lokalu. Złe miejsce? Dotknij ✕ — zostanie usunięte także z serwera.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'ręcznie';

  @override
  String get areYouOwner => 'Masz lokal?';

  @override
  String get ownerArea => 'Strona właściciela';

  @override
  String get adRequest => 'Zamów reklamę';

  @override
  String get registerTitle => 'Zarejestruj mój lokal';

  @override
  String get myRegistrations => 'Moje zgłoszenia';

  @override
  String get promise3 => 'Trzy obietnice dla gości solo';

  @override
  String get promise3Body => '① Goście solo mile widziani przy każdym stoliku ② Porządna porcja dla jednej osoby (zmiany zapowiadamy z góry) ③ Bez presji';

  @override
  String get storeName => 'Nazwa lokalu';

  @override
  String get phoneOptional => 'Telefon (opcjonalnie)';

  @override
  String get kind => 'Rodzaj';

  @override
  String get cuisinesMulti => 'Kuchnia (można kilka)';

  @override
  String get drinksMulti => 'Alkohole (można kilka)';

  @override
  String get seatQuestion => 'Miejsca — czy w godzinach szczytu możesz poprosić gości solo o dosiadkę?';

  @override
  String get shareNoteHint => 'Kiedy i które stoliki (np. lunch w dni robocze, stoliki 4-osobowe)';

  @override
  String get soloNoteHint => 'Co się zmienia przy zamówieniu dla jednej osoby (np. 4 dodatki → 3). Zostaw puste, jeśli nic';

  @override
  String get bizDocRequired => 'Zdjęcie zaświadczenia o rejestracji działalności (wymagane)';

  @override
  String get bizDocNote => 'Zdjęcie jest przesyłane i automatycznie odczytywane na naszym serwerze (numer rejestracyjny, nazwa, właściciel), a potem porównywane z danymi koreańskiego urzędu skarbowego. Przechowujemy je prywatnie, używamy tylko do tej weryfikacji i usuwamy razem z kontem.';

  @override
  String get bizDocUpload => 'Prześlij zaświadczenie';

  @override
  String get menuPhotosOptional => 'Zdjęcia menu (opcjonalnie, kilka)';

  @override
  String get menuPhotosNote => 'Odczytujemy dania i ceny na potrzeby „menu dla jednej osoby” i poleceń.';

  @override
  String get submitRegister => 'Wyślij zgłoszenie';

  @override
  String get registering => 'Przesyłanie…';

  @override
  String get registerFree => 'Rejestracja jest bezpłatna. Gdy lokal zbierze określoną liczbę ocen, możemy wprowadzić opłatę — powiadomimy o tym wcześniej.';

  @override
  String get needNameAndDoc => 'Nazwa lokalu i zdjęcie zaświadczenia są wymagane';

  @override
  String get accepted => 'Przyjęto';

  @override
  String get acceptedBody => 'Sprawdzamy zaświadczenie i zwykle w ciągu kilku minut lokal pojawia się na mapie. Wynik zobaczysz poniżej w „Moje zgłoszenia”.';

  @override
  String registerFailed(String error) {
    return 'Nie udało się wysłać: $error';
  }

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get fromGallery => 'Wybierz z galerii';

  @override
  String get regApproved => 'Zatwierdzone · na mapie';

  @override
  String regRejected(String reason) {
    return 'Odrzucone · $reason';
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
  String get adPlanTopLocal => 'Wspólne miejsce w okolicy';

  @override
  String get adPlanTopLocalDesc => '5–10 lokali z tej samej okolicy wyświetla się na zmianę na górze „Co zjeść?” i wyników wyszukiwania. Najtaniej.';

  @override
  String get adPlanTopSolo => 'Wyłączne miejsce na górze';

  @override
  String get adPlanTopSoloDesc => 'Tylko twój lokal na górze wyszukiwania i „Dla ciebie”, z oznaczeniem „Sponsorowane”.';

  @override
  String get adPlanCoupon => 'Kupon rabatowy';

  @override
  String get adPlanCouponDesc => 'Kupon na stronie lokalu, który goście odbierają za punkty za opinie.';

  @override
  String get adPlanInsta => 'Lokalne reklamy na Instagramie';

  @override
  String get adPlanInstaDesc => 'Przygotujemy i poprowadzimy za ciebie kampanię na Instagramie skierowaną do twojej okolicy.';

  @override
  String get period => 'Okres';

  @override
  String get contact => 'Kontakt (telefon lub e-mail)';

  @override
  String get noteOptional => 'Wiadomość (opcjonalnie)';

  @override
  String get submit => 'Wyślij';

  @override
  String get sending => 'Wysyłanie…';

  @override
  String get adNote => 'Lokale sponsorowane mają oznaczenie „Sponsorowane” i nigdy nie są mieszane z ocenami gości ani rankingiem certyfikatów. Cenę podamy, gdy się skontaktujemy.';

  @override
  String get adAccepted => 'Wysłano zgłoszenie';

  @override
  String get adAcceptedBody => 'Skontaktujemy się w ciągu doby, by ustalić cenę i datę startu, i wtedy wyjaśnimy płatność.';

  @override
  String get adNeedNameContact => 'Podaj nazwę lokalu i kontakt';

  @override
  String adFailed(String error) {
    return 'Nie udało się wysłać: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certyfikat · $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marka partnerska · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind · OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Kandydat · $kind';
  }

  @override
  String get myLocation => 'Moja lokalizacja';

  @override
  String get locationDenied => 'Dostęp do lokalizacji jest wyłączony, więc nie możemy ustalić, gdzie jesteś. Zezwól na niego w Ustawieniach.';

  @override
  String get locationOff => 'Usługi lokalizacji są wyłączone. Włącz je w Ustawieniach.';

  @override
  String get locationFailed => 'Nie udało się ustalić lokalizacji. Spróbuj ponownie za chwilę.';

  @override
  String get openSettings => 'Otwórz Ustawienia';

  @override
  String get findNearby => 'Szukaj lokali w pobliżu';

  @override
  String get noStoresHint => 'Przesuń mapę lub użyj mniej filtrów.';

  @override
  String get deleteMyData => 'Usuń wszystkie moje dane';

  @override
  String get deleteMyDataBody => 'Twoje oceny, wizyty, punkty, płeć i przedział wiekowy zostaną usunięte z serwera bez możliwości przywrócenia.';

  @override
  String get deleteMyDataDone => 'Usunięto wszystkie twoje dane.';

  @override
  String get loadFailed => 'Nie udało się wczytać. Sprawdź połączenie.';

  @override
  String get ownerSignIn => 'Logowanie / rejestracja właściciela';

  @override
  String get ownerGate => 'Zaloguj się, aby zarejestrować lokal i nim zarządzać. Rejestracja jest bezpłatna.';

  @override
  String get agreeTerms => 'Akceptuję Regulamin i Politykę prywatności';

  @override
  String get needAgree => 'Zaakceptuj Regulamin i Politykę prywatności.';

  @override
  String get soloMainLegend => '👍 = dobre danie główne dla jednej osoby';

  @override
  String get noRatingsHint => 'Brak ocen. Jeśli znasz to miejsce, dodaj pierwszą.';

  @override
  String get navDefault => 'Mapy';

  @override
  String get tooMany => 'Zbyt wiele żądań. Spróbuj ponownie później.';

  @override
  String get tierCertified => 'Certyfikat';

  @override
  String get tierPartner => 'Marka partnerska';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Kandydat';

  @override
  String get kindHonbap => 'Jedzenie solo';

  @override
  String get kindHonsul => 'Picie solo';

  @override
  String get kindBoth => 'Jedzenie i picie';

  @override
  String get cuisineKorean => 'Koreańska';

  @override
  String get cuisineChinese => 'Chińska';

  @override
  String get cuisineJapanese => 'Japońska';

  @override
  String get cuisineWestern => 'Zachodnia';

  @override
  String get cuisineSnack => 'Koreańskie przekąski';

  @override
  String get cuisineMeat => 'Mięso i grill';

  @override
  String get cuisineChicken => 'Kurczak';

  @override
  String get cuisineBurgerPizza => 'Burgery i pizza';

  @override
  String get cuisineAsian => 'Azjatycka';

  @override
  String get cuisineCafe => 'Kawiarnia i desery';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Piwo';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Wino';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Koktajle';

  @override
  String get reportNoSolo => 'Nie dla osób solo';

  @override
  String get reportClosed => 'Zamknięte';

  @override
  String get reportMoved => 'Przeniesione';

  @override
  String get reportOther => 'Inne';

  @override
  String get shareNever => 'Bez dosiadania się';

  @override
  String get shareBusyHours => 'Dosiadka tylko w godzinach szczytu';

  @override
  String get shareSometimes => 'Możliwa prośba o dosiadkę';

  @override
  String get rateTwoDown => 'Nie wrócę';

  @override
  String get rateOneDown => 'Tylko z głodu, gdy nie ma innej opcji';

  @override
  String get rateOneUp => 'Będę tu stałym gościem';

  @override
  String get rateTwoUp => 'Przyprowadzę znajomych. Takie miejsca muszą przetrwać';

  @override
  String get rateTwoDownShort => 'Nie wrócę';

  @override
  String get rateOneDownShort => 'Gdy brak opcji';

  @override
  String get rateOneUpShort => 'Stałe miejsce';

  @override
  String get rateTwoUpShort => 'Ze znajomymi';

  @override
  String get genderF => 'Kobiety';

  @override
  String get genderM => 'Mężczyźni';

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
