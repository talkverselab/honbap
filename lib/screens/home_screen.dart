import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../theme.dart';
import '../util/layout.dart';
import '../models/store.dart';
import '../services/location.dart';
import '../widgets/principle_tags.dart';
import '../widgets/rating_view.dart';
import 'register_screen.dart';
import 'role_screen.dart';
import 'store_detail_screen.dart';
import '../widgets/illust.dart';

/// 찾기(지도) — 검색창 하나로 가게·메뉴·업종·지역·주소·역 이름을 모두 찾는다.
/// 목록 순서: 스폰서(결제한 가게, "스폰서" 표시) → 전에 간 곳·평가한 곳 → 보정 평점.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.repository,
    required this.mapEnabled,
  });

  final StoreRepository repository;
  final bool mapEnabled;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Store> _stores = [];

  /// 이용자 필터. 종류는 혼밥·혼술 각각 켜고 끌 수 있고(둘 다 켜면 혼술혼밥 가게만),
  /// 음식 분류는 여러 개 고르면 그중 하나라도 맞는 가게를 보여 준다.
  bool _wantHonbap = false;
  bool _wantHonsul = false;
  final Set<Cuisine> _cuisines = {};
  final Set<Drink> _drinks = {};
  NaverMapController? _map;

  /// 전에 간 곳·평가한 곳(위로 올림).
  Set<String> _mine = {};

  /// 지도 첫 화면. 저장된 마지막 위치가 있으면 그곳, 없으면 서울시청. 그 뒤 GPS 가 잡히면 그리로 옮긴다.
  (double, double)? _start;
  bool _startReady = false;
  bool _movedToGps = false;

  @override
  void initState() {
    super.initState();
    _loadMine();
    LocationService.cached().then((v) {
      if (!mounted) return;
      setState(() {
        _start = v;
        _startReady = true;
      });
      if (!widget.mapEnabled) _load();
    });
    _goToGps();
  }

  /// 앱을 열 때 한 번: 현재 위치로 지도 이동(권한은 온보딩에서 물었음, 여기선 다시 묻지 않음).
  Future<void> _goToGps() async {
    final pos = await LocationService.current();
    if (!mounted || pos == null || _movedToGps) return;
    _movedToGps = true;
    final map = _map;
    if (map != null) {
      await map.updateCamera(
        NCameraUpdate.scrollAndZoomTo(
          target: NLatLng(pos.$1, pos.$2),
          zoom: 15,
        ),
      );
      try {
        map.setLocationTrackingMode(NLocationTrackingMode.noFollow);
      } catch (_) {}
    } else {
      _start = pos;
      if (!widget.mapEnabled) {
        _bounds = Bounds(
          south: pos.$1 - 0.02,
          north: pos.$1 + 0.02,
          west: pos.$2 - 0.025,
          east: pos.$2 + 0.025,
        );
        _load();
      }
    }
  }

  /// 내 위치 버튼: 권한·위치 서비스를 확인(안내 포함)하고 현재 위치로 간다.
  Future<void> _onMyLocation() async {
    final pos = await LocationService.locate(context);
    if (pos == null || !mounted) return;
    final map = _map;
    if (map == null) return;
    await map.updateCamera(
      NCameraUpdate.scrollAndZoomTo(target: NLatLng(pos.$1, pos.$2), zoom: 16),
    );
    try {
      map.setLocationTrackingMode(NLocationTrackingMode.follow);
    } catch (_) {}
  }

  Future<void> _loadMine() async {
    try {
      final v = await widget.repository.myVisits();
      final r = await widget.repository.myRatings();
      if (!mounted) return;
      setState(() => _mine = {...v.map((x) => x.storeId), ...r.keys});
    } catch (_) {}
  }

  Bounds? _bounds;
  bool _loading = false;
  final _search = TextEditingController();
  List<Store>? _searchResult;
  List<GeoPlace> _places = [];
  String _query = '';

  Future<void> _doSearch(String q) async {
    q = q.trim();
    if (q.isEmpty) {
      setState(() {
        _searchResult = null;
        _places = [];
        _query = '';
      });
      _drawMarkers();
      return;
    }
    final results = await Future.wait([
      widget.repository.searchStores(q, near: _bounds),
      widget.repository.geoSearch(q).catchError((_) => <GeoPlace>[]),
    ]);
    if (!mounted) return;
    final stores = results[0] as List<Store>;
    final places = results[1] as List<GeoPlace>;
    setState(() {
      _searchResult = stores;
      _places = places;
      _query = q;
    });
    // 가게는 없고 장소만 또렷하면 바로 그리로
    if (stores.isEmpty && places.length == 1) {
      _goTo(places.first);
    } else {
      _drawMarkers();
    }
  }

  /// 장소(역·동·주소)로 지도를 옮기고 그 범위 가게를 다시 불러온다.
  Future<void> _goTo(GeoPlace p) async {
    setState(() {
      _searchResult = null;
      _places = [];
    });
    final map = _map;
    if (map == null) {
      // 지도 없이 실행 중이면 범위만 바꿔 목록을 갱신
      final d = 0.01 * (17 - p.zoom).clamp(1, 8);
      _bounds = Bounds(
        south: p.lat - d,
        north: p.lat + d,
        west: p.lng - d * 1.2,
        east: p.lng + d * 1.2,
      );
      _load();
      return;
    }
    await map.updateCamera(
      NCameraUpdate.scrollAndZoomTo(
        target: NLatLng(p.lat, p.lng),
        zoom: p.zoom,
      ),
    );
  }

  Future<void> _load() async {
    if (_loading) return;
    _loading = true;
    try {
      final stores = await widget.repository.fetchStores(bounds: _bounds);
      if (!mounted) return;
      setState(() => _stores = stores);
      _drawMarkers();
    } finally {
      _loading = false;
    }
  }

  /// 지도를 움직여 멈추면 그 범위의 가게를 다시 불러온다.
  Future<void> _onCameraIdle() async {
    final map = _map;
    if (map == null) return;
    final b = await map.getContentBounds();
    _bounds = Bounds(
      south: b.southWest.latitude,
      north: b.northEast.latitude,
      west: b.southWest.longitude,
      east: b.northEast.longitude,
    );
    _load();
  }

  List<Store> get _visible {
    final list = (_searchResult ?? _stores).where((s) {
      if (_wantHonbap && !s.kind.hasHonbap) return false;
      if (_wantHonsul && !s.kind.hasHonsul) return false;
      if (_cuisines.isNotEmpty && !s.cuisines.any(_cuisines.contains))
        return false;
      if (_drinks.isNotEmpty && !s.drinks.any(_drinks.contains)) return false;
      return true;
    }).toList();
    int key(Store s) => (s.isAd ? 2 : 0) + (_mine.contains(s.id) ? 1 : 0);
    // 서버 순서(스폰서 → 평점/거리)를 유지하면서 전에 간 곳만 끌어올린다
    final idx = {for (final (i, s) in list.indexed) s.id: i};
    list.sort(
      (a, b) =>
          key(b) - key(a) != 0 ? key(b) - key(a) : idx[a.id]! - idx[b.id]!,
    );
    return list;
  }

  Future<void> _drawMarkers() async {
    final map = _map;
    if (map == null) return;
    await map.clearOverlays();
    final markers = <NMarker>{};
    for (final s in _visible) {
      // 제휴(인증·제휴 브랜드)만 작은 고양이 마크. 공공데이터로 예측한 가게는 아무 표시 없는 기본 핀.
      final partner =
          s.tier == StoreTier.certified || s.tier == StoreTier.brandPartner;
      final marker = NMarker(
        id: s.id,
        position: NLatLng(s.lat, s.lng),
        caption: NOverlayCaption(
          text: s.isAd ? '★ ${s.name}' : s.name,
          textSize: partner || s.isAd ? 12 : 10,
        ),
        icon: partner
            ? const NOverlayImage.fromAssetImage('assets/marker_partner.png')
            : null,
        size: partner ? const Size(22, 22) : const Size(18, 24),
        iconTintColor: partner
            ? Colors.transparent
            : s.isAd
            ? HonbapColors.apricot
            : const Color(0xFF9E9E9E),
      );
      marker.setOnTapListener((_) => _open(s));
      markers.add(marker);
    }
    await map.addOverlayAll(markers);
  }

  Future<void> _open(Store store) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            StoreDetailScreen(store: store, repository: widget.repository),
      ),
    );
    _loadMine();
    _load();
  }

  void _refilter(VoidCallback change) {
    setState(change);
    _drawMarkers();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final visible = _visible;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.appShortName),
        actions: [
          const LanguageMenu(),
          TextButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => RegisterScreen(repository: widget.repository),
              ),
            ),
            icon: const Icon(Icons.storefront_outlined, size: 18),
            label: Text(l.registerMyStore),
          ),
        ],
      ),
      body: _layout([
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            onSubmitted: _doSearch,
            decoration: InputDecoration(
              hintText: l.searchHint,
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchResult == null
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _search.clear();
                        _doSearch('');
                      },
                    ),
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        _filterBar(),
        Expanded(
          child: ListView(
            children: [
              if (_places.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                  child: Text(
                    l.placesHeader,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
                for (final p in _places)
                  ListTile(
                    dense: true,
                    leading: Icon(switch (p.kind) {
                      'station' => Icons.subway_outlined,
                      'address' => Icons.signpost_outlined,
                      _ => Icons.location_city_outlined,
                    }),
                    title: Text(p.name),
                    subtitle: Text(p.sub),
                    trailing: const Icon(Icons.north_east, size: 16),
                    onTap: () => _goTo(p),
                  ),
                if (visible.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                    child: Text(
                      l.storesHeader,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
              ],
              if (visible.isEmpty)
                EmptyState(
                  illust: _query.isNotEmpty && _places.isEmpty ? 11 : 3,
                  text: _query.isNotEmpty && _places.isEmpty
                      ? l.searchNothing(_query)
                      : l.noStoresYet,
                  hint: l.noStoresHint,
                  actionLabel: l.myLocation,
                  actionIcon: Icons.my_location,
                  onAction: _onMyLocation,
                ),
              for (final (i, s) in visible.indexed) ...[
                if (i > 0) const Divider(height: 1),
                _tile(s),
              ],
            ],
          ),
        ),
      ]),
    );
  }

  /// 좁은 화면 = 지도 위·목록 아래, 넓은 화면(태블릿·펼친 폴더블) = 지도 왼쪽·목록 오른쪽(420 폭).
  Widget _layout(List<Widget> panel) {
    if (!isWide(context)) {
      return Column(
        children: [
          SizedBox(height: 260, child: _mapArea()),
          ...panel,
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: _mapArea()),
        const VerticalDivider(width: 1),
        SizedBox(width: 420, child: Column(children: panel)),
      ],
    );
  }

  Widget _tile(Store s) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final mine = _mine.contains(s.id);
    return ListTile(
      title: Row(
        children: [
          Flexible(child: Text(s.name, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: 8),
          if (s.isAd) ...[SponsorTag(l.sponsored), const SizedBox(width: 6)],
          CertBadge(s),
        ],
      ),
      subtitle: Text(
        '${s.category} · ${s.cuisines.map((c) => c.lbl(context)).join(', ')}'
        '${s.matchedMenu != null ? ' · ${l.menuMatch(s.matchedMenu!)}' : ''}'
        '${mine ? ' · ✓ ${l.visitedBefore}' : ''}\n${s.address}',
        style: mine
            ? theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              )
            : null,
      ),
      isThreeLine: true,
      trailing: RatingBadge(s.ratings),
      onTap: () => _open(s),
    );
  }

  Widget _filterBar() {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FilterChip(
                label: Text(l.filterHonbap),
                selected: _wantHonbap,
                onSelected: (v) => _refilter(() => _wantHonbap = v),
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: Text(l.filterHonsul),
                selected: _wantHonsul,
                onSelected: (v) => _refilter(() => _wantHonsul = v),
              ),
              const Spacer(),
              if (_wantHonbap ||
                  _wantHonsul ||
                  _cuisines.isNotEmpty ||
                  _drinks.isNotEmpty)
                TextButton(
                  onPressed: () => _refilter(() {
                    _wantHonbap = false;
                    _wantHonsul = false;
                    _cuisines.clear();
                    _drinks.clear();
                  }),
                  child: Text(l.reset),
                ),
            ],
          ),
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final c in Cuisine.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: FilterChip(
                      label: Text(c.lbl(context)),
                      selected: _cuisines.contains(c),
                      onSelected: (v) => _refilter(
                        () => v ? _cuisines.add(c) : _cuisines.remove(c),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (_wantHonsul)
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final d in Drink.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: FilterChip(
                        label: Text(d.lbl(context)),
                        selected: _drinks.contains(d),
                        onSelected: (v) => _refilter(
                          () => v ? _drinks.add(d) : _drinks.remove(d),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _mapArea() {
    if (!widget.mapEnabled) {
      // 지도 없이도 목록은 보이게 마지막 위치(없으면 서울시청) 주변을 기본 범위로
      final s = _start;
      _bounds ??= s == null
          ? const Bounds(south: 37.54, north: 37.59, west: 126.95, east: 127.01)
          : Bounds(
              south: s.$1 - 0.02,
              north: s.$1 + 0.02,
              west: s.$2 - 0.025,
              east: s.$2 + 0.025,
            );
      return Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(24),
        child: Text(context.l10n.mapNeedsKey, textAlign: TextAlign.center),
      );
    }
    if (!_startReady) return const SizedBox.shrink();
    final s = _start;
    return Stack(
      children: [
        NaverMap(
          options: NaverMapViewOptions(
            initialCameraPosition: NCameraPosition(
              target: NLatLng(s?.$1 ?? 37.5666, s?.$2 ?? 126.979),
              zoom: 15,
            ),
            // 새 화풍에 맞춘 지도 톤(빌드 25 시안): 지도를 밝게 빼고 글자·기호를 조금 줄인다
            lightness: 0.25,
            symbolScale: 0.9,
            indoorEnable: false,
          ),
          onMapReady: (controller) {
            _map = controller;
            _onCameraIdle();
            if (_movedToGps) {
              // 지도가 늦게 준비됐으면 이미 찾은 위치로
              _movedToGps = false;
              _goToGps();
            } else if (s != null) {
              try {
                controller.setLocationTrackingMode(
                  NLocationTrackingMode.noFollow,
                );
              } catch (_) {}
            }
          },
          onCameraIdle: _onCameraIdle,
        ),
        // 지도 위에 얇게 덮는 색(주황 빛 → 청보라 그림자). 터치는 지도로 그대로 통과.
        const Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0x24F4801C),
                    Color(0x0AFFFFFF),
                    Color(0x245B4FCF),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 10,
          child: FloatingActionButton.small(
            heroTag: 'my_location',
            tooltip: context.l10n.myLocation,
            onPressed: _onMyLocation,
            child: const Icon(Icons.my_location),
          ),
        ),
      ],
    );
  }
}
