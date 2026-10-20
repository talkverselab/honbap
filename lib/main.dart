import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'data/device.dart';
import 'data/store_repository.dart';
import 'data/supabase_store_repository.dart';
import 'screens/home_screen.dart';
import 'screens/my_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/recommend_screen.dart';
import 'services/visit_tracker.dart';
import 'theme.dart';

/// 네이버 클라우드 콘솔(Maps > Application)의 Client ID.
/// `flutter run --dart-define=NAVER_MAP_CLIENT_ID=...` 로 넣는다. 비어 있으면 지도 대신 목록만 보인다.
const naverMapClientId = String.fromEnvironment('NAVER_MAP_CLIENT_ID');

/// 공용 Supabase(표 `honbap_*`). 공개 키(anon) — 표는 RLS 로 막혀 있고 뷰·RPC 만 열려 있다.
const supabaseUrl = 'https://jqtwqzxozfryjlzulxzl.supabase.co';
const supabaseAnonKey = 'sb_publishable_Cdsd5x-NehefC6aITsBFcw_y-VCXO3Q';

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
  final onboard = await OnboardingScreen.needed();
  StoreRepository repository;
  if (useSample) {
    repository = SampleStoreRepository();
  } else {
    await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseAnonKey);
    repository = SupabaseStoreRepository(Supabase.instance.client);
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
    return MaterialApp(
      title: '혼술혼밥',
      theme: honbapTheme(),
      home: _onboard
          ? OnboardingScreen(onDone: () => setState(() => _onboard = false))
          : _Shell(repository: widget.repository, mapEnabled: naverMapClientId.isNotEmpty),
    );
  }
}

class _Shell extends StatefulWidget {
  const _Shell({required this.repository, required this.mapEnabled});

  final StoreRepository repository;
  final bool mapEnabled;

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> with WidgetsBindingObserver {
  int _tab = 0;
  late final VisitTracker _tracker = VisitTracker(widget.repository);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _tracker.onVisit = (id, name) {
      if (mounted) VisitTracker.askRating(context, widget.repository, id, name);
    };
    _tracker.start();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _tracker.start();
    if (state == AppLifecycleState.paused) _tracker.stop();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tracker.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: [
          HomeScreen(repository: widget.repository, mapEnabled: widget.mapEnabled),
          RecommendScreen(repository: widget.repository),
          MyScreen(repository: widget.repository),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: '찾기'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'AI 추천'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: '내 기록장'),
        ],
      ),
    );
  }
}
