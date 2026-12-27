// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Honbap: Table for One';

  @override
  String get appShortName => 'Honbap';

  @override
  String get tabFind => 'Buscar';

  @override
  String get tabRecommend => 'Para você';

  @override
  String get tabMy => 'Meu diário';

  @override
  String get tabOwner => 'Proprietário';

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
  String get confirm => 'OK';

  @override
  String get close => 'Fechar';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get onboardTitle => 'Só lugares que recebem bem quem come sozinho';

  @override
  String get onboardSub =>
      'Os estabelecimentos certificados se comprometem com estas três coisas. Os outros são candidatos que parecem bons para comer sozinho.';

  @override
  String get principleSeatTitle => 'Qualquer mesa';

  @override
  String get principleSeatBody =>
      'Quem está sozinho pode sentar numa mesa de 2 ou 4 lugares se estiver livre. Lugares que podem pedir para dividir a mesa avisam antes.';

  @override
  String get principleMealTitle => 'Uma porção individual de verdade';

  @override
  String get principleMealBody =>
      'Porções individuais são bem-vindas. Lugares que servem menos acompanhamentos avisam antes.';

  @override
  String get principleRespectTitle => 'Sem pressão';

  @override
  String get principleRespectBody =>
      'Ninguém apressa você nem pede para trocar de lugar.';

  @override
  String get onboardLocation =>
      'Permita a localização para ver sugestões por perto. Com o app aberto, ficar mais de 10 minutos perto de um lugar o registra como \"visitado\" — você pode apagar qualquer visita em Meu diário.';

  @override
  String get start => 'Começar';

  @override
  String get roleTitle => 'Como você vai usar o app?';

  @override
  String get roleCustomer => 'Sou cliente';

  @override
  String get roleCustomerBody =>
      'Sem cadastro. Avaliações e visitas ficam no nosso servidor com um ID de dispositivo anônimo, e você pode apagar tudo em Meu diário.';

  @override
  String get roleOwner => 'Entrar como proprietário';

  @override
  String get roleOwnerBody =>
      'Cadastre seu estabelecimento com o alvará e gerencie seu cardápio e seus códigos QR.';

  @override
  String get ownerLoginTitle => 'Entrar como proprietário';

  @override
  String get ownerSignupTitle => 'Cadastro de proprietário';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get passwordHint => 'Mínimo de 8 caracteres';

  @override
  String get ownerName => 'Nome ou nome do estabelecimento';

  @override
  String get phone => 'Telefone';

  @override
  String get signIn => 'Entrar';

  @override
  String get signUp => 'Cadastrar';

  @override
  String get switchToSignup => 'Não tem conta? Cadastre-se';

  @override
  String get switchToLogin => 'Já tem conta? Entre';

  @override
  String get loginFailed => 'E-mail ou senha incorretos';

  @override
  String get emailExists => 'Este e-mail já está cadastrado';

  @override
  String authFailed(String error) {
    return 'Não foi possível entrar: $error';
  }

  @override
  String get ownerTerms =>
      'Ao se cadastrar, você concorda que os dados da sua empresa sejam verificados junto à Receita da Coreia (NTS).';

  @override
  String get ownerHomeTitle => 'Proprietário';

  @override
  String get howItWorks =>
      'Cadastre seu estabelecimento (grátis) → o registro da empresa é verificado automaticamente → após a aprovação, ele aparece no mapa como lugar certificado para comer sozinho.';

  @override
  String get myStores => 'Meus estabelecimentos';

  @override
  String get noStores =>
      'Nenhum estabelecimento ainda. Envie uma foto do seu alvará e você aparece em minutos.';

  @override
  String get registerStore => 'Cadastrar estabelecimento';

  @override
  String get free => 'Grátis';

  @override
  String get sponsorBuy => 'Comprar espaço patrocinado';

  @override
  String sponsoredUntil(String date) {
    return 'Patrocinado até $date';
  }

  @override
  String get notSponsored => 'Sem patrocínio';

  @override
  String get registrationsHeader => 'Pedidos de cadastro';

  @override
  String get ordersHeader => 'Pagamentos';

  @override
  String get orderPaid => 'Pago';

  @override
  String get orderPending => 'Pendente';

  @override
  String get orderFailed => 'Falhou';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountBody =>
      'Seu e-mail, senha, nome, telefone, pedidos de cadastro (incluindo o registro da empresa e as fotos do cardápio) e pedidos de anúncio são apagados na hora e não podem ser recuperados. Os estabelecimentos aprovados continuam no mapa, mas deixam de estar ligados a esta conta. Os registros de pagamento são mantidos pelo prazo exigido por lei.';

  @override
  String get deleteAccountDone => 'Sua conta foi excluída.';

  @override
  String get deleteAccountFailed =>
      'Não foi possível excluir a conta. Tente de novo daqui a pouco.';

  @override
  String get privacyPolicy => 'Privacidade';

  @override
  String get termsOfUse => 'Termos';

  @override
  String get support => 'Suporte';

  @override
  String get signOut => 'Sair';

  @override
  String get adInquiry => 'Consulta sobre cupons e anúncios no Instagram';

  @override
  String loggedInAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String get payTitle => 'Espaço patrocinado';

  @override
  String get chooseStore => 'Qual estabelecimento?';

  @override
  String get chooseProduct => 'Produto';

  @override
  String get duration => 'Duração';

  @override
  String monthsN(int n) {
    return '$n mês(es)';
  }

  @override
  String perMonth(String price) {
    return '$price/mês';
  }

  @override
  String total(String amount) {
    return 'Total $amount';
  }

  @override
  String get payNow => 'Pagar';

  @override
  String get payOpening =>
      'A página de pagamento abriu no navegador. Volte aqui quando terminar.';

  @override
  String get payWaiting => 'Aguardando pagamento…';

  @override
  String get payDone => 'Pago. Seu espaço patrocinado já está no ar.';

  @override
  String payFailed(String reason) {
    return 'O pagamento falhou: $reason';
  }

  @override
  String get payNeedStore =>
      'Primeiro cadastre um estabelecimento e aguarde a aprovação.';

  @override
  String get payTestNote => 'Modo de pagamento de teste — nada é cobrado.';

  @override
  String get priceOnRequest => 'Sob consulta';

  @override
  String get sponsorExplain =>
      'Estabelecimentos patrocinados aparecem primeiro na busca e em Para você, sempre com a marca \"Patrocinado\". Isso nunca se mistura com as avaliações dos clientes.';

  @override
  String get searchHint => 'Lugar, prato, bairro ou estação';

  @override
  String get placesHeader => 'Locais';

  @override
  String get storesHeader => 'Estabelecimentos';

  @override
  String get noStoresYet => 'Nenhum estabelecimento encontrado ainda';

  @override
  String searchNothing(String q) {
    return 'Nenhum resultado para \"$q\"';
  }

  @override
  String get filterHonbap => 'Comer sozinho';

  @override
  String get filterHonsul => 'Beber sozinho';

  @override
  String get reset => 'Limpar';

  @override
  String get registerMyStore => 'Cadastrar meu estabelecimento';

  @override
  String get sponsored => 'Patrocinado';

  @override
  String get visitedBefore => 'Já fui';

  @override
  String menuMatch(String menu) {
    return 'Cardápio: $menu';
  }

  @override
  String get mapNeedsKey =>
      'Adicione o Client ID do Naver Map para ver o mapa aqui.\n(--dart-define-from-file=config/dart_defines.json)';

  @override
  String get promise => 'Compromisso solo';

  @override
  String get soloMenu => 'Prato para um';

  @override
  String get approx => 'aprox. ';

  @override
  String get estimateNote =>
      'Preços marcados como \"aprox.\" são estimativas ainda não confirmadas pelo estabelecimento. O preço real pode variar.';

  @override
  String get ourRatings => 'Avaliações dos clientes';

  @override
  String get naverReviews => 'Avaliações no Naver';

  @override
  String get directions => 'Como chegar';

  @override
  String get didYouVisit => 'Já esteve aqui?';

  @override
  String get myRating => 'Minha avaliação (toque para mudar)';

  @override
  String get markVisited => 'Marcar como visitado';

  @override
  String get markedVisited => 'Visitado (toque para remover)';

  @override
  String get visitedSaved => 'Salvo como visitado';

  @override
  String get visitedRemoved => 'Visita removida';

  @override
  String get reportButton => 'Não aceita quem vem sozinho, ou fechou';

  @override
  String get reportWhat => 'O que estava errado?';

  @override
  String reportDone(String reason, int n) {
    return 'Denúncia enviada ($reason, $n até agora). Vamos verificar e atualizar.';
  }

  @override
  String get preCertCandidate =>
      'Ainda não certificado. Aparece como candidato porque as pessoas o buscam com \"comer sozinho\". Se não for o caso, avise abaixo.';

  @override
  String get preCertFranchise =>
      'Ainda não certificado, mas aqui é comum comer sozinho.';

  @override
  String get seat => 'Mesa';

  @override
  String get seatPromise => 'Sente onde quiser';

  @override
  String get meal => 'Refeição';

  @override
  String get mealPromise => 'Uma porção individual de verdade';

  @override
  String get sameForSolo => 'Pedidos individuais são servidos igual';

  @override
  String get service => 'Atendimento';

  @override
  String get servicePromise => 'Sem pressão';

  @override
  String headsUp(Object note) {
    return 'Atenção: $note';
  }

  @override
  String get noRatingsYet => 'Ainda sem avaliações';

  @override
  String ratingLine(String avg, int n) {
    return '$avg · $n avaliações';
  }

  @override
  String howWasIt(String name) {
    return 'Como foi em $name?';
  }

  @override
  String get tapOnce => 'É só um toque. A primeira avaliação vale 100p.';

  @override
  String get later => 'Depois';

  @override
  String get recTitle => 'Onde você vai comer sozinho hoje?';

  @override
  String get recSub =>
      'Num raio de 3 km, consideramos sua faixa de preço habitual, a distância, as avaliações e os lugares onde você já foi.';

  @override
  String get surpriseButton => 'Me surpreenda';

  @override
  String get byScore => 'Por pontuação';

  @override
  String get all => 'Todos';

  @override
  String recError(String error) {
    return 'Não foi possível carregar as sugestões: $error';
  }

  @override
  String get recEmpty => 'Ainda não há estabelecimentos cadastrados por perto';

  @override
  String get profileTitle => 'Veja aonde vão pessoas como você (opcional)';

  @override
  String get similarTooltip => 'Sugestões de pessoas como eu';

  @override
  String soloMenuPrice(String price) {
    return 'prato para um aprox. $price';
  }

  @override
  String get myTitle => 'Meu diário de comer sozinho';

  @override
  String get points => 'Pontos';

  @override
  String get ratings => 'Avaliações';

  @override
  String get visits => 'Visitados';

  @override
  String get badge => 'Selo';

  @override
  String get notYet => 'nenhum';

  @override
  String get pointsNote =>
      '100p pela primeira avaliação de cada estabelecimento, e selos e bônus com 5 · 20 · 50 avaliações.';

  @override
  String get favorites => 'Meus favoritos (👍 ou mais)';

  @override
  String get favoritesEmpty =>
      'Nada ainda. Dê 👍 a um lugar que você visitou e ele aparece aqui.';

  @override
  String get notAgain => 'Não volto';

  @override
  String get visitsHeader => 'Visitados (automático por GPS)';

  @override
  String get visitsNote =>
      'Registrado com o app aberto, usando o estabelecimento mais próximo. Lugar errado? Toque em ✕ — ele também é apagado do servidor.';

  @override
  String get auto => 'auto';

  @override
  String get manual => 'manual';

  @override
  String get areYouOwner => 'Você tem um estabelecimento?';

  @override
  String get ownerArea => 'Página do proprietário';

  @override
  String get adRequest => 'Pedir anúncios';

  @override
  String get registerTitle => 'Cadastrar meu estabelecimento';

  @override
  String get myRegistrations => 'Meus pedidos';

  @override
  String get promise3 => 'Os três compromissos com quem vem sozinho';

  @override
  String get promise3Body =>
      '① Quem vem sozinho é bem-vindo em qualquer mesa ② Uma porção individual de verdade (avise antes o que muda) ③ Sem pressão';

  @override
  String get storeName => 'Nome do estabelecimento';

  @override
  String get phoneOptional => 'Telefone (opcional)';

  @override
  String get kind => 'Tipo';

  @override
  String get cuisinesMulti => 'Culinária (escolha várias)';

  @override
  String get drinksMulti => 'Bebidas (escolha várias)';

  @override
  String get seatQuestion =>
      'Mesas — você pode pedir a quem está sozinho para dividir a mesa em horários de pico?';

  @override
  String get shareNoteHint =>
      'Quando e quais mesas (ex.: almoço em dias úteis, mesas de 4)';

  @override
  String get soloNoteHint =>
      'O que muda num pedido individual (ex.: 4 acompanhamentos → 3). Deixe vazio se nada muda';

  @override
  String get bizDocRequired => 'Foto do alvará (obrigatória)';

  @override
  String get bizDocNote =>
      'A foto é enviada e lida automaticamente no nosso servidor (número de registro, nome, responsável) e conferida com a Receita da Coreia (NTS). Fica guardada de forma privada, é usada só para esta verificação e é apagada quando você exclui a conta.';

  @override
  String get bizDocUpload => 'Enviar alvará';

  @override
  String get menuPhotosOptional => 'Fotos do cardápio (opcional, várias)';

  @override
  String get menuPhotosNote =>
      'Lemos os nomes e preços dos pratos para o \"Prato para um\" e as sugestões.';

  @override
  String get submitRegister => 'Enviar';

  @override
  String get registering => 'Enviando…';

  @override
  String get registerFree =>
      'O cadastro é grátis. Quando um estabelecimento acumular certo número de avaliações, poderemos cobrar uma taxa — você será avisado com antecedência.';

  @override
  String get needNameAndDoc =>
      'Nome do estabelecimento e foto do alvará são obrigatórios';

  @override
  String get accepted => 'Recebido';

  @override
  String get acceptedBody =>
      'Verificamos o alvará e o estabelecimento costuma aparecer em poucos minutos. Veja o resultado em \"Meus pedidos\" abaixo.';

  @override
  String registerFailed(String error) {
    return 'Não foi possível enviar: $error';
  }

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get fromGallery => 'Escolher da galeria';

  @override
  String get regApproved => 'Aprovado · no mapa';

  @override
  String regRejected(String reason) {
    return 'Recusado · $reason';
  }

  @override
  String get regError => 'Em análise (tentando de novo após um erro)';

  @override
  String get regPending => 'Em análise · costuma levar poucos minutos';

  @override
  String get adTitle => 'Pedir anúncios';

  @override
  String get adWhich => 'Que anúncio você quer?';

  @override
  String get adPlanTopLocal => 'Espaço patrocinado do bairro';

  @override
  String get adPlanTopLocalDesc =>
      '5–10 estabelecimentos próximos se revezam no topo de \"O que eu como?\" e da busca. O mais barato.';

  @override
  String get adPlanTopSolo => 'Espaço patrocinado exclusivo';

  @override
  String get adPlanTopSoloDesc =>
      'Só o seu estabelecimento no topo da busca e de Para você, com a marca \"Patrocinado\".';

  @override
  String get adPlanCoupon => 'Cupom de desconto';

  @override
  String get adPlanCouponDesc =>
      'Um cupom na página do seu estabelecimento que os clientes resgatam com pontos de avaliação.';

  @override
  String get adPlanInsta => 'Anúncios locais no Instagram';

  @override
  String get adPlanInstaDesc =>
      'Criamos e gerenciamos para você uma campanha no Instagram segmentada por região.';

  @override
  String get period => 'Período';

  @override
  String get contact => 'Contato (telefone ou e-mail)';

  @override
  String get noteOptional => 'Observação (opcional)';

  @override
  String get submit => 'Enviar';

  @override
  String get sending => 'Enviando…';

  @override
  String get adNote =>
      'Estabelecimentos patrocinados levam a marca \"Patrocinado\" e nunca se misturam com as avaliações dos clientes nem com a ordem de certificação. Informamos o preço quando ligarmos.';

  @override
  String get adAccepted => 'Pedido enviado';

  @override
  String get adAcceptedBody =>
      'Entraremos em contato em até um dia para combinar preço e data de início, e explicaremos o pagamento.';

  @override
  String get adNeedNameContact =>
      'Informe o nome do estabelecimento e um contato';

  @override
  String adFailed(String error) {
    return 'Não foi possível enviar: $error';
  }

  @override
  String badgeCertified(String kind) {
    return 'Certificado $kind';
  }

  @override
  String badgePartner(String kind) {
    return 'Marca parceira · $kind';
  }

  @override
  String badgeOk(String kind) {
    return 'Bom para ir sozinho';
  }

  @override
  String badgeCandidate(String kind) {
    return 'Não verificado';
  }

  @override
  String get myLocation => 'Minha localização';

  @override
  String get locationDenied =>
      'A permissão de localização está desativada, então não sabemos onde você está. Ative-a nos Ajustes.';

  @override
  String get locationOff =>
      'Os serviços de localização estão desativados. Ative-os nos Ajustes.';

  @override
  String get locationFailed =>
      'Não foi possível obter sua localização. Tente de novo daqui a pouco.';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get findNearby => 'Buscar lugares por perto';

  @override
  String get noStoresHint => 'Tente mover o mapa ou usar menos filtros.';

  @override
  String get deleteMyData => 'Apagar todos os meus registros';

  @override
  String get deleteMyDataBody =>
      'Suas avaliações, visitas, pontos, gênero e faixa etária são apagados do nosso servidor e não podem ser recuperados.';

  @override
  String get deleteMyDataDone => 'Todos os seus registros foram apagados.';

  @override
  String get loadFailed => 'Não foi possível carregar. Verifique sua conexão.';

  @override
  String get ownerSignIn => 'Entrar como proprietário';

  @override
  String get ownerGate =>
      'Entre para cadastrar e gerenciar seu estabelecimento. O cadastro é grátis.';

  @override
  String get agreeTerms =>
      'Concordo com os Termos de Uso e a Política de Privacidade';

  @override
  String get needAgree => 'Aceite os Termos e a Política de Privacidade.';

  @override
  String get soloMainLegend => '👍 = bom prato principal para um';

  @override
  String get noRatingsHint =>
      'Ainda sem avaliações. Se você já esteve aqui, deixe a primeira.';

  @override
  String get navDefault => 'Mapas';

  @override
  String get tooMany => 'Muitas solicitações. Tente de novo mais tarde.';

  @override
  String get reachWalk => 'A pé';

  @override
  String reachCar(int n) {
    return '$n min de carro';
  }

  @override
  String get reachCarHour => '1 h de carro';

  @override
  String etaCar(int n) {
    return '~$n min de carro';
  }

  @override
  String etaWalk(int n) {
    return '~$n min a pé';
  }

  @override
  String get navTransit => 'Transporte público e a pé';

  @override
  String get navCar => 'De carro (navegação)';

  @override
  String get partnerRequest => 'Pedir parceria';

  @override
  String get partnerTitle => 'Pedido de parceria';

  @override
  String get partnerIntro =>
      'Estabelecimentos que se comprometem com os três princípios recebem o selo \"Certificado para comer sozinho\" e um adesivo para a porta. Por enquanto é grátis. O único documento necessário é uma foto do registro da empresa; dele lemos o nome e o endereço do estabelecimento.';

  @override
  String get partnerP1 =>
      'Mesas — quem vem sozinho pode ocupar qualquer mesa livre. Se pudermos pedir para dividir a mesa, avisamos antes.';

  @override
  String get partnerP2 =>
      'Porções — aceitamos pedidos individuais. Qualquer diferença é informada no cardápio e no app.';

  @override
  String get partnerP3 =>
      'Atendimento — sem pressão, sem pressa, a mesma recepção.';

  @override
  String get partnerPhone => 'Telefone';

  @override
  String get partnerContact => 'Nome do contato';

  @override
  String get partnerNote => 'Observação (opcional)';

  @override
  String get partnerSubmit => 'Enviar pedido';

  @override
  String get partnerNeedAgree => 'Aceite os três princípios.';

  @override
  String partnerDone(String no) {
    return 'Número do pedido $no\nNossa equipe vai analisar e aprovar. Informe este número quando falar conosco.';
  }

  @override
  String get partnersHeader => 'Pedidos de parceria';

  @override
  String get partnerPending => 'Em análise';

  @override
  String get partnerApproved => 'Aprovado';

  @override
  String partnerRejected(String reason) {
    return 'Em espera: $reason';
  }

  @override
  String get partnerFailed =>
      'Não foi possível enviar o pedido. Tente de novo daqui a pouco.';

  @override
  String get partnerBizDoc => 'Registro da empresa';

  @override
  String get partnerBizHint =>
      'Fotografe de frente para o texto ficar legível.';

  @override
  String get partnerNeedDoc => 'Adicione a foto do registro e um telefone.';

  @override
  String get qrLink => 'Vincular adesivos QR';

  @override
  String get qrIntro =>
      'Cole o adesivo e escaneie aqui para vinculá-lo a este estabelecimento. Para adesivos de mesa, escolha o número antes; ele sobe um a cada escaneamento.';

  @override
  String get qrDoor => 'Porta';

  @override
  String get qrTable => 'Mesa';

  @override
  String get qrCodeHint =>
      'Código de 6 caracteres do adesivo (se a câmera falhar)';

  @override
  String get qrLinkManual => 'Vincular pelo código';

  @override
  String get qrNone => 'Nenhum adesivo vinculado ainda.';

  @override
  String get qrFail =>
      'Não foi possível vincular. Confira o código do adesivo.';

  @override
  String qrLinked(String where, String code) {
    return 'Vinculado a $where ($code)';
  }

  @override
  String qrTableN(String n) {
    return 'Mesa $n';
  }

  @override
  String qrScans(String n, String m) {
    return '$n escaneamentos · $m em 30 dias';
  }

  @override
  String get travelerMode => 'Modo viajante';

  @override
  String get travelerHint =>
      'Primeiro as especialidades locais, depois os pratos coreanos mais citados em blogs de comida.';

  @override
  String get googleReviews => 'Avaliações no Google Maps';

  @override
  String get countryLabel => 'De onde você é? (opcional)';

  @override
  String get ratingsByCountry => 'Avaliações por nacionalidade';

  @override
  String dishFind(String name) {
    return 'Buscar lugares que servem $name';
  }

  @override
  String get dishKnownFor => 'Especialidade';

  @override
  String get dishKoreanName => 'Nome em coreano';

  @override
  String get dishGuess =>
      'Deduzido do nome e da categoria do estabelecimento, então o cardápio real pode ser diferente.';

  @override
  String get partnerStoreName => 'Nome do estabelecimento';

  @override
  String get partnerBizLater =>
      'Você não precisa enviar o registro da empresa agora; pode adicioná-lo depois.';

  @override
  String get partnerNeedName =>
      'Informe o nome do estabelecimento e um telefone.';

  @override
  String get partnerAddBiz => 'Enviar registro da empresa';

  @override
  String get partnerAddMenu => 'Enviar fotos do cardápio';

  @override
  String get partnerAttached => 'Enviado.';

  @override
  String get closedNow => 'Fechado agora';

  @override
  String get openOnly => 'Mostrar só locais abertos';

  @override
  String showClosed(int n) {
    return 'Mostrar também $n locais fechados';
  }

  @override
  String continueWith(String name) {
    return 'Continuar com $name';
  }

  @override
  String get orEmail => 'ou use o e-mail';

  @override
  String get socialAgree =>
      'Ao continuar, você concorda com os Termos de Uso e a Política de Privacidade.';

  @override
  String get loginCancelled => 'O login foi cancelado.';

  @override
  String get viewAsGuest => 'Ver como os clientes veem';

  @override
  String get ownerAlsoGuest =>
      'Sua conta de proprietário também funciona como conta de cliente — as abas Buscar, Sugestões e Meu diário são suas.';

  @override
  String get menuManage => 'Cardápio e tradução';

  @override
  String get menuIntro =>
      'Adicione seus pratos e preços. Buscamos cada nome no nosso dicionário de comidas e mostramos aos clientes em 30 idiomas.';

  @override
  String get menuAdd => 'Adicionar item';

  @override
  String get menuEdit => 'Editar item';

  @override
  String get menuName => 'Nome (em coreano)';

  @override
  String get menuPrice => 'Preço (wons)';

  @override
  String get menuEnName => 'Nome em inglês (opcional)';

  @override
  String get menuEnHint => 'Preencha se a tradução estiver errada ou faltando.';

  @override
  String get menuSolo => 'Serve para um';

  @override
  String get menuSide => 'Acompanhamento ou bebida';

  @override
  String get menuSave => 'Salvar e traduzir';

  @override
  String get menuSaved => 'Salvo.';

  @override
  String get menuUnsaved => 'Você tem alterações não salvas.';

  @override
  String get menuEmpty => 'Nenhum item ainda. Adicione seu primeiro prato.';

  @override
  String get menuPreviewLang => 'Idioma da prévia';

  @override
  String get menuHowDict => 'Dicionário';

  @override
  String get menuHowPart => 'Verifique';

  @override
  String get menuHowOwner => 'Seu texto';

  @override
  String get menuHowRoman => 'Só o som';

  @override
  String get menuHowHelp =>
      'Os itens marcados com “Verifique” ou “Só o som” não foram encontrados exatamente no dicionário. Toque no item e adicione um nome em inglês.';

  @override
  String get menuOpenGuest => 'Cardápio do cliente';

  @override
  String get menuOpenPrint => 'Imprimir cardápio (PDF)';

  @override
  String get menuNeedQr =>
      'Crie um QR primeiro — o cardápio abre pelo link dele.';

  @override
  String get menuBadInput => 'Informe um nome e um preço.';

  @override
  String menuSaveFail(String reason) {
    return 'Não foi possível salvar. $reason';
  }

  @override
  String get menuDelete => 'Excluir';

  @override
  String get menuDone => 'Concluir';

  @override
  String get qrMake => 'Criar um QR';

  @override
  String get qrMakeIntro =>
      'Crie um QR para a porta ou para cada mesa e imprima você mesmo. Os clientes escaneiam para ler seu cardápio no idioma deles.';

  @override
  String qrMakeButton(String where) {
    return 'Criar QR para $where';
  }

  @override
  String get qrMadeNone => 'Nenhum QR ainda.';

  @override
  String get qrOpenImage => 'Abrir imagem do QR';

  @override
  String get qrCopy => 'Copiar link';

  @override
  String get qrCopied => 'Copiado.';

  @override
  String get qrMakeFail => 'Não foi possível criar o QR. Tente novamente.';
}
