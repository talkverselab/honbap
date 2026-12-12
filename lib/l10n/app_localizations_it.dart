// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Cerca';

  @override
  String get tabRecommend => 'Per te';

  @override
  String get tabMy => 'Il mio diario';

  @override
  String get tabOwner => 'Titolari';

  @override
  String get language => 'Lingua';

  @override
  String get langSystem => 'Sistema';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Chiudi';

  @override
  String get retry => 'Riprova';

  @override
  String get onboardTitle => 'Solo locali dove si sta bene da soli';

  @override
  String get onboardSub => 'I locali certificati hanno promesso queste tre cose. Gli altri sono candidati che sembrano adatti a chi va da solo.';

  @override
  String get principleSeatTitle => 'Qualsiasi posto';

  @override
  String get principleSeatBody => 'Anche da soli puoi sederti a un tavolo da 2 o da 4, se è libero. I locali che potrebbero chiederti di condividere il tavolo lo dicono prima.';

  @override
  String get principleMealTitle => 'Una porzione singola come si deve';

  @override
  String get principleMealBody => 'Si può ordinare per una persona. I locali che servono meno contorni lo dicono prima.';

  @override
  String get principleRespectTitle => 'Senza disagio';

  @override
  String get principleRespectBody => 'Nessuno ti mette fretta o ti chiede di cambiare posto.';

  @override
  String get onboardLocation => 'Se consenti la posizione, ti suggeriamo locali vicini. Con l\'app aperta, se resti più di 10 minuti vicino a un locale, lo registriamo come \"visitato\". Puoi cancellare le visite quando vuoi nel tuo diario.';

  @override
  String get start => 'Inizia';

  @override
  String get roleTitle => 'Come userai l\'app?';

  @override
  String get roleCustomer => 'Inizia come cliente';

  @override
  String get roleCustomerBody => 'Senza registrazione. Valutazioni e visite vengono salvate sul server solo con un ID anonimo del dispositivo, e puoi cancellarle tutte nel tuo diario.';

  @override
  String get roleOwner => 'Accesso / registrazione titolari';

  @override
  String get roleOwnerBody => 'Registra il tuo locale con il certificato di registrazione dell\'impresa e acquista spazi sponsorizzati.';

  @override
  String get ownerLoginTitle => 'Accesso titolari';

  @override
  String get ownerSignupTitle => 'Registrazione titolari';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordHint => 'Almeno 8 caratteri';

  @override
  String get ownerName => 'Nome o nome del locale';

  @override
  String get phone => 'Telefono';

  @override
  String get signIn => 'Accedi';

  @override
  String get signUp => 'Registrati';

  @override
  String get switchToSignup => 'Non ho un account · Registrati';

  @override
  String get switchToLogin => 'Ho già un account · Accedi';

  @override
  String get loginFailed => 'Email o password errata';

  @override
  String get emailExists => 'Questa email è già registrata';

  @override
  String authFailed(String error) {
    return 'Accesso non riuscito: $error';
  }

  @override
  String get ownerTerms => 'Registrandoti accetti che i dati della tua impresa vengano verificati presso l\'Agenzia delle entrate coreana.';

  @override
  String get ownerHomeTitle => 'Titolari';

  @override
  String get howItWorks => 'Registra il locale (gratis) → il certificato dell\'impresa viene verificato in automatico → dopo l\'approvazione compare sulla mappa come locale certificato per mangiare da soli.';

  @override
  String get myStores => 'I miei locali';

  @override
  String get noStores => 'Nessun locale ancora. Carica una foto del certificato di registrazione dell\'impresa e in pochi minuti sarai sulla mappa.';

  @override
  String get registerStore => 'Registra un locale';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Acquista spazio sponsorizzato';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsorizzato fino al $date';
  }

  @override
  String get notSponsored => 'Non sponsorizzato';

  @override
  String get registrationsHeader => 'Richieste di registrazione';

  @override
  String get ordersHeader => 'Pagamenti';

  @override
  String get orderPaid => 'Pagato';

  @override
  String get orderPending => 'Non pagato';

  @override
  String get orderFailed => 'Non riuscito';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountBody => 'Email, password, nome, numero di telefono, richieste di registrazione (incluse le foto del certificato e del menu) e richieste pubblicitarie vengono cancellati subito e non si possono recuperare. I locali approvati restano sulla mappa ma non sono più collegati a questo account. I pagamenti vengono conservati per il periodo previsto dalla legge.';

  @override
  String get deleteAccountDone => 'L\'account è stato eliminato.';

  @override
  String get deleteAccountFailed => 'Impossibile eliminare l\'account. Riprova tra poco.';

  @override
  String get privacyPolicy => 'Privacy';

  @override
  String get termsOfUse => 'Termini';

  @override
  String get support => 'Assistenza';

  @override
  String get signOut => 'Esci';

  @override
  String get adInquiry => 'Info su coupon e pubblicità Instagram';

  @override
  String loggedInAs(String email) {
    return 'Accesso come $email';
  }

  @override
  String get payTitle => 'Spazio sponsorizzato';

  @override
  String get chooseStore => 'Quale locale?';

  @override
  String get chooseProduct => 'Prodotto';

  @override
  String get duration => 'Durata';

  @override
  String monthsN(int n) {
    return '$n mesi';
  }

  @override
  String perMonth(String price) {
    return '$price/mese';
  }

  @override
  String total(String amount) {
    return 'Totale $amount';
  }

  @override
  String get payNow => 'Paga';

  @override
  String get payOpening => 'La pagina di pagamento si è aperta nel browser. Torna qui quando hai finito.';

  @override
  String get payWaiting => 'Verifica del pagamento…';

  @override
  String get payDone => 'Pagamento completato. Il tuo spazio sponsorizzato è attivo.';

  @override
  String payFailed(String reason) {
    return 'Pagamento non riuscito: $reason';
  }

  @override
  String get payNeedStore => 'Prima registra un locale e attendi l\'approvazione.';

  @override
  String get payTestNote => 'Modalità di pagamento di prova: nessun addebito reale.';

  @override
  String get priceOnRequest => 'Su richiesta';

  @override
  String get sponsorExplain => 'I locali sponsorizzati compaiono per primi nella ricerca e in \"Per te\", sempre con l\'etichetta \"Sponsorizzato\". Non vengono mai mescolati con le valutazioni dei clienti.';

  @override
  String get searchHint => 'Locale, menu, zona o stazione';

  @override
  String get placesHeader => 'Luoghi';

  @override
  String get storesHeader => 'Locali';

  @override
  String get noStoresYet => 'Ancora nessun locale corrispondente';

  @override
  String searchNothing(String q) {
    return 'Nessun risultato per \"$q\"';
  }

  @override
  String get filterHonbap => 'Mangiare da soli';

  @override
  String get filterHonsul => 'Bere da soli';

  @override
  String get reset => 'Azzera';

  @override
  String get registerMyStore => 'Registra il mio locale';

  @override
  String get sponsored => 'Sponsorizzato';

  @override
  String get visitedBefore => 'Già visitato';

  @override
  String menuMatch(String menu) {
    return 'Menu: $menu';
  }

  @override
  String get mapNeedsKey => 'Inserisci il Client ID di Naver Map per vedere la mappa qui.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Promessa per chi è solo';

  @override
  String get soloMenu => 'Menu per uno';

  @override
  String get approx => 'ca.';

  @override
  String get estimateNote => 'I prezzi con \"ca.\" sono stime non ancora confermate dal locale. Il prezzo reale può essere diverso.';

  @override
  String get ourRatings => 'Valutazioni dei clienti';

  @override
  String get naverReviews => 'Recensioni su Naver';

  @override
  String get directions => 'Indicazioni';

  @override
  String get didYouVisit => 'L\'hai già visitato?';

  @override
  String get myRating => 'La mia valutazione (tocca per cambiarla)';

  @override
  String get markVisited => 'Segna come visitato';

  @override
  String get markedVisited => 'Visitato (tocca per togliere)';

  @override
  String get visitedSaved => 'Salvato come visitato';

  @override
  String get visitedRemoved => 'Visita rimossa';

  @override
  String get reportButton => 'Non adatto a chi è solo, o chiuso';

  @override
  String get reportWhat => 'Qual era il problema?';

  @override
  String reportDone(String reason, int n) {
    return 'Segnalazione ricevuta ($reason, $n finora). Verificheremo e aggiorneremo.';
  }

  @override
  String get preCertCandidate => 'Non ancora certificato. Lo mostriamo come candidato perché viene cercato come posto per mangiare o bere da soli. Se non è così, diccelo qui sotto.';

  @override
  String get preCertFranchise => 'Non ancora certificato, ma qui è comune venire da soli.';

  @override
  String get seat => 'Posto';

  @override
  String get seatPromise => 'Puoi sederti ovunque';

  @override
  String get meal => 'Pasto';

  @override
  String get mealPromise => 'Una porzione singola come si deve';

  @override
  String get sameForSolo => 'Gli ordini per uno sono serviti allo stesso modo';

  @override
  String get service => 'Servizio';

  @override
  String get servicePromise => 'Nessun disagio';

  @override
  String get headsUp => 'Da sapere: {note}';

  @override
  String get noRatingsYet => 'Nessuna valutazione';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n valutazioni';
  }

  @override
  String howWasIt(String name) {
    return 'Com\'era $name?';
  }

  @override
  String get tapOnce => 'Basta un tocco. La prima valutazione vale 100p.';

  @override
  String get later => 'Più tardi';

  @override
  String get recTitle => 'Dove mangi oggi per conto tuo?';

  @override
  String get recSub => 'Nel raggio di 3 km consideriamo la tua fascia di prezzo abituale, la distanza, le valutazioni e i posti dove sei già stato.';

  @override
  String get surpriseButton => 'Sorprendimi';

  @override
  String get byScore => 'Per punteggio';

  @override
  String get all => 'Tutti';

  @override
  String recError(String error) {
    return 'Impossibile caricare i suggerimenti: $error';
  }

  @override
  String get recEmpty => 'Nessun locale registrato qui vicino';

  @override
  String get profileTitle => 'Vedi dove vanno le persone simili a te (facoltativo)';

  @override
  String get similarTooltip => 'Suggerimenti da persone simili a me';

  @override
  String soloMenuPrice(String price) {
    return 'menu per uno ca. $price';
  }

  @override
  String get myTitle => 'Il mio diario in solitaria';

  @override
  String get points => 'Punti';

  @override
  String get ratings => 'Valutazioni';

  @override
  String get visits => 'Visitati';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'nessuno';

  @override
  String get pointsNote => '100p per la prima valutazione di ogni locale, badge e bonus a 5 · 20 · 50 valutazioni.';

  @override
  String get favorites => 'I miei preferiti (👍 e oltre)';

  @override
  String get favoritesEmpty => 'Ancora niente. Dai un 👍 a un locale visitato e comparirà qui.';

  @override
  String get notAgain => 'Mai più';

  @override
  String get visitsHeader => 'Visitati (in automatico con GPS)';

  @override
  String get visitsNote => 'Registrato con l\'app aperta, usando il locale più vicino. Posto sbagliato? Tocca ✕: viene cancellato anche dal server.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manuale';

  @override
  String get areYouOwner => 'Hai un locale?';

  @override
  String get ownerArea => 'Pagina titolari';

  @override
  String get adRequest => 'Richiedi pubblicità';

  @override
  String get registerTitle => 'Registra il mio locale';

  @override
  String get myRegistrations => 'Le mie richieste';

  @override
  String get promise3 => 'Le tre promesse per chi è solo';

  @override
  String get promise3Body => '① Clienti soli benvenuti a qualsiasi posto ② Una porzione singola come si deve (ciò che cambia si dice prima) ③ Nessun disagio';

  @override
  String get storeName => 'Nome del locale';

  @override
  String get phoneOptional => 'Telefono (facoltativo)';

  @override
  String get kind => 'Tipo';

  @override
  String get cuisinesMulti => 'Cucina (anche più di una)';

  @override
  String get drinksMulti => 'Bevande (anche più di una)';

  @override
  String get seatQuestion => 'Posti: nei momenti di punta potresti chiedere ai clienti soli di condividere il tavolo?';

  @override
  String get shareNoteHint => 'Quando e quali tavoli (es. pranzo nei giorni feriali, tavoli da 4)';

  @override
  String get soloNoteHint => 'Cosa cambia per un ordine per uno (es. 4 contorni → 3). Lascia vuoto se nulla';

  @override
  String get bizDocRequired => 'Foto del certificato di registrazione dell\'impresa (obbligatoria)';

  @override
  String get bizDocNote => 'La foto viene caricata e letta in automatico dal nostro server (numero di registrazione, nome, titolare), poi confrontata con l\'Agenzia delle entrate coreana. È conservata in modo privato, usata solo per questa verifica e cancellata quando elimini l\'account.';

  @override
  String get bizDocUpload => 'Carica il certificato';

  @override
  String get menuPhotosOptional => 'Foto del menu (facoltative, anche più di una)';

  @override
  String get menuPhotosNote => 'Leggiamo piatti e prezzi per il \"menu per uno\" e i suggerimenti.';

  @override
  String get submitRegister => 'Invia richiesta';

  @override
  String get registering => 'Caricamento…';

  @override
  String get registerFree => 'La registrazione è gratuita. Quando un locale avrà raccolto un certo numero di valutazioni potremmo introdurre una quota, e te lo diremo prima.';

  @override
  String get needNameAndDoc => 'Servono il nome del locale e la foto del certificato';

  @override
  String get accepted => 'Ricevuto';

  @override
  String get acceptedBody => 'Verifichiamo il certificato e di solito il locale va sulla mappa in pochi minuti. Trovi l\'esito qui sotto in \"Le mie richieste\".';

  @override
  String registerFailed(String error) {
    return 'Invio non riuscito: $error';
  }

  @override
  String get takePhoto => 'Scatta una foto';

  @override
  String get fromGallery => 'Scegli dalla galleria';

  @override
  String get regApproved => 'Approvato · sulla mappa';

  @override
  String regRejected(String reason) {
    return 'Rifiutato · $reason';
  }

  @override
  String get regError => 'In verifica (nuovo tentativo dopo un errore)';

  @override
  String get regPending => 'In verifica · di solito pochi minuti';

  @override
  String get adTitle => 'Richiedi pubblicità';

  @override
  String get adWhich => 'Che tipo di pubblicità vuoi?';

  @override
  String get adPlanTopLocal => 'Spazio condiviso di quartiere';

  @override
  String get adPlanTopLocalDesc => '5–10 locali dello stesso quartiere si alternano in cima a \"Cosa mangio?\" e alla ricerca. La più economica.';

  @override
  String get adPlanTopSolo => 'Spazio esclusivo';

  @override
  String get adPlanTopSoloDesc => 'Solo il tuo locale in cima alla ricerca e a \"Per te\", con l\'etichetta \"Sponsorizzato\".';

  @override
  String get adPlanCoupon => 'Coupon sconto';

  @override
  String get adPlanCouponDesc => 'Un coupon sulla pagina del locale che i clienti ottengono con i punti recensione.';

  @override
  String get adPlanInsta => 'Pubblicità locale su Instagram';

  @override
  String get adPlanInstaDesc => 'Creiamo e gestiamo per te una campagna Instagram mirata alla tua zona.';

  @override
  String get period => 'Periodo';

  @override
  String get contact => 'Contatto (telefono o email)';

  @override
  String get noteOptional => 'Nota (facoltativa)';

  @override
  String get submit => 'Invia';

  @override
  String get sending => 'Invio…';

  @override
  String get adNote => 'I locali sponsorizzati hanno l\'etichetta \"Sponsorizzato\" e non vengono mai mescolati con le valutazioni dei clienti o con la classifica delle certificazioni. Il prezzo te lo comunichiamo quando ti contattiamo.';

  @override
  String get adAccepted => 'Richiesta inviata';

  @override
  String get adAcceptedBody => 'Ti contatteremo entro un giorno per fissare prezzo e data di inizio, e allora ti spiegheremo il pagamento.';

  @override
  String get adNeedNameContact => 'Inserisci il nome del locale e un contatto';

  @override
  String adFailed(String error) {
    return 'Invio non riuscito: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certificato · $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marchio partner · $kind';
  }

  @override
  String badgeOk(String kind) {
    return '$kind · OK';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Candidato · $kind';
  }

  @override
  String get myLocation => 'La mia posizione';

  @override
  String get locationDenied => 'Il permesso di posizione è disattivato, quindi non possiamo trovarti. Consentilo nelle Impostazioni.';

  @override
  String get locationOff => 'I servizi di localizzazione sono disattivati. Attivali nelle Impostazioni.';

  @override
  String get locationFailed => 'Impossibile trovare la tua posizione. Riprova tra un attimo.';

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get findNearby => 'Cerca locali vicini';

  @override
  String get noStoresHint => 'Prova a spostare la mappa o a usare meno filtri.';

  @override
  String get deleteMyData => 'Elimina tutti i miei dati';

  @override
  String get deleteMyDataBody => 'Valutazioni, visite, punti, sesso e fascia d\'età vengono cancellati dal nostro server e non si possono recuperare.';

  @override
  String get deleteMyDataDone => 'Tutti i tuoi dati sono stati cancellati.';

  @override
  String get loadFailed => 'Impossibile caricare. Controlla la connessione.';

  @override
  String get ownerSignIn => 'Accesso / registrazione titolari';

  @override
  String get ownerGate => 'Accedi per registrare e gestire il tuo locale. La registrazione è gratuita.';

  @override
  String get agreeTerms => 'Accetto i Termini d\'uso e l\'Informativa sulla privacy';

  @override
  String get needAgree => 'Accetta i Termini e l\'Informativa sulla privacy.';

  @override
  String get soloMainLegend => '👍 = un buon piatto principale per uno';

  @override
  String get noRatingsHint => 'Ancora nessuna valutazione. Se l\'hai visitato, lascia la prima.';

  @override
  String get navDefault => 'Mappe';

  @override
  String get tooMany => 'Troppe richieste. Riprova più tardi.';

  @override
  String get tierCertified => 'Certificato';

  @override
  String get tierPartner => 'Marchio partner';

  @override
  String get tierFranchise => 'OK da soli';

  @override
  String get tierCandidate => 'Candidato';

  @override
  String get kindHonbap => 'Mangiare da soli';

  @override
  String get kindHonsul => 'Bere da soli';

  @override
  String get kindBoth => 'Cibo e drink';

  @override
  String get cuisineKorean => 'Coreana';

  @override
  String get cuisineChinese => 'Cinese';

  @override
  String get cuisineJapanese => 'Giapponese';

  @override
  String get cuisineWestern => 'Occidentale';

  @override
  String get cuisineSnack => 'Street food coreano';

  @override
  String get cuisineMeat => 'Carne e griglia';

  @override
  String get cuisineChicken => 'Pollo fritto';

  @override
  String get cuisineBurgerPizza => 'Burger e pizza';

  @override
  String get cuisineAsian => 'Asiatica';

  @override
  String get cuisineCafe => 'Caffè e dolci';

  @override
  String get cuisineBar => 'Bar';

  @override
  String get drinkSoju => 'Soju';

  @override
  String get drinkBeer => 'Birra';

  @override
  String get drinkMakgeolli => 'Makgeolli';

  @override
  String get drinkWine => 'Vino';

  @override
  String get drinkWhisky => 'Whisky';

  @override
  String get drinkSake => 'Sake';

  @override
  String get drinkCocktail => 'Cocktail';

  @override
  String get reportNoSolo => 'Non adatto a chi è solo';

  @override
  String get reportClosed => 'Chiuso';

  @override
  String get reportMoved => 'Trasferito';

  @override
  String get reportOther => 'Altro';

  @override
  String get shareNever => 'Nessuna condivisione del tavolo';

  @override
  String get shareBusyHours => 'Tavolo condiviso solo nelle ore di punta';

  @override
  String get shareSometimes => 'Potrebbe chiedere di condividere il tavolo';

  @override
  String get rateTwoDown => 'Non ci torno';

  @override
  String get rateOneDown => 'Solo se ho fame e non c\'è altro';

  @override
  String get rateOneUp => 'Diventerò cliente abituale';

  @override
  String get rateTwoUp => 'Ci porterò un amico. Posti così devono durare';

  @override
  String get rateTwoDownShort => 'Non ci torno';

  @override
  String get rateOneDownShort => 'Se non c\'è altro';

  @override
  String get rateOneUpShort => 'Abituale';

  @override
  String get rateTwoUpShort => 'Con un amico';

  @override
  String get genderF => 'Donne';

  @override
  String get genderM => 'Uomini';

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
