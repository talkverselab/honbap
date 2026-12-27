import 'data/find_bus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';

import 'data/api_store_repository.dart';
import 'data/app_settings.dart';
import 'data/auth.dart';
import 'data/device.dart';
import 'data/store_repository.dart';
import 'edition.dart';
import 'util/languages.dart';
import 'l10n/l10n.dart';
import 'util/layout.dart';
import 'screens/home_screen.dart';
import 'screens/my_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/owner_home_screen.dart';
import 'screens/recommend_screen.dart';
import 'screens/role_screen.dart';
import 'services/usage_tracker.dart';
import 'services/visit_tracker.dart';
import 'theme.dart';

/// 네이버 클라우드 콘솔(Maps > Application)의 Client ID.
/// `flutter run --dart-define=NAVER_MAP_CLIENT_ID=...` 로 넣는다. 비어 있으면 지도 대신 목록만 보인다.
const naverMapClientId = String.fromEnvironment('NAVER_MAP_CLIENT_ID');

/// API = Cloudflare Worker `honbap-api`(D1·R2). `config/dart_defines.json` 의 HONBAP_API_BASE.
const apiBase = String.fromEnvironment(
  'HONBAP_API_BASE',
  defaultValue: 'https://api.honbob.app',
);

/// 보조 서버(본 서버가 안 될 때만). 주소가 정해지면 `config/dart_defines.json` 의 HONBAP_API_BACKUP 에 넣는다 — 비어 있으면 쓰지 않음.
const apiBackup = String.fromEnvironment('HONBAP_API_BACKUP');

/// `--dart-define=USE_SAMPLE=true` 면 가상 가게로 실행(화면 확인용).
const useSample = bool.fromEnvironment('USE_SAMPLE');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (naverMapClientId.isNotEmpty) {
    await FlutterNaverMap().init(
      clientId: naverMapClientId,
      onAuthFailed: (ex) => debugPrint('네이버 지도 인증 실패: $ex'),
    );
  }
  await Device.init();
  await AppSettings.init();
  await Auth.init();
  final onboard = await OnboardingScreen.needed();
  StoreRepository repository;
  if (useSample) {
    repository = SampleStoreRepository();
  } else {
    repository = ApiStoreRepository(apiBase, backup: apiBackup);
  }
  runApp(HonbapApp(repository: repository, onboard: onboard));
}

class HonbapApp extends StatefulWidget {
  const HonbapApp({super.key, required this.repository, this.onboard = false});

  final StoreRepository repository;
  final bool onboard;

  @override
  State<HonbapApp> createState() => _HonbapAppState();
}

class _HonbapAppState extends State<HonbapApp> {
  late bool _onboard = widget.onboard;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: AppSettings.locale,
      builder: (_, locale, _) => ValueListenableBuilder<String?>(
        valueListenable: AppSettings.role,
        builder: (_, role, _) => MaterialApp(
          onGenerateTitle: (c) => isTravel ? travelTitle : AppLocalizations.of(c).appTitle,
          theme: honbapTheme(),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: editionLocales,
          home: _onboard
              ? OnboardingScreen(onDone: () => setState(() => _onboard = false))
              : role == null
              ? RoleScreen(
                  repository: widget.repository,
                  onDone: () => setState(() {}),
                )
              : _Shell(
                  repository: widget.repository,
                  mapEnabled: naverMapClientId.isNotEmpty,
                  owner: role == 'owner',
                ),
        ),
      ),
    );
  }
}

class _Shell extends StatefulWidget {
  const _Shell({
    required this.repository,
    required this.mapEnabled,
    required this.owner,
  });

  final StoreRepository repository;
  final bool mapEnabled;
  final bool owner;

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> with WidgetsBindingObserver {
  int _tab = 0;
  late final VisitTracker _tracker = VisitTracker(widget.repository);
  late final UsageTracker _usage = UsageTracker(widget.repository);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tracker.onVisit = (id, name) {
      if (mounted) VisitTracker.askRating(context, widget.repository, id, name);
    };
    _tracker.start();
    _usage.start();
    if (widget.owner) _tab = 3;
    findRequest.addListener(_onFind);
    final st = AppSettings.startTab;
    if (st != null && st >= 0 && st <= (widget.owner ? 3 : 2)) _tab = st;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _tracker.start();
      _usage.start();
    }
    if (state == AppLifecycleState.paused) {
      _tracker.stop();
      _usage.stop();
    }
  }

  void _onFind() {
    if (findRequest.value != null && mounted) setState(() => _tab = 0);
  }

  @override
  void dispose() {
    findRequest.removeListener(_onFind);
    WidgetsBinding.instance.removeObserver(this);
    _tracker.stop();
    _usage.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    // 서버 문구(추천 이유·배지)도 화면 언어로
    widget.repository.lang = context.isEn ? 'en' : 'ko';
    widget.repository.dishLang = Localizations.localeOf(context).toString();
    final tabs = [
      HomeScreen(repository: widget.repository, mapEnabled: widget.mapEnabled),
      RecommendScreen(repository: widget.repository),
      MyScreen(
        repository: widget.repository,
        onFind: () => setState(() => _tab = 0),
      ),
      if (widget.owner) OwnerHomeScreen(repository: widget.repository),
    ];
    final tab = _tab.clamp(0, tabs.length - 1);
    if (isWide(context)) {
      // 넓은 화면(태블릿·펼친 폴더블): 아래 탭 대신 왼쪽 레일
      return Scaffold(
        body: Row(
          children: [
            ColoredBox(
              color: HonbapColors.card,
              child: SafeArea(
              right: false,
              child: NavigationRail(
                selectedIndex: tab,
                onDestinationSelected: (i) => setState(() => _tab = i),
                labelType: NavigationRailLabelType.all,
                destinations: [
                  NavigationRailDestination(
                    icon: const Icon(Icons.map_outlined),
                    selectedIcon: const Icon(Icons.map),
                    label: Text(l.tabFind),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.auto_awesome_outlined),
                    selectedIcon: const Icon(Icons.auto_awesome),
                    label: Text(l.tabRecommend),
                  ),
                  NavigationRailDestination(
                    icon: const Icon(Icons.menu_book_outlined),
                    selectedIcon: const Icon(Icons.menu_book),
                    label: Text(l.tabMy),
                  ),
                  if (widget.owner)
                    NavigationRailDestination(
                      icon: const Icon(Icons.storefront_outlined),
                      selectedIcon: const Icon(Icons.storefront),
                      label: Text(l.tabOwner),
                    ),
                ],
              ),
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: IndexedStack(index: tab, children: tabs),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      body: IndexedStack(index: tab, children: tabs),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.map_outlined),
            selectedIcon: const Icon(Icons.map),
            label: l.tabFind,
          ),
          NavigationDestination(
            icon: const Icon(Icons.auto_awesome_outlined),
            selectedIcon: const Icon(Icons.auto_awesome),
            label: l.tabRecommend,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: l.tabMy,
          ),
          if (widget.owner)
            NavigationDestination(
              icon: const Icon(Icons.storefront_outlined),
              selectedIcon: const Icon(Icons.storefront),
              label: l.tabOwner,
            ),
        ],
      ),
    );
  }
}
