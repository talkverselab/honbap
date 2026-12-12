// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Zoeken';

  @override
  String get tabRecommend => 'Voor jou';

  @override
  String get tabMy => 'Mijn logboek';

  @override
  String get tabOwner => 'Eigenaar';

  @override
  String get language => 'Taal';

  @override
  String get langSystem => 'Systeem';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Annuleren';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Sluiten';

  @override
  String get retry => 'Opnieuw';

  @override
  String get onboardTitle => 'Alleen plekken waar je alleen welkom bent';

  @override
  String get onboardSub => 'Gecertificeerde zaken hebben deze drie dingen beloofd. Andere zaken zijn kandidaten die geschikt lijken als je alleen gaat.';

  @override
  String get principleSeatTitle => 'Elke plek';

  @override
  String get principleSeatBody => 'Ook alleen mag je aan een tafel voor 2 of 4 zitten als die vrij is. Zaken die je misschien vragen een tafel te delen, zeggen dat vooraf.';

  @override
  String get principleMealTitle => 'Een volwaardige portie voor één';

  @override
  String get principleMealBody => 'Je kunt voor één persoon bestellen. Zaken die dan minder bijgerechten geven, zeggen dat vooraf.';

  @override
  String get principleRespectTitle => 'Geen gedoe';

  @override
  String get principleRespectBody => 'Niemand jaagt je op of vraagt je om te verkassen.';

  @override
  String get onboardLocation => 'Als je locatie toestaat, tippen we zaken in de buurt. Zolang de app open is, wordt een zaak als \"bezocht\" opgeslagen als je er langer dan 10 minuten in de buurt bent. Je kunt bezoeken altijd wissen in je logboek.';

  @override
  String get start => 'Aan de slag';

  @override
  String get roleTitle => 'Hoe ga je de app gebruiken?';

  @override
  String get roleCustomer => 'Starten als gast';

  @override
  String get roleCustomerBody => 'Zonder account. Beoordelingen en bezoeken worden op onze server bewaard onder een anoniem apparaat-ID, en je kunt ze allemaal wissen in je logboek.';

  @override
  String get roleOwner => 'Inloggen / aanmelden eigenaar';

  @override
  String get roleOwnerBody => 'Registreer je zaak met je bedrijfsregistratiebewijs en koop gesponsorde plekken.';

  @override
  String get ownerLoginTitle => 'Inloggen eigenaar';

  @override
  String get ownerSignupTitle => 'Aanmelden eigenaar';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Wachtwoord';

  @override
  String get passwordHint => 'Minstens 8 tekens';

  @override
  String get ownerName => 'Naam of naam van de zaak';

  @override
  String get phone => 'Telefoon';

  @override
  String get signIn => 'Inloggen';

  @override
  String get signUp => 'Aanmelden';

  @override
  String get switchToSignup => 'Nog geen account · Aanmelden';

  @override
  String get switchToLogin => 'Al een account · Inloggen';

  @override
  String get loginFailed => 'E-mail of wachtwoord klopt niet';

  @override
  String get emailExists => 'Dit e-mailadres is al geregistreerd';

  @override
  String authFailed(String error) {
    return 'Inloggen mislukt: $error';
  }

  @override
  String get ownerTerms => 'Door je aan te melden ga je ermee akkoord dat je bedrijfsgegevens worden gecontroleerd bij de Koreaanse belastingdienst.';

  @override
  String get ownerHomeTitle => 'Eigenaar';

  @override
  String get howItWorks => 'Registreer je zaak (gratis) → je bedrijfsregistratiebewijs wordt automatisch gecontroleerd → na goedkeuring staat je zaak op de kaart als gecertificeerd voor alleen eten.';

  @override
  String get myStores => 'Mijn zaken';

  @override
  String get noStores => 'Nog geen zaken. Upload een foto van je bedrijfsregistratiebewijs en binnen een paar minuten sta je op de kaart.';

  @override
  String get registerStore => 'Zaak registreren';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Gesponsorde plek kopen';

  @override
  String sponsoredUntil(String date) {
    return 'Gesponsord tot $date';
  }

  @override
  String get notSponsored => 'Niet gesponsord';

  @override
  String get registrationsHeader => 'Registratieaanvragen';

  @override
  String get ordersHeader => 'Betalingen';

  @override
  String get orderPaid => 'Betaald';

  @override
  String get orderPending => 'Niet betaald';

  @override
  String get orderFailed => 'Mislukt';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountBody => 'Je e-mail, wachtwoord, naam, telefoonnummer, registratieaanvragen (inclusief foto\'s van je bedrijfsregistratiebewijs en menukaart) en advertentieaanvragen worden direct gewist en zijn niet terug te halen. Goedgekeurde zaken blijven op de kaart, maar zijn niet meer aan dit account gekoppeld. Betalingsgegevens worden bewaard zolang de wet dat voorschrijft.';

  @override
  String get deleteAccountDone => 'Je account is verwijderd.';

  @override
  String get deleteAccountFailed => 'Account verwijderen is mislukt. Probeer het zo opnieuw.';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Voorwaarden';

  @override
  String get support => 'Hulp';

  @override
  String get signOut => 'Uitloggen';

  @override
  String get adInquiry => 'Info over coupons en Instagram-advertenties';

  @override
  String loggedInAs(String email) {
    return 'Ingelogd als $email';
  }

  @override
  String get payTitle => 'Gesponsorde plek';

  @override
  String get chooseStore => 'Welke zaak?';

  @override
  String get chooseProduct => 'Product';

  @override
  String get duration => 'Looptijd';

  @override
  String monthsN(int n) {
    return '$n mnd';
  }

  @override
  String perMonth(String price) {
    return '$price/mnd';
  }

  @override
  String total(String amount) {
    return 'Totaal $amount';
  }

  @override
  String get payNow => 'Betalen';

  @override
  String get payOpening => 'De betaalpagina is geopend in je browser. Kom hier terug als je klaar bent.';

  @override
  String get payWaiting => 'Betaling controleren…';

  @override
  String get payDone => 'Betaald. Je gesponsorde plek is actief.';

  @override
  String payFailed(String reason) {
    return 'Betaling mislukt: $reason';
  }

  @override
  String get payNeedStore => 'Registreer eerst een zaak en wacht op goedkeuring.';

  @override
  String get payTestNote => 'Testmodus: er wordt niets echt afgeschreven.';

  @override
  String get priceOnRequest => 'Op aanvraag';

  @override
  String get sponsorExplain => 'Gesponsorde zaken staan bovenaan bij zoeken en Voor jou, altijd met het label \"Gesponsord\". Ze worden nooit gemengd met beoordelingen van gasten.';

  @override
  String get searchHint => 'Zaak, gerecht, buurt of station';

  @override
  String get placesHeader => 'Plaatsen';

  @override
  String get storesHeader => 'Zaken';

  @override
  String get noStoresYet => 'Nog geen zaken die passen';

  @override
  String searchNothing(String q) {
    return 'Geen resultaten voor \"$q\"';
  }

  @override
  String get filterHonbap => 'Alleen eten';

  @override
  String get filterHonsul => 'Alleen drinken';

  @override
  String get reset => 'Wissen';

  @override
  String get registerMyStore => 'Mijn zaak registreren';

  @override
  String get sponsored => 'Gesponsord';

  @override
  String get visitedBefore => 'Al geweest';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey => 'Voeg de Naver Map Client ID toe om hier de kaart te zien.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Solobelofte';

  @override
  String get soloMenu => 'Menu voor één';

  @override
  String get approx => 'ca.';

  @override
  String get estimateNote => 'Prijzen met \"ca.\" zijn schattingen die de zaak nog niet heeft bevestigd. De echte prijs kan afwijken.';

  @override
  String get ourRatings => 'Beoordelingen van gasten';

  @override
  String get naverReviews => 'Reviews op Naver';

  @override
  String get directions => 'Route';

  @override
  String get didYouVisit => 'Ben je hier geweest?';

  @override
  String get myRating => 'Mijn beoordeling (tik om te wijzigen)';

  @override
  String get markVisited => 'Markeren als bezocht';

  @override
  String get markedVisited => 'Bezocht (tik om te wissen)';

  @override
  String get visitedSaved => 'Opgeslagen als bezocht';

  @override
  String get visitedRemoved => 'Bezoek gewist';

  @override
  String get reportButton => 'Niet geschikt voor alleen, of gesloten';

  @override
  String get reportWhat => 'Wat was er mis?';

  @override
  String reportDone(String reason, int n) {
    return 'Gemeld ($reason, $n tot nu toe). We controleren het en passen het aan.';
  }

  @override
  String get preCertCandidate => 'Nog niet gecertificeerd. We tonen deze zaak als kandidaat omdat mensen haar vinden als plek om alleen te eten of te drinken. Klopt dat niet, laat het ons hieronder weten.';

  @override
  String get preCertFranchise => 'Nog niet gecertificeerd, maar hier komen vaak mensen alleen.';

  @override
  String get seat => 'Plek';

  @override
  String get seatPromise => 'Zit waar je wilt';

  @override
  String get meal => 'Maaltijd';

  @override
  String get mealPromise => 'Een volwaardige portie voor één';

  @override
  String get sameForSolo => 'Bestellingen voor één worden hetzelfde geserveerd';

  @override
  String get service => 'Bediening';

  @override
  String get servicePromise => 'Geen gedoe';

  @override
  String get headsUp => 'Let op: {note}';

  @override
  String get noRatingsYet => 'Nog geen beoordelingen';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n beoordelingen';
  }

  @override
  String howWasIt(String name) {
    return 'Hoe was $name?';
  }

  @override
  String get tapOnce => 'Eén tik is genoeg. Je eerste beoordeling levert 100p op.';

  @override
  String get later => 'Later';

  @override
  String get recTitle => 'Waar ga je vandaag alleen eten?';

  @override
  String get recSub => 'Binnen 3 km kijken we naar je gebruikelijke prijsklasse, afstand, beoordelingen en plekken waar je al was.';

  @override
  String get surpriseButton => 'Verras me';

  @override
  String get byScore => 'Op score';

  @override
  String get all => 'Alle';

  @override
  String recError(String error) {
    return 'Tips laden mislukt: $error';
  }

  @override
  String get recEmpty => 'Nog geen geregistreerde zaken in de buurt';

  @override
  String get profileTitle => 'Zie waar mensen zoals jij heen gaan (optioneel)';

  @override
  String get similarTooltip => 'Tips van mensen zoals ik';

  @override
  String soloMenuPrice(String price) {
    return 'menu voor één ca. $price';
  }

  @override
  String get myTitle => 'Mijn sololog';

  @override
  String get points => 'Punten';

  @override
  String get ratings => 'Beoordelingen';

  @override
  String get visits => 'Bezocht';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'geen';

  @override
  String get pointsNote => '100p voor je eerste beoordeling van elke zaak, badges en bonussen bij 5 · 20 · 50 beoordelingen.';

  @override
  String get favorites => 'Mijn vaste adressen (👍 en hoger)';

  @override
  String get favoritesEmpty => 'Nog niets. Geef een 👍 aan een zaak waar je was en hij verschijnt hier.';

  @override
  String get notAgain => 'Nooit meer';

  @override
  String get visitsHeader => 'Bezocht (automatisch via GPS)';

  @override
  String get visitsNote => 'Opgeslagen terwijl de app open is, op basis van de dichtstbijzijnde zaak. Verkeerde plek? Tik op ✕, dan wordt het ook van de server gewist.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'handmatig';

  @override
  String get areYouOwner => 'Heb je een zaak?';

  @override
  String get ownerArea => 'Eigenaarspagina';

  @override
  String get adRequest => 'Advertentie aanvragen';

  @override
  String get registerTitle => 'Mijn zaak registreren';

  @override
  String get myRegistrations => 'Mijn aanvragen';

  @override
  String get promise3 => 'De drie solobeloftes';

  @override
  String get promise3Body => '① Solo gasten welkom aan elke tafel ② Een volwaardige portie voor één (wat verandert, zeggen we vooraf) ③ Geen gedoe';

  @override
  String get storeName => 'Naam van de zaak';

  @override
  String get phoneOptional => 'Telefoon (optioneel)';

  @override
  String get kind => 'Soort';

  @override
  String get cuisinesMulti => 'Keuken (meerdere mogelijk)';

  @override
  String get drinksMulti => 'Drank (meerdere mogelijk)';

  @override
  String get seatQuestion => 'Plaatsen: vraag je solo gasten soms een tafel te delen als het druk is?';

  @override
  String get shareNoteHint => 'Wanneer en welke tafels (bv. doordeweekse lunch, tafels voor 4)';

  @override
  String get soloNoteHint => 'Wat verandert er bij een bestelling voor één (bv. 4 bijgerechten → 3)? Leeg laten als er niets verandert';

  @override
  String get bizDocRequired => 'Foto van bedrijfsregistratiebewijs (verplicht)';

  @override
  String get bizDocNote => 'De foto wordt geüpload en automatisch gelezen op onze server (registratienummer, naam, eigenaar) en daarna vergeleken met de Koreaanse belastingdienst. Hij wordt privé bewaard, alleen voor deze controle gebruikt en gewist als je je account verwijdert.';

  @override
  String get bizDocUpload => 'Registratiebewijs uploaden';

  @override
  String get menuPhotosOptional => 'Foto\'s van de menukaart (optioneel, meerdere)';

  @override
  String get menuPhotosNote => 'We lezen gerechten en prijzen voor het \"menu voor één\" en tips.';

  @override
  String get submitRegister => 'Versturen';

  @override
  String get registering => 'Uploaden…';

  @override
  String get registerFree => 'Registreren is gratis. Als een zaak een bepaald aantal beoordelingen heeft, kunnen we een vergoeding invoeren. Dat hoor je dan van tevoren.';

  @override
  String get needNameAndDoc => 'De naam van de zaak en een foto van het registratiebewijs zijn verplicht';

  @override
  String get accepted => 'Ontvangen';

  @override
  String get acceptedBody => 'We controleren het registratiebewijs en meestal staat de zaak binnen een paar minuten op de kaart. Het resultaat zie je hieronder bij \"Mijn aanvragen\".';

  @override
  String registerFailed(String error) {
    return 'Versturen mislukt: $error';
  }

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get fromGallery => 'Kiezen uit galerij';

  @override
  String get regApproved => 'Goedgekeurd · op de kaart';

  @override
  String regRejected(String reason) {
    return 'Afgewezen · $reason';
  }

  @override
  String get regError => 'Wordt gecontroleerd (opnieuw na een fout)';

  @override
  String get regPending => 'Wordt gecontroleerd · meestal binnen minuten';

  @override
  String get adTitle => 'Advertentie aanvragen';

  @override
  String get adWhich => 'Welke advertentie wil je?';

  @override
  String get adPlanTopLocal => 'Gedeelde buurtplek';

  @override
  String get adPlanTopLocalDesc => '5–10 zaken uit dezelfde buurt wisselen elkaar af bovenaan \"Wat zal ik eten?\" en de zoekresultaten. Het voordeligst.';

  @override
  String get adPlanTopSolo => 'Eigen topplek';

  @override
  String get adPlanTopSoloDesc => 'Alleen jouw zaak bovenaan zoeken en Voor jou, met het label \"Gesponsord\".';

  @override
  String get adPlanCoupon => 'Kortingscoupon';

  @override
  String get adPlanCouponDesc => 'Een coupon op de pagina van je zaak die gasten krijgen met reviewpunten.';

  @override
  String get adPlanInsta => 'Lokale Instagram-advertenties';

  @override
  String get adPlanInstaDesc => 'Wij maken en beheren voor jou een Instagram-campagne gericht op je buurt.';

  @override
  String get period => 'Periode';

  @override
  String get contact => 'Contact (telefoon of e-mail)';

  @override
  String get noteOptional => 'Opmerking (optioneel)';

  @override
  String get submit => 'Versturen';

  @override
  String get sending => 'Versturen…';

  @override
  String get adNote => 'Gesponsorde zaken krijgen het label \"Gesponsord\" en worden nooit gemengd met beoordelingen van gasten of de certificeringsranglijst. De prijs hoor je als we contact opnemen.';

  @override
  String get adAccepted => 'Aanvraag verstuurd';

  @override
  String get adAcceptedBody => 'We nemen binnen een dag contact op om prijs en startdatum af te spreken en leggen dan uit hoe je betaalt.';

  @override
  String get adNeedNameContact => 'Vul de naam van de zaak en een contactgegeven in';

  @override
  String adFailed(String error) {
    return 'Versturen mislukt: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Gecertificeerd · $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Partnermerk · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind · OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Kandidaat · $kind';
  }

  @override
  String get myLocation => 'Mijn locatie';

  @override
  String get locationDenied => 'Locatietoegang staat uit, dus we kunnen je niet vinden. Sta het toe in Instellingen.';

  @override
  String get locationOff => 'Locatievoorzieningen staan uit. Zet ze aan in Instellingen.';

  @override
  String get locationFailed => 'Je locatie is niet gevonden. Probeer het zo nog eens.';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get findNearby => 'Zaken in de buurt zoeken';

  @override
  String get noStoresHint => 'Verschuif de kaart of gebruik minder filters.';

  @override
  String get deleteMyData => 'Al mijn gegevens wissen';

  @override
  String get deleteMyDataBody => 'Je beoordelingen, bezoeken, punten, geslacht en leeftijdsgroep worden van onze server gewist en zijn niet terug te halen.';

  @override
  String get deleteMyDataDone => 'Al je gegevens zijn gewist.';

  @override
  String get loadFailed => 'Laden mislukt. Controleer je verbinding.';

  @override
  String get ownerSignIn => 'Inloggen / aanmelden eigenaar';

  @override
  String get ownerGate => 'Log in om je zaak te registreren en te beheren. Registreren is gratis.';

  @override
  String get agreeTerms => 'Ik ga akkoord met de gebruiksvoorwaarden en het privacybeleid';

  @override
  String get needAgree => 'Ga akkoord met de voorwaarden en het privacybeleid.';

  @override
  String get soloMainLegend => '👍 = een goed hoofdgerecht voor één';

  @override
  String get noRatingsHint => 'Nog geen beoordelingen. Ben je hier geweest? Geef dan de eerste.';

  @override
  String get navDefault => 'Kaarten';

  @override
  String get tooMany => 'Te veel verzoeken. Probeer het later opnieuw.';

  @override
  String get tierCertified => 'Gecertificeerd';

  @override
  String get tierPartner => 'Partnermerk';

  @override
  String get tierFranchise => 'Solo OK';

  @override
  String get tierCandidate => 'Kandidaat';

  @override
  String get kindHonbap => 'Alleen eten';

  @override
  String get kindHonsul => 'Alleen drinken';

  @override
  String get kindBoth => 'Eten & drinken';

  @override
  String get cuisineKorean => 'Koreaans';

  @override
  String get cuisineChinese => 'Chinees';

  @override
  String get cuisineJapanese => 'Japans';

  @override
  String get cuisineWestern => 'Westers';

  @override
  String get cuisineSnack => 'Koreaanse snacks';

  @override
  String get cuisineMeat => 'Vlees & grill';

  @override
  String get cuisineChicken => 'Kip';

  @override
  String get cuisineBurgerPizza => 'Burger & pizza';

  @override
  String get cuisineAsian => 'Aziatisch';

  @override
  String get cuisineCafe => 'Café & dessert';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Bier';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Wijn';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get reportNoSolo => 'Niet geschikt voor alleen';

  @override
  String get reportClosed => 'Gesloten';

  @override
  String get reportMoved => 'Verhuisd';

  @override
  String get reportOther => 'Anders';

  @override
  String get shareNever => 'Nooit tafel delen';

  @override
  String get shareBusyHours => 'Alleen bij drukte tafel delen';

  @override
  String get shareSometimes => 'Mogelijk tafel delen';

  @override
  String get rateTwoDown => 'Ik ga niet meer';

  @override
  String get rateOneDown => 'Alleen als ik honger heb en er niets anders is';

  @override
  String get rateOneUp => 'Hier word ik vaste gast';

  @override
  String get rateTwoUp => 'Ik neem een vriend mee. Zo\'n zaak moet blijven';

  @override
  String get rateTwoDownShort => 'Niet meer';

  @override
  String get rateOneDownShort => 'Noodoptie';

  @override
  String get rateOneUpShort => 'Vaste gast';

  @override
  String get rateTwoUpShort => 'Met een vriend';

  @override
  String get genderF => 'Vrouwen';

  @override
  String get genderM => 'Mannen';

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
