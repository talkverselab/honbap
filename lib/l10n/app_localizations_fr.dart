// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Chercher';

  @override
  String get tabRecommend => 'Pour vous';

  @override
  String get tabMy => 'Mon carnet';

  @override
  String get tabOwner => 'Restaurateur';

  @override
  String get language => 'Langue';

  @override
  String get langSystem => 'Système';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'OK';

  @override
  String get close => 'Fermer';

  @override
  String get retry => 'Réessayer';

  @override
  String get onboardTitle =>
      'Uniquement des adresses qui accueillent bien les clients seuls';

  @override
  String get onboardSub =>
      'Les établissements certifiés s\'engagent sur ces trois points. Les autres sont des candidats qui semblent adaptés pour manger seul.';

  @override
  String get principleSeatTitle => 'N\'importe quelle table';

  @override
  String get principleSeatBody =>
      'Seul, vous pouvez prendre une table de 2 ou 4 si elle est libre. Les établissements qui pourraient vous demander de partager une table le signalent à l\'avance.';

  @override
  String get principleMealTitle => 'Une vraie portion pour une personne';

  @override
  String get principleMealBody =>
      'Les portions individuelles sont les bienvenues. Les établissements qui servent moins d\'accompagnements le signalent à l\'avance.';

  @override
  String get principleRespectTitle => 'Aucune pression';

  @override
  String get principleRespectBody =>
      'Personne ne vous presse ni ne vous demande de changer de place.';

  @override
  String get onboardLocation =>
      'Autorisez la localisation pour voir des suggestions à proximité. Quand l\'app est ouverte, rester plus de 10 minutes près d\'un établissement l\'enregistre comme « visité » — vous pouvez supprimer chaque visite dans Mon carnet.';

  @override
  String get start => 'Commencer';

  @override
  String get roleTitle => 'Comment allez-vous utiliser l\'app ?';

  @override
  String get roleCustomer => 'Je suis client';

  @override
  String get roleCustomerBody =>
      'Sans inscription. Vos notes et visites sont stockées sur notre serveur sous un identifiant d\'appareil anonyme, et vous pouvez tout supprimer dans Mon carnet.';

  @override
  String get roleOwner => 'Connexion restaurateur';

  @override
  String get roleOwnerBody =>
      'Inscrivez votre établissement avec votre licence commerciale et achetez des emplacements sponsorisés.';

  @override
  String get ownerLoginTitle => 'Connexion restaurateur';

  @override
  String get ownerSignupTitle => 'Inscription restaurateur';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get passwordHint => '8 caractères minimum';

  @override
  String get ownerName => 'Nom ou nom de l\'établissement';

  @override
  String get phone => 'Téléphone';

  @override
  String get signIn => 'Se connecter';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get switchToSignup => 'Pas encore de compte ? Inscrivez-vous';

  @override
  String get switchToLogin => 'Déjà un compte ? Connectez-vous';

  @override
  String get loginFailed => 'E-mail ou mot de passe incorrect';

  @override
  String get emailExists => 'Cet e-mail est déjà enregistré';

  @override
  String authFailed(String error) {
    return 'Connexion impossible : $error';
  }

  @override
  String get ownerTerms =>
      'En vous inscrivant, vous acceptez que les informations de votre entreprise soient vérifiées auprès de l\'administration fiscale coréenne (NTS).';

  @override
  String get ownerHomeTitle => 'Restaurateur';

  @override
  String get howItWorks =>
      'Inscrivez votre établissement (gratuit) → votre certificat d\'entreprise est vérifié automatiquement → une fois approuvé, il apparaît sur la carte comme établissement certifié « solo bienvenu ».';

  @override
  String get myStores => 'Mes établissements';

  @override
  String get noStores =>
      'Aucun établissement pour l\'instant. Envoyez une photo de votre licence commerciale et vous serez visible en quelques minutes.';

  @override
  String get registerStore => 'Inscrire un établissement';

  @override
  String get free => 'Gratuit';

  @override
  String get sponsorBuy => 'Acheter un emplacement sponsorisé';

  @override
  String sponsoredUntil(String date) {
    return 'Sponsorisé jusqu\'au $date';
  }

  @override
  String get notSponsored => 'Non sponsorisé';

  @override
  String get registrationsHeader => 'Demandes d\'inscription';

  @override
  String get ordersHeader => 'Paiements';

  @override
  String get orderPaid => 'Payé';

  @override
  String get orderPending => 'En attente';

  @override
  String get orderFailed => 'Échec';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountBody =>
      'Votre e-mail, mot de passe, nom, numéro de téléphone, demandes d\'inscription (y compris le certificat d\'entreprise et les photos du menu) et demandes de publicité sont effacés immédiatement et ne peuvent pas être restaurés. Les établissements approuvés restent sur la carte mais ne sont plus liés à ce compte. Les données de paiement sont conservées pendant la durée prévue par la loi.';

  @override
  String get deleteAccountDone => 'Votre compte a été supprimé.';

  @override
  String get deleteAccountFailed =>
      'Impossible de supprimer le compte. Réessayez dans un instant.';

  @override
  String get privacyPolicy => 'Confidentialité';

  @override
  String get termsOfUse => 'Conditions';

  @override
  String get support => 'Assistance';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get adInquiry => 'Demande d\'info : coupons et pubs Instagram';

  @override
  String loggedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get payTitle => 'Emplacement sponsorisé';

  @override
  String get chooseStore => 'Quel établissement ?';

  @override
  String get chooseProduct => 'Offre';

  @override
  String get duration => 'Durée';

  @override
  String monthsN(int n) {
    return '$n mois';
  }

  @override
  String perMonth(String price) {
    return '$price/mois';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Payer';

  @override
  String get payOpening =>
      'La page de paiement s\'est ouverte dans votre navigateur. Revenez ici une fois terminé.';

  @override
  String get payWaiting => 'En attente du paiement…';

  @override
  String get payDone =>
      'Paiement effectué. Votre emplacement sponsorisé est en ligne.';

  @override
  String payFailed(String reason) {
    return 'Échec du paiement : $reason';
  }

  @override
  String get payNeedStore =>
      'Inscrivez d\'abord un établissement et attendez son approbation.';

  @override
  String get payTestNote => 'Mode de paiement test — aucun débit réel.';

  @override
  String get priceOnRequest => 'Sur demande';

  @override
  String get sponsorExplain =>
      'Les établissements sponsorisés apparaissent en premier dans la recherche et dans Pour vous, toujours avec la mention « Sponsorisé ». Cela n\'est jamais mélangé aux notes des clients.';

  @override
  String get searchHint => 'Établissement, plat, quartier ou station';

  @override
  String get placesHeader => 'Lieux';

  @override
  String get storesHeader => 'Établissements';

  @override
  String get noStoresYet => 'Aucun établissement ne correspond pour l\'instant';

  @override
  String searchNothing(String q) {
    return 'Aucun résultat pour « $q »';
  }

  @override
  String get filterHonbap => 'Manger seul';

  @override
  String get filterHonsul => 'Boire seul';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get registerMyStore => 'Inscrire mon établissement';

  @override
  String get sponsored => 'Sponsorisé';

  @override
  String get visitedBefore => 'Déjà venu';

  @override
  String menuMatch(String menu) {
    return 'Menu : $menu';
  }

  @override
  String get mapNeedsKey =>
      'Ajoutez le Client ID de Naver Map pour afficher la carte ici.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Engagement solo';

  @override
  String get soloMenu => 'Plat pour une personne';

  @override
  String get approx => 'env. ';

  @override
  String get estimateNote =>
      'Les prix marqués « env. » sont des estimations pas encore confirmées par l\'établissement. Le prix réel peut différer.';

  @override
  String get ourRatings => 'Notes des clients';

  @override
  String get naverReviews => 'Avis Naver';

  @override
  String get directions => 'Itinéraire';

  @override
  String get didYouVisit => 'Vous êtes venu ici ?';

  @override
  String get myRating => 'Ma note (touchez pour modifier)';

  @override
  String get markVisited => 'Marquer comme visité';

  @override
  String get markedVisited => 'Visité (touchez pour retirer)';

  @override
  String get visitedSaved => 'Enregistré comme visité';

  @override
  String get visitedRemoved => 'Visite supprimée';

  @override
  String get reportButton => 'N\'accepte pas les clients seuls, ou fermé';

  @override
  String get reportWhat => 'Quel était le problème ?';

  @override
  String reportDone(String reason, int n) {
    return 'Signalement envoyé ($reason, $n à ce jour). Nous allons vérifier et mettre à jour.';
  }

  @override
  String get preCertCandidate =>
      'Pas encore certifié. Affiché comme candidat car les gens le recherchent avec « manger seul ». Si c\'est faux, dites-le-nous ci-dessous.';

  @override
  String get preCertFranchise =>
      'Pas encore certifié, mais on y mange souvent seul.';

  @override
  String get seat => 'Place';

  @override
  String get seatPromise => 'Asseyez-vous où vous voulez';

  @override
  String get meal => 'Repas';

  @override
  String get mealPromise => 'Une vraie portion pour une personne';

  @override
  String get sameForSolo => 'Les commandes individuelles sont servies pareil';

  @override
  String get service => 'Accueil';

  @override
  String get servicePromise => 'Aucune pression';

  @override
  String headsUp(Object note) {
    return 'À savoir : $note';
  }

  @override
  String get noRatingsYet => 'Pas encore de notes';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n notes';
  }

  @override
  String howWasIt(String name) {
    return 'Comment était $name ?';
  }

  @override
  String get tapOnce => 'Un seul geste. Votre première note rapporte 100p.';

  @override
  String get later => 'Plus tard';

  @override
  String get recTitle => 'Où manger seul aujourd\'hui ?';

  @override
  String get recSub =>
      'Dans un rayon de 3 km, nous tenons compte de votre budget habituel, de la distance, des notes et des endroits où vous êtes déjà allé.';

  @override
  String get surpriseButton => 'Surprenez-moi';

  @override
  String get byScore => 'Par score';

  @override
  String get all => 'Tout';

  @override
  String recError(String error) {
    return 'Impossible de charger les suggestions : $error';
  }

  @override
  String get recEmpty =>
      'Aucun établissement inscrit à proximité pour l\'instant';

  @override
  String get profileTitle => 'Voir où vont les gens comme vous (facultatif)';

  @override
  String get similarTooltip => 'Suggestions de personnes comme moi';

  @override
  String soloMenuPrice(String price) {
    return 'plat pour une personne env. $price';
  }

  @override
  String get myTitle => 'Mon carnet de repas en solo';

  @override
  String get points => 'Points';

  @override
  String get ratings => 'Notes';

  @override
  String get visits => 'Visités';

  @override
  String get badge => 'Badge';

  @override
  String get notYet => 'aucun';

  @override
  String get pointsNote =>
      '100p pour votre première note de chaque établissement, plus badges et bonus à 5 · 20 · 50 notes.';

  @override
  String get favorites => 'Mes adresses favorites (👍 et plus)';

  @override
  String get favoritesEmpty =>
      'Rien pour l\'instant. Donnez 👍 à un établissement visité pour le voir ici.';

  @override
  String get notAgain => 'Plus jamais';

  @override
  String get visitsHeader => 'Visités (auto par GPS)';

  @override
  String get visitsNote =>
      'Enregistré quand l\'app est ouverte, avec l\'établissement le plus proche. Mauvais endroit ? Touchez ✕ — la visite est aussi supprimée du serveur.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manuel';

  @override
  String get areYouOwner => 'Vous êtes restaurateur ?';

  @override
  String get ownerArea => 'Espace restaurateur';

  @override
  String get adRequest => 'Demander une publicité';

  @override
  String get registerTitle => 'Inscrire mon établissement';

  @override
  String get myRegistrations => 'Mes demandes';

  @override
  String get promise3 => 'Les trois engagements pour les clients seuls';

  @override
  String get promise3Body =>
      '① Les clients seuls sont bienvenus à n\'importe quelle table ② Une vraie portion pour une personne (signalez à l\'avance ce qui change) ③ Aucune pression';

  @override
  String get storeName => 'Nom de l\'établissement';

  @override
  String get phoneOptional => 'Téléphone (facultatif)';

  @override
  String get kind => 'Type';

  @override
  String get cuisinesMulti => 'Cuisine (plusieurs choix)';

  @override
  String get drinksMulti => 'Boissons (plusieurs choix)';

  @override
  String get seatQuestion =>
      'Places — pourriez-vous demander aux clients seuls de partager une table en cas d\'affluence ?';

  @override
  String get shareNoteHint =>
      'Quand et quelles tables (ex. : déjeuner en semaine, tables de 4)';

  @override
  String get soloNoteHint =>
      'Ce qui change pour une commande individuelle (ex. : 4 accompagnements → 3). Laissez vide si rien ne change';

  @override
  String get bizDocRequired => 'Photo de la licence commerciale (obligatoire)';

  @override
  String get bizDocNote =>
      'La photo est envoyée et lue automatiquement sur notre serveur (numéro d\'enregistrement, nom, gérant), puis vérifiée auprès de l\'administration fiscale coréenne (NTS). Elle est stockée de façon privée, utilisée uniquement pour cette vérification et supprimée avec votre compte.';

  @override
  String get bizDocUpload => 'Envoyer la licence commerciale';

  @override
  String get menuPhotosOptional => 'Photos du menu (facultatif, plusieurs)';

  @override
  String get menuPhotosNote =>
      'Nous lisons les noms et prix des plats pour le « Plat pour une personne » et les suggestions.';

  @override
  String get submitRegister => 'Envoyer';

  @override
  String get registering => 'Envoi en cours…';

  @override
  String get registerFree =>
      'L\'inscription est gratuite. Lorsqu\'un établissement aura reçu un certain nombre de notes, des frais pourront être introduits — vous serez prévenu à l\'avance.';

  @override
  String get needNameAndDoc =>
      'Le nom de l\'établissement et la photo de la licence sont obligatoires';

  @override
  String get accepted => 'Reçu';

  @override
  String get acceptedBody =>
      'Nous vérifions la licence et l\'établissement est généralement visible en quelques minutes. Consultez le résultat dans « Mes demandes » ci-dessous.';

  @override
  String registerFailed(String error) {
    return 'Envoi impossible : $error';
  }

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get fromGallery => 'Choisir dans la galerie';

  @override
  String get regApproved => 'Approuvé · sur la carte';

  @override
  String regRejected(String reason) {
    return 'Refusé · $reason';
  }

  @override
  String get regError => 'Vérification (nouvel essai après une erreur)';

  @override
  String get regPending => 'Vérification · quelques minutes en général';

  @override
  String get adTitle => 'Demander une publicité';

  @override
  String get adWhich => 'Quelle publicité souhaitez-vous ?';

  @override
  String get adPlanTopLocal => 'Emplacement sponsorisé de quartier';

  @override
  String get adPlanTopLocalDesc =>
      '5 à 10 établissements proches alternent en tête de « Que manger ? » et de la recherche. Le moins cher.';

  @override
  String get adPlanTopSolo => 'Emplacement sponsorisé exclusif';

  @override
  String get adPlanTopSoloDesc =>
      'Votre établissement seul en tête de la recherche et de Pour vous, avec la mention « Sponsorisé ».';

  @override
  String get adPlanCoupon => 'Coupon de réduction';

  @override
  String get adPlanCouponDesc =>
      'Un coupon sur la page de votre établissement, que les clients obtiennent avec leurs points d\'avis.';

  @override
  String get adPlanInsta => 'Publicité Instagram locale';

  @override
  String get adPlanInstaDesc =>
      'Nous créons et gérons pour vous une campagne Instagram ciblée géographiquement.';

  @override
  String get period => 'Période';

  @override
  String get contact => 'Contact (téléphone ou e-mail)';

  @override
  String get noteOptional => 'Remarque (facultatif)';

  @override
  String get submit => 'Envoyer';

  @override
  String get sending => 'Envoi en cours…';

  @override
  String get adNote =>
      'Les établissements sponsorisés portent la mention « Sponsorisé » et ne sont jamais mélangés aux notes des clients ni au classement de certification. Nous vous donnerons le prix lors de notre appel.';

  @override
  String get adAccepted => 'Demande envoyée';

  @override
  String get adAcceptedBody =>
      'Nous vous contacterons sous 24 h pour fixer le prix et la date de début, et vous expliquer le paiement.';

  @override
  String get adNeedNameContact =>
      'Indiquez le nom de l\'établissement et un contact';

  @override
  String adFailed(String error) {
    return 'Envoi impossible : $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certifié $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marque partenaire · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Idéal en solo';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Non vérifié';
  }

  @override
  String get myLocation => 'Ma position';

  @override
  String get locationDenied =>
      'L\'autorisation de localisation est désactivée, nous ne pouvons pas savoir où vous êtes. Activez-la dans Réglages.';

  @override
  String get locationOff =>
      'Les services de localisation sont désactivés. Activez-les dans Réglages.';

  @override
  String get locationFailed =>
      'Impossible d\'obtenir votre position. Réessayez dans un instant.';

  @override
  String get openSettings => 'Ouvrir Réglages';

  @override
  String get findNearby => 'Trouver des adresses à proximité';

  @override
  String get noStoresHint =>
      'Essayez de déplacer la carte ou d\'utiliser moins de filtres.';

  @override
  String get deleteMyData => 'Supprimer toutes mes données';

  @override
  String get deleteMyDataBody =>
      'Vos notes, visites, points, sexe et tranche d\'âge sont effacés de notre serveur et ne peuvent pas être restaurés.';

  @override
  String get deleteMyDataDone => 'Toutes vos données ont été supprimées.';

  @override
  String get loadFailed => 'Chargement impossible. Vérifiez votre connexion.';

  @override
  String get ownerSignIn => 'Connexion restaurateur';

  @override
  String get ownerGate =>
      'Connectez-vous pour inscrire et gérer votre établissement. L\'inscription est gratuite.';

  @override
  String get agreeTerms =>
      'J\'accepte les Conditions d\'utilisation et la Politique de confidentialité';

  @override
  String get needAgree =>
      'Veuillez accepter les Conditions et la Politique de confidentialité.';

  @override
  String get soloMainLegend => '👍 = bon plat principal pour une personne';

  @override
  String get noRatingsHint =>
      'Pas encore de notes. Si vous êtes venu, laissez la première.';

  @override
  String get navDefault => 'Cartes';

  @override
  String get tooMany => 'Trop de requêtes. Réessayez plus tard.';

  @override
  String get reachWalk => 'À pied';

  @override
  String reachCar(int n) {
    return '$n min en voiture';
  }

  @override
  String get reachCarHour => '1 h en voiture';

  @override
  String etaCar(int n) {
    return '~$n min en voiture';
  }

  @override
  String etaWalk(int n) {
    return '~$n min à pied';
  }

  @override
  String get navTransit => 'Transports et marche';

  @override
  String get navCar => 'En voiture (GPS)';

  @override
  String get partnerRequest => 'Devenir partenaire';

  @override
  String get partnerTitle => 'Demande de partenariat';

  @override
  String get partnerIntro =>
      'Les établissements qui s\'engagent sur les trois principes reçoivent la mention « Certifié solo bienvenu » et un autocollant pour la porte. C\'est gratuit pour l\'instant. Seul document requis : une photo du certificat d\'immatriculation de l\'entreprise, dont nous lisons le nom et l\'adresse de l\'établissement.';

  @override
  String get partnerP1 =>
      'Places — les clients seuls peuvent prendre n\'importe quelle table libre. S\'il nous arrive de demander un partage de table, nous le signalons à l\'avance.';

  @override
  String get partnerP2 =>
      'Portions — nous acceptons les commandes individuelles. Toute différence est indiquée sur le menu et dans l\'app.';

  @override
  String get partnerP3 =>
      'Accueil — aucune pression, aucune précipitation, le même accueil.';

  @override
  String get partnerPhone => 'Téléphone';

  @override
  String get partnerContact => 'Nom du contact';

  @override
  String get partnerNote => 'Remarque (facultatif)';

  @override
  String get partnerSubmit => 'Envoyer la demande';

  @override
  String get partnerNeedAgree => 'Veuillez accepter les trois principes.';

  @override
  String partnerDone(String no) {
    return 'Numéro de demande $no\nNotre équipe va l\'examiner et l\'approuver. Indiquez ce numéro si vous nous contactez.';
  }

  @override
  String get partnersHeader => 'Demandes de partenariat';

  @override
  String get partnerPending => 'En cours d\'examen';

  @override
  String get partnerApproved => 'Approuvée';

  @override
  String partnerRejected(String reason) {
    return 'En attente : $reason';
  }

  @override
  String get partnerFailed =>
      'Impossible d\'envoyer la demande. Réessayez dans un instant.';

  @override
  String get partnerBizDoc => 'Certificat d\'immatriculation';

  @override
  String get partnerBizHint =>
      'Photographiez-le bien de face pour que le texte soit lisible.';

  @override
  String get partnerNeedDoc =>
      'Ajoutez la photo du certificat et un numéro de téléphone.';

  @override
  String get qrLink => 'Associer des autocollants QR';

  @override
  String get qrIntro =>
      'Collez l\'autocollant, puis scannez-le ici pour l\'associer à cet établissement. Pour les autocollants de table, choisissez d\'abord le numéro ; il augmente de un après chaque scan.';

  @override
  String get qrDoor => 'Porte';

  @override
  String get qrTable => 'Table';

  @override
  String get qrCodeHint =>
      'Code de l\'autocollant à 6 caractères (si la caméra ne marche pas)';

  @override
  String get qrLinkManual => 'Associer avec le code';

  @override
  String get qrNone => 'Aucun autocollant associé pour l\'instant.';

  @override
  String get qrFail =>
      'Association impossible. Vérifiez le code de l\'autocollant.';

  @override
  String qrLinked(String where, String code) {
    return 'Associé à $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Table $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n scans · $m sur 30 jours';
  }

  @override
  String get travelerMode => 'Mode voyageur';

  @override
  String get travelerHint =>
      'D\'abord les spécialités locales, puis les plats coréens les plus présentés sur les blogs culinaires.';

  @override
  String get googleReviews => 'Avis Google Maps';

  @override
  String get countryLabel => 'D\'où venez-vous ? (facultatif)';

  @override
  String get ratingsByCountry => 'Notes par nationalité';

  @override
  String dishFind(String name) {
    return 'Trouver où manger : $name';
  }

  @override
  String get dishKnownFor => 'Spécialité';

  @override
  String get dishKoreanName => 'Nom coréen';

  @override
  String get dishGuess =>
      'Déduit du nom et de la catégorie de l\'établissement : le menu réel peut être différent.';

  @override
  String get partnerStoreName => 'Nom de l\'établissement';

  @override
  String get partnerBizLater =>
      'Le certificat d\'entreprise n\'est pas nécessaire maintenant. Vous pourrez l\'ajouter plus tard.';

  @override
  String get partnerNeedName =>
      'Saisissez le nom de l\'établissement et un numéro de téléphone.';

  @override
  String get partnerAddBiz => 'Ajouter le certificat d\'entreprise';

  @override
  String get partnerAddMenu => 'Ajouter des photos du menu';

  @override
  String get partnerAttached => 'Ajouté.';

  @override
  String get closedNow => 'Fermé actuellement';

  @override
  String get openOnly => 'Afficher seulement les lieux ouverts';

  @override
  String showClosed(int n) {
    return 'Afficher aussi $n lieux fermés';
  }

  @override
  String continueWith(String name) {
    return 'Continuer avec $name';
  }

  @override
  String get orEmail => 'ou par e-mail';

  @override
  String get socialAgree =>
      'En continuant, vous acceptez les Conditions d\'utilisation et la Politique de confidentialité.';

  @override
  String get loginCancelled => 'Connexion annulée.';

  @override
  String get viewAsGuest => 'Voir l\'affichage client';

  @override
  String get ownerAlsoGuest =>
      'Votre compte propriétaire fonctionne aussi comme compte client : parcourez les onglets Chercher, Suggestions et Mon journal.';

  @override
  String get menuManage => 'Carte et traduction';

  @override
  String get menuIntro =>
      'Ajoutez vos plats et vos prix. Nous cherchons chaque nom dans notre dictionnaire culinaire et l’affichons aux clients en 30 langues.';

  @override
  String get menuAdd => 'Ajouter un plat';

  @override
  String get menuEdit => 'Modifier le plat';

  @override
  String get menuName => 'Nom (en coréen)';

  @override
  String get menuPrice => 'Prix (wons)';

  @override
  String get menuEnName => 'Nom anglais (facultatif)';

  @override
  String get menuEnHint => 'À remplir si la traduction est fausse ou absente.';

  @override
  String get menuSolo => 'OK pour une personne';

  @override
  String get menuSide => 'Accompagnement ou boisson';

  @override
  String get menuSave => 'Enregistrer et traduire';

  @override
  String get menuSaved => 'Enregistré.';

  @override
  String get menuUnsaved => 'Vous avez des modifications non enregistrées.';

  @override
  String get menuEmpty => 'Aucun plat pour l’instant. Ajoutez le premier.';

  @override
  String get menuPreviewLang => 'Langue de l’aperçu';

  @override
  String get menuHowDict => 'Dictionnaire';

  @override
  String get menuHowPart => 'À vérifier';

  @override
  String get menuHowOwner => 'Votre texte';

  @override
  String get menuHowRoman => 'Son uniquement';

  @override
  String get menuHowHelp =>
      'Les plats marqués « À vérifier » ou « Son uniquement » n’ont pas été trouvés exactement dans le dictionnaire. Touchez le plat et ajoutez un nom anglais.';

  @override
  String get menuOpenGuest => 'Carte client';

  @override
  String get menuOpenPrint => 'Imprimer la carte (PDF)';

  @override
  String get menuNeedQr =>
      'Créez d’abord un QR : la carte s’ouvre depuis son lien.';

  @override
  String get menuBadInput => 'Saisissez un nom et un prix.';

  @override
  String menuSaveFail(String reason) {
    return 'Enregistrement impossible. $reason';
  }

  @override
  String get menuDelete => 'Supprimer';

  @override
  String get menuDone => 'Terminé';

  @override
  String get qrMake => 'Créer un QR';

  @override
  String get qrMakeIntro =>
      'Créez un QR pour la porte ou pour chaque table et imprimez-le vous-même. Les clients le scannent pour lire votre carte dans leur langue.';

  @override
  String qrMakeButton(String where) {
    return 'Créer un QR pour $where';
  }

  @override
  String get qrMadeNone => 'Aucun QR pour l’instant.';

  @override
  String get qrOpenImage => 'Ouvrir l’image du QR';

  @override
  String get qrCopy => 'Copier le lien';

  @override
  String get qrCopied => 'Copié.';

  @override
  String get qrMakeFail => 'Impossible de créer le QR. Veuillez réessayer.';
}
