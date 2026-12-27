// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Buscar';

  @override
  String get tabRecommend => 'Para ti';

  @override
  String get tabMy => 'Mi diario';

  @override
  String get tabOwner => 'Propietario';

  @override
  String get language => 'Idioma';

  @override
  String get langSystem => 'Sistema';

  @override
  String get langKo => '한국어';

  @override
  String get langEn => 'English';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Aceptar';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get onboardTitle => 'Solo sitios que reciben bien a quien come solo';

  @override
  String get onboardSub =>
      'Los locales certificados se comprometen a estas tres cosas. Los demás son candidatos que parecen buenos para comer solo.';

  @override
  String get principleSeatTitle => 'Cualquier mesa';

  @override
  String get principleSeatBody =>
      'Si vas solo, puedes sentarte en una mesa de 2 o 4 si está libre. Los locales que podrían pedirte compartir mesa lo avisan de antemano.';

  @override
  String get principleMealTitle => 'Una ración individual de verdad';

  @override
  String get principleMealBody =>
      'Se aceptan raciones individuales. Los locales que sirven menos guarniciones lo avisan de antemano.';

  @override
  String get principleRespectTitle => 'Sin presiones';

  @override
  String get principleRespectBody =>
      'Nadie te mete prisa ni te pide que te cambies de sitio.';

  @override
  String get onboardLocation =>
      'Permite la ubicación para ver sugerencias cercanas. Con la app abierta, si pasas más de 10 minutos cerca de un local se guarda como \"visitado\"; puedes borrar cualquier visita en Mi diario.';

  @override
  String get start => 'Empezar';

  @override
  String get roleTitle => '¿Cómo vas a usar la app?';

  @override
  String get roleCustomer => 'Soy cliente';

  @override
  String get roleCustomerBody =>
      'Sin registro. Tus valoraciones y visitas se guardan en nuestro servidor con un ID de dispositivo anónimo, y puedes borrarlas todas en Mi diario.';

  @override
  String get roleOwner => 'Acceso para propietarios';

  @override
  String get roleOwnerBody =>
      'Registra tu local con tu licencia de actividad y gestiona tu carta y tus códigos QR.';

  @override
  String get ownerLoginTitle => 'Acceso para propietarios';

  @override
  String get ownerSignupTitle => 'Registro de propietarios';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get passwordHint => 'Mínimo 8 caracteres';

  @override
  String get ownerName => 'Nombre o nombre del local';

  @override
  String get phone => 'Teléfono';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signUp => 'Registrarse';

  @override
  String get switchToSignup => '¿No tienes cuenta? Regístrate';

  @override
  String get switchToLogin => '¿Ya tienes cuenta? Inicia sesión';

  @override
  String get loginFailed => 'Correo o contraseña incorrectos';

  @override
  String get emailExists => 'Este correo ya está registrado';

  @override
  String authFailed(String error) {
    return 'No se pudo iniciar sesión: $error';
  }

  @override
  String get ownerTerms =>
      'Al registrarte aceptas que los datos de tu negocio se verifiquen con la Agencia Tributaria de Corea (NTS).';

  @override
  String get ownerHomeTitle => 'Propietario';

  @override
  String get howItWorks =>
      'Registra tu local (gratis) → tu certificado de empresa se verifica automáticamente → una vez aprobado, aparece en el mapa como local certificado para comer solo.';

  @override
  String get myStores => 'Mis locales';

  @override
  String get noStores =>
      'Aún no tienes locales. Sube una foto de tu licencia de actividad y aparecerás en minutos.';

  @override
  String get registerStore => 'Registrar un local';

  @override
  String get free => 'Gratis';

  @override
  String get sponsorBuy => 'Comprar espacio patrocinado';

  @override
  String sponsoredUntil(String date) {
    return 'Patrocinado hasta el $date';
  }

  @override
  String get notSponsored => 'Sin patrocinio';

  @override
  String get registrationsHeader => 'Solicitudes de registro';

  @override
  String get ordersHeader => 'Pagos';

  @override
  String get orderPaid => 'Pagado';

  @override
  String get orderPending => 'Pendiente';

  @override
  String get orderFailed => 'Fallido';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountBody =>
      'Tu correo, contraseña, nombre, teléfono, solicitudes de registro (incluidos el certificado de empresa y las fotos del menú) y solicitudes de anuncios se borran de inmediato y no se pueden recuperar. Los locales aprobados siguen en el mapa, pero dejan de estar vinculados a esta cuenta. Los registros de pago se conservan durante el plazo que exige la ley.';

  @override
  String get deleteAccountDone => 'Tu cuenta se ha eliminado.';

  @override
  String get deleteAccountFailed =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo en un momento.';

  @override
  String get privacyPolicy => 'Privacidad';

  @override
  String get termsOfUse => 'Términos';

  @override
  String get support => 'Ayuda';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get adInquiry => 'Consulta sobre cupones y anuncios en Instagram';

  @override
  String loggedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get payTitle => 'Espacio patrocinado';

  @override
  String get chooseStore => '¿Qué local?';

  @override
  String get chooseProduct => 'Producto';

  @override
  String get duration => 'Duración';

  @override
  String monthsN(int n) {
    return '$n mes(es)';
  }

  @override
  String perMonth(String price) {
    return '$price/mes';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Pagar';

  @override
  String get payOpening =>
      'La página de pago se ha abierto en el navegador. Vuelve aquí cuando termines.';

  @override
  String get payWaiting => 'Esperando el pago…';

  @override
  String get payDone => 'Pagado. Tu espacio patrocinado ya está activo.';

  @override
  String payFailed(String reason) {
    return 'El pago ha fallado: $reason';
  }

  @override
  String get payNeedStore =>
      'Primero registra un local y espera a que se apruebe.';

  @override
  String get payTestNote => 'Modo de pago de prueba: no se cobra nada.';

  @override
  String get priceOnRequest => 'Bajo consulta';

  @override
  String get sponsorExplain =>
      'Los locales patrocinados aparecen primero en la búsqueda y en Para ti, siempre con la etiqueta \"Patrocinado\". Nunca se mezclan con las valoraciones de los clientes.';

  @override
  String get searchHint => 'Local, plato, zona o estación';

  @override
  String get placesHeader => 'Lugares';

  @override
  String get storesHeader => 'Locales';

  @override
  String get noStoresYet => 'Aún no hay locales que coincidan';

  @override
  String searchNothing(String q) {
    return 'Sin resultados para \"$q\"';
  }

  @override
  String get filterHonbap => 'Comer solo';

  @override
  String get filterHonsul => 'Beber solo';

  @override
  String get reset => 'Restablecer';

  @override
  String get registerMyStore => 'Registrar mi local';

  @override
  String get sponsored => 'Patrocinado';

  @override
  String get visitedBefore => 'Ya fui';

  @override
  String menuMatch(String menu) {
    return 'Menú: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Añade el Client ID de Naver Map para ver el mapa aquí.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Compromiso solo';

  @override
  String get soloMenu => 'Menú para uno';

  @override
  String get approx => 'aprox. ';

  @override
  String get estimateNote =>
      'Los precios marcados como \"aprox.\" son estimaciones que el local aún no ha confirmado. El precio real puede variar.';

  @override
  String get ourRatings => 'Valoraciones de clientes';

  @override
  String get naverReviews => 'Reseñas de Naver';

  @override
  String get directions => 'Cómo llegar';

  @override
  String get didYouVisit => '¿Has estado aquí?';

  @override
  String get myRating => 'Mi valoración (toca para cambiarla)';

  @override
  String get markVisited => 'Marcar como visitado';

  @override
  String get markedVisited => 'Visitado (toca para quitar)';

  @override
  String get visitedSaved => 'Guardado como visitado';

  @override
  String get visitedRemoved => 'Visita eliminada';

  @override
  String get reportButton => 'No acepta a quien va solo, o ha cerrado';

  @override
  String get reportWhat => '¿Qué ha fallado?';

  @override
  String reportDone(String reason, int n) {
    return 'Informe enviado ($reason, $n hasta ahora). Lo revisaremos y actualizaremos.';
  }

  @override
  String get preCertCandidate =>
      'Aún no está certificado. Aparece como candidato porque la gente lo busca con \"comer solo\". Si no es así, avísanos abajo.';

  @override
  String get preCertFranchise =>
      'Aún no está certificado, pero aquí es habitual comer solo.';

  @override
  String get seat => 'Mesa';

  @override
  String get seatPromise => 'Siéntate donde quieras';

  @override
  String get meal => 'Comida';

  @override
  String get mealPromise => 'Una ración individual de verdad';

  @override
  String get sameForSolo => 'Los pedidos individuales se sirven igual';

  @override
  String get service => 'Trato';

  @override
  String get servicePromise => 'Sin presiones';

  @override
  String headsUp(Object note) {
    return 'Aviso: $note';
  }

  @override
  String get noRatingsYet => 'Aún sin valoraciones';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n valoraciones';
  }

  @override
  String howWasIt(String name) {
    return '¿Qué tal en $name?';
  }

  @override
  String get tapOnce => 'Solo un toque. Tu primera valoración suma 100p.';

  @override
  String get later => 'Más tarde';

  @override
  String get recTitle => '¿Dónde comes solo hoy?';

  @override
  String get recSub =>
      'En un radio de 3 km tenemos en cuenta tu rango de precios habitual, la distancia, las valoraciones y los sitios donde ya has estado.';

  @override
  String get surpriseButton => 'Sorpréndeme';

  @override
  String get byScore => 'Por puntuación';

  @override
  String get all => 'Todo';

  @override
  String recError(String error) {
    return 'No se pudieron cargar las sugerencias: $error';
  }

  @override
  String get recEmpty => 'Aún no hay locales registrados cerca';

  @override
  String get profileTitle => 'Ver adónde van personas como tú (opcional)';

  @override
  String get similarTooltip => 'Sugerencias de personas como yo';

  @override
  String soloMenuPrice(String price) {
    return 'menú para uno aprox. $price';
  }

  @override
  String get myTitle => 'Mi diario de comer solo';

  @override
  String get points => 'Puntos';

  @override
  String get ratings => 'Valoraciones';

  @override
  String get visits => 'Visitados';

  @override
  String get badge => 'Insignia';

  @override
  String get notYet => 'ninguna';

  @override
  String get pointsNote =>
      '100p por tu primera valoración de cada local, e insignias y bonificaciones al llegar a 5 · 20 · 50 valoraciones.';

  @override
  String get favorites => 'Mis favoritos (👍 o más)';

  @override
  String get favoritesEmpty =>
      'Nada todavía. Da 👍 a un local que hayas visitado y aparecerá aquí.';

  @override
  String get notAgain => 'No vuelvo';

  @override
  String get visitsHeader => 'Visitados (automático por GPS)';

  @override
  String get visitsNote =>
      'Se registra con la app abierta, usando el local más cercano. ¿Sitio equivocado? Toca ✕ y también se borra del servidor.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => '¿Tienes un local?';

  @override
  String get ownerArea => 'Página del propietario';

  @override
  String get adRequest => 'Solicitar anuncios';

  @override
  String get registerTitle => 'Registrar mi local';

  @override
  String get myRegistrations => 'Mis solicitudes';

  @override
  String get promise3 => 'Los tres compromisos para quien va solo';

  @override
  String get promise3Body =>
      '① Quien va solo es bienvenido en cualquier mesa ② Una ración individual de verdad (avisa de antemano qué cambia) ③ Sin presiones';

  @override
  String get storeName => 'Nombre del local';

  @override
  String get phoneOptional => 'Teléfono (opcional)';

  @override
  String get kind => 'Tipo';

  @override
  String get cuisinesMulti => 'Cocina (puedes elegir varias)';

  @override
  String get drinksMulti => 'Bebidas (puedes elegir varias)';

  @override
  String get seatQuestion =>
      'Mesas: ¿podrías pedir a quien va solo que comparta mesa en horas punta?';

  @override
  String get shareNoteHint =>
      'Cuándo y qué mesas (p. ej., almuerzo entre semana, mesas de 4)';

  @override
  String get soloNoteHint =>
      'Qué cambia en un pedido individual (p. ej., 4 guarniciones → 3). Déjalo vacío si nada';

  @override
  String get bizDocRequired => 'Foto de la licencia de actividad (obligatoria)';

  @override
  String get bizDocNote =>
      'La foto se sube y se lee automáticamente en nuestro servidor (número de registro, nombre, titular) y se coteja con la Agencia Tributaria de Corea (NTS). Se guarda de forma privada, solo se usa para esta verificación y se borra al eliminar tu cuenta.';

  @override
  String get bizDocUpload => 'Subir licencia de actividad';

  @override
  String get menuPhotosOptional => 'Fotos del menú (opcional, varias)';

  @override
  String get menuPhotosNote =>
      'Leemos los nombres y precios de los platos para el \"Menú para uno\" y las sugerencias.';

  @override
  String get submitRegister => 'Enviar';

  @override
  String get registering => 'Subiendo…';

  @override
  String get registerFree =>
      'El registro es gratis. Cuando un local acumule cierto número de valoraciones podríamos introducir una tarifa; te avisaremos con antelación.';

  @override
  String get needNameAndDoc =>
      'El nombre del local y la foto de la licencia son obligatorios';

  @override
  String get accepted => 'Recibido';

  @override
  String get acceptedBody =>
      'Verificamos la licencia y el local suele aparecer en pocos minutos. Consulta el resultado en \"Mis solicitudes\" abajo.';

  @override
  String registerFailed(String error) {
    return 'No se pudo enviar: $error';
  }

  @override
  String get takePhoto => 'Hacer una foto';

  @override
  String get fromGallery => 'Elegir de la galería';

  @override
  String get regApproved => 'Aprobado · en el mapa';

  @override
  String regRejected(String reason) {
    return 'Rechazado · $reason';
  }

  @override
  String get regError => 'En revisión (reintentando tras un error)';

  @override
  String get regPending => 'En revisión · suele tardar unos minutos';

  @override
  String get adTitle => 'Solicitar anuncios';

  @override
  String get adWhich => '¿Qué anuncio quieres?';

  @override
  String get adPlanTopLocal => 'Espacio patrocinado de barrio';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 locales cercanos se turnan arriba en \"¿Qué como?\" y en la búsqueda. La opción más barata.';

  @override
  String get adPlanTopSolo => 'Espacio patrocinado exclusivo';

  @override
  String get adPlanTopSoloDesc =>
      'Solo tu local arriba en la búsqueda y en Para ti, con la etiqueta \"Patrocinado\".';

  @override
  String get adPlanCoupon => 'Cupón de descuento';

  @override
  String get adPlanCouponDesc =>
      'Un cupón en la página de tu local que los clientes canjean con sus puntos de reseñas.';

  @override
  String get adPlanInsta => 'Anuncios locales en Instagram';

  @override
  String get adPlanInstaDesc =>
      'Creamos y gestionamos por ti una campaña de Instagram segmentada por zona.';

  @override
  String get period => 'Periodo';

  @override
  String get contact => 'Contacto (teléfono o correo)';

  @override
  String get noteOptional => 'Nota (opcional)';

  @override
  String get submit => 'Enviar';

  @override
  String get sending => 'Enviando…';

  @override
  String get adNote =>
      'Los locales patrocinados llevan la etiqueta \"Patrocinado\" y nunca se mezclan con las valoraciones de clientes ni con el orden de certificación. Te daremos el precio cuando te llamemos.';

  @override
  String get adAccepted => 'Solicitud enviada';

  @override
  String get adAcceptedBody =>
      'Te contactaremos en un día para acordar el precio y la fecha de inicio, y te explicaremos el pago.';

  @override
  String get adNeedNameContact => 'Introduce el nombre del local y un contacto';

  @override
  String adFailed(String error) {
    return 'No se pudo enviar: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certificado $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marca asociada · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Apto para ir solo';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Sin verificar';
  }

  @override
  String get myLocation => 'Mi ubicación';

  @override
  String get locationDenied =>
      'El permiso de ubicación está desactivado y no podemos saber dónde estás. Actívalo en Ajustes.';

  @override
  String get locationOff =>
      'Los servicios de ubicación están desactivados. Actívalos en Ajustes.';

  @override
  String get locationFailed =>
      'No se pudo obtener tu ubicación. Inténtalo de nuevo en un momento.';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get findNearby => 'Buscar sitios cercanos';

  @override
  String get noStoresHint => 'Prueba a mover el mapa o a usar menos filtros.';

  @override
  String get deleteMyData => 'Borrar todos mis registros';

  @override
  String get deleteMyDataBody =>
      'Tus valoraciones, visitas, puntos, sexo y franja de edad se borran de nuestro servidor y no se pueden recuperar.';

  @override
  String get deleteMyDataDone => 'Se han borrado todos tus registros.';

  @override
  String get loadFailed => 'No se pudo cargar. Revisa tu conexión.';

  @override
  String get ownerSignIn => 'Acceso para propietarios';

  @override
  String get ownerGate =>
      'Inicia sesión para registrar y gestionar tu local. El registro es gratis.';

  @override
  String get agreeTerms =>
      'Acepto los Términos de uso y la Política de privacidad';

  @override
  String get needAgree => 'Acepta los Términos y la Política de privacidad.';

  @override
  String get soloMainLegend => '👍 = buen plato principal para uno';

  @override
  String get noRatingsHint =>
      'Aún sin valoraciones. Si has estado aquí, deja la primera.';

  @override
  String get navDefault => 'Mapas';

  @override
  String get tooMany => 'Demasiadas solicitudes. Inténtalo más tarde.';

  @override
  String get reachWalk => 'A pie';

  @override
  String reachCar(int n) {
    return '$n min en coche';
  }

  @override
  String get reachCarHour => '1 h en coche';

  @override
  String etaCar(int n) {
    return '~$n min en coche';
  }

  @override
  String etaWalk(int n) {
    return '~$n min a pie';
  }

  @override
  String get navTransit => 'Transporte público y a pie';

  @override
  String get navCar => 'En coche (navegador)';

  @override
  String get partnerRequest => 'Solicitar asociación';

  @override
  String get partnerTitle => 'Solicitud de asociación';

  @override
  String get partnerIntro =>
      'Los locales que se comprometen con los tres principios reciben la marca \"Certificado para comer solo\" y una pegatina para la puerta. Por ahora es gratis. Solo necesitas una foto del certificado de registro de empresa; de ahí leemos el nombre y la dirección del local.';

  @override
  String get partnerP1 =>
      'Mesas: quien va solo puede ocupar cualquier mesa libre. Si podemos pedir compartir mesa, lo avisamos de antemano.';

  @override
  String get partnerP2 =>
      'Raciones: aceptamos pedidos individuales. Cualquier diferencia se indica en la carta y en la app.';

  @override
  String get partnerP3 =>
      'Trato: sin presiones, sin prisas, la misma bienvenida.';

  @override
  String get partnerPhone => 'Teléfono';

  @override
  String get partnerContact => 'Persona de contacto';

  @override
  String get partnerNote => 'Nota (opcional)';

  @override
  String get partnerSubmit => 'Enviar solicitud';

  @override
  String get partnerNeedAgree => 'Acepta los tres principios.';

  @override
  String partnerDone(String no) {
    return 'Número de solicitud $no\nNuestro equipo la revisará y aprobará. Indica este número cuando nos contactes.';
  }

  @override
  String get partnersHeader => 'Solicitudes de asociación';

  @override
  String get partnerPending => 'En revisión';

  @override
  String get partnerApproved => 'Aprobada';

  @override
  String partnerRejected(String reason) {
    return 'En espera: $reason';
  }

  @override
  String get partnerFailed =>
      'No se pudo enviar la solicitud. Inténtalo de nuevo en un momento.';

  @override
  String get partnerBizDoc => 'Certificado de registro de empresa';

  @override
  String get partnerBizHint => 'Hazla de frente para que el texto se lea bien.';

  @override
  String get partnerNeedDoc => 'Añade la foto del certificado y un teléfono.';

  @override
  String get qrLink => 'Vincular pegatinas QR';

  @override
  String get qrIntro =>
      'Pega la pegatina y escanéala aquí para vincularla a este local. Para las pegatinas de mesa, elige primero el número; sube de uno en uno tras cada escaneo.';

  @override
  String get qrDoor => 'Puerta';

  @override
  String get qrTable => 'Mesa';

  @override
  String get qrCodeHint =>
      'Código de 6 caracteres de la pegatina (si falla la cámara)';

  @override
  String get qrLinkManual => 'Vincular con código';

  @override
  String get qrNone => 'Aún no hay pegatinas vinculadas.';

  @override
  String get qrFail => 'No se pudo vincular. Revisa el código de la pegatina.';

  @override
  String qrLinked(String where, String code) {
    return 'Vinculada a $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Mesa $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n escaneos · $m en 30 días';
  }

  @override
  String get travelerMode => 'Modo viajero';

  @override
  String get travelerHint =>
      'Primero las especialidades locales y luego los platos coreanos más reseñados en blogs de comida.';

  @override
  String get googleReviews => 'Reseñas de Google Maps';

  @override
  String get countryLabel => '¿De dónde eres? (opcional)';

  @override
  String get ratingsByCountry => 'Valoraciones por nacionalidad';

  @override
  String dishFind(String name) {
    return 'Buscar sitios con $name';
  }

  @override
  String get dishKnownFor => 'Especialidad';

  @override
  String get dishKoreanName => 'Nombre en coreano';

  @override
  String get dishGuess =>
      'Deducido del nombre y la categoría del local, así que el menú real puede ser distinto.';

  @override
  String get partnerStoreName => 'Nombre del local';

  @override
  String get partnerBizLater =>
      'No necesitas el certificado ahora. Puedes subirlo más tarde.';

  @override
  String get partnerNeedName => 'Escribe el nombre del local y un teléfono.';

  @override
  String get partnerAddBiz => 'Subir certificado de negocio';

  @override
  String get partnerAddMenu => 'Subir fotos del menú';

  @override
  String get partnerAttached => 'Subido.';

  @override
  String get closedNow => 'Cerrado ahora';

  @override
  String get openOnly => 'Solo lugares abiertos';

  @override
  String showClosed(int n) {
    return 'Ver también $n lugares cerrados';
  }

  @override
  String continueWith(String name) {
    return 'Continuar con $name';
  }

  @override
  String get orEmail => 'o usa el correo';

  @override
  String get socialAgree =>
      'Al continuar aceptas los Términos de uso y la Política de privacidad.';

  @override
  String get loginCancelled => 'Inicio de sesión cancelado.';

  @override
  String get viewAsGuest => 'Ver cómo lo ven los clientes';

  @override
  String get ownerAlsoGuest =>
      'Tu cuenta de propietario también funciona como cuenta de cliente: explora las pestañas Buscar, Sugerencias y Mi diario.';

  @override
  String get menuManage => 'Carta y traducción';

  @override
  String get menuIntro =>
      'Añade tus platos y precios. Buscamos cada nombre en nuestro diccionario de comida y lo mostramos a los clientes en 30 idiomas.';

  @override
  String get menuAdd => 'Añadir plato';

  @override
  String get menuEdit => 'Editar plato';

  @override
  String get menuName => 'Nombre (en coreano)';

  @override
  String get menuPrice => 'Precio (wones)';

  @override
  String get menuEnName => 'Nombre en inglés (opcional)';

  @override
  String get menuEnHint => 'Rellénalo si la traducción es incorrecta o falta.';

  @override
  String get menuSolo => 'Apto para uno';

  @override
  String get menuSide => 'Guarnición o bebida';

  @override
  String get menuSave => 'Guardar y traducir';

  @override
  String get menuSaved => 'Guardado.';

  @override
  String get menuUnsaved => 'Tienes cambios sin guardar.';

  @override
  String get menuEmpty => 'Aún no hay platos. Añade el primero.';

  @override
  String get menuPreviewLang => 'Idioma de vista previa';

  @override
  String get menuHowDict => 'Diccionario';

  @override
  String get menuHowPart => 'Revísalo';

  @override
  String get menuHowOwner => 'Tu texto';

  @override
  String get menuHowRoman => 'Solo sonido';

  @override
  String get menuHowHelp =>
      'Los platos marcados con «Revísalo» o «Solo sonido» no se encontraron exactamente en el diccionario. Toca el plato y añade un nombre en inglés.';

  @override
  String get menuOpenGuest => 'Carta para clientes';

  @override
  String get menuOpenPrint => 'Imprimir carta (PDF)';

  @override
  String get menuNeedQr =>
      'Crea primero un QR: la carta se abre desde su enlace.';

  @override
  String get menuBadInput => 'Introduce un nombre y un precio.';

  @override
  String menuSaveFail(String reason) {
    return 'No se pudo guardar. $reason';
  }

  @override
  String get menuDelete => 'Eliminar';

  @override
  String get menuDone => 'Listo';

  @override
  String get qrMake => 'Crear un QR';

  @override
  String get qrMakeIntro =>
      'Crea un QR para la puerta o para cada mesa e imprímelo tú mismo. Los clientes lo escanean para leer tu carta en su idioma.';

  @override
  String qrMakeButton(String where) {
    return 'Crear QR para $where';
  }

  @override
  String get qrMadeNone => 'Aún no hay ningún QR.';

  @override
  String get qrOpenImage => 'Abrir imagen del QR';

  @override
  String get qrCopy => 'Copiar enlace';

  @override
  String get qrCopied => 'Copiado.';

  @override
  String get qrMakeFail => 'No se pudo crear el QR. Inténtalo de nuevo.';
}
