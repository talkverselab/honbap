import '../edition.dart';
import '../data/find_bus.dart';
import '../util/en_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';

import 'dart:math' as math;

import '../data/app_settings.dart';
import '../data/auth.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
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

  /// 내 위치(잡혔을 때만). 목록의 거리 표시·가까운 순 정렬에 쓴다.
  (double, double)? _me;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    findRequest.addListener(_onFind);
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
    setState(() => _me = pos);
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
    setState(() => _me = pos);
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

  void _onFind() {
    final q = findRequest.value;
    if (q == null || !mounted) return;
    findRequest.value = null;
    _search.text = q;
    _doSearch(q);
  }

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

  /// 불러오는 중에 지도가 또 움직이면 그 요청을 버리지 않고 끝난 뒤 마지막 범위로 한 번 더 불러온다
  /// (빌드 30 까지는 버려서, 지도는 GPS 위치로 갔는데 목록은 처음 위치로 남는 일이 있었다).
  bool _again = false;

  /// 이동 방식별 찾는 범위(미터, 직선거리 어림): 도보 10분, 차 10·20·30분·1시간(시내 평균 시속 30km).
  /// 1시간은 서버가 한 번에 내주는 범위(약 55km) 때문에 25km.
  static const _reaches = [800.0, 5000.0, 10000.0, 15000.0, 25000.0];
  int? _reach;

  Future<void> _onReach(int i) async {
    final pos = await LocationService.locate(context);
    if (pos == null || !mounted) return;
    final r = _reaches[i];
    final dLat = r / 111000,
        dLng = r / (111000 * math.cos(pos.$1 * math.pi / 180));
    setState(() {
      _me = pos;
      _reach = i;
    });
    final map = _map;
    if (map == null) {
      _bounds = Bounds(
        south: pos.$1 - dLat,
        north: pos.$1 + dLat,
        west: pos.$2 - dLng,
        east: pos.$2 + dLng,
      );
      _load();
      return;
    }
    await map.updateCamera(
      NCameraUpdate.fitBounds(
        NLatLngBounds(
          southWest: NLatLng(pos.$1 - dLat, pos.$2 - dLng),
          northEast: NLatLng(pos.$1 + dLat, pos.$2 + dLng),
        ),
        padding: const EdgeInsets.all(12),
      ),
    );
  }

  Bounds _around((double, double) c, double r) {
    final dLat = r / 111000,
        dLng = r / (111000 * math.cos(c.$1 * math.pi / 180));
    return Bounds(
      south: c.$1 - dLat,
      north: c.$1 + dLat,
      west: c.$2 - dLng,
      east: c.$2 + dLng,
    );
  }

  /// 차로 가는 넓은 범위: 서버가 한 번에 2,000곳까지만 순서 없이 주므로, 안쪽부터 네 겹(10·25·50·100%)으로
  /// 나눠 받아 겹마다 고르게 100곳씩 쓴다(가까운 곳이 빠지지 않고, 먼 곳도 골고루 보이게).
  Future<List<Store>> _fetch() async {
    final me = _me, i = _reach;
    if (me == null || i == null || i == 0) {
      return widget.repository.fetchStores(bounds: _bounds);
    }
    const cuts = [0.1, 0.25, 0.5, 1.0];
    final r = _reaches[i];
    final parts = await Future.wait([
      for (final f in cuts)
        widget.repository.fetchStores(bounds: _around(me, r * f)),
    ]);
    final seen = <String>{}, out = <Store>[];
    for (var k = 0; k < cuts.length; k++) {
      final lo = k == 0 ? 0.0 : r * cuts[k - 1], hi = r * cuts[k];
      final ring = [
        for (final s in parts[k])
          if (_meters(me.$1, me.$2, s.lat, s.lng) case final m
              when m >= lo && m < hi)
            (m, s),
      ]..sort((a, b) => a.$1.compareTo(b.$1));
      final keep = ring.where((e) => e.$2.isAd).toList(),
          rest = ring.where((e) => !e.$2.isAd).toList();
      final step = math.max(1, (rest.length / 100).ceil());
      for (var j = 0; j < rest.length; j += step) {
        keep.add(rest[j]);
      }
      for (final e in keep) {
        if (seen.add(e.$2.id)) out.add(e.$2);
      }
    }
    return out;
  }

  /// 걸리는 시간 어림(길이 굽은 만큼 직선거리의 1.3배, 걷기 분당 67m·차 시속 30km).
  String? _etaLabel(Store s) {
    final me = _me, i = _reach;
    if (me == null || i == null) return null;
    final m = _meters(me.$1, me.$2, s.lat, s.lng) * 1.3;
    final l = context.l10n;
    return i == 0
        ? l.etaWalk(math.max(1, (m / 67).round()))
        : l.etaCar(math.max(1, (m / 500).round()));
  }

  Future<void> _load() async {
    if (_loading) {
      _again = true;
      return;
    }
    _loading = true;
    try {
      do {
        _again = false;
        final stores = await _fetch();
        if (!mounted) return;
        setState(() {
          _stores = stores;
          _failed = false;
        });
      } while (_again);
      _drawMarkers();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    } finally {
      _loading = false;
    }
  }

  static double _meters(double lat1, double lng1, double lat2, double lng2) {
    const r = 6371000.0, d = math.pi / 180;
    final x = (lng2 - lng1) * d * math.cos((lat1 + lat2) / 2 * d),
        y = (lat2 - lat1) * d;
    return math.sqrt(x * x + y * y) * r;
  }

  /// 거리 기준점: 내 위치가 지금 보는 범위 안이면 내 위치, 아니면 지도 가운데.
  (double, double)? get _ref {
    final b = _bounds, me = _me;
    if (b == null) return me;
    if (me != null &&
        me.$1 >= b.south &&
        me.$1 <= b.north &&
        me.$2 >= b.west &&
        me.$2 <= b.east)
      return me;
    return ((b.south + b.north) / 2, (b.west + b.east) / 2);
  }

  String? _distLabel(Store s) {
    final me = _me;
    if (me == null) return null;
    final m = _meters(me.$1, me.$2, s.lat, s.lng);
    if (m > 50000) return null;
    return m < 1000
        ? '${(m / 10).round() * 10}m'
        : '${(m / 1000).toStringAsFixed(1)}km';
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

  /// 영업이 끝난 곳도 보기(기본은 숨김 — 영업시간을 모르는 곳은 늘 보인다).
  bool _showClosed = false;

  int get _closedHidden => _showClosed ? 0 : _filtered.where((s) => s.openNow == false).length;

  List<Store> get _visible {
    final list = _filtered.where((s) => _showClosed || s.openNow != false).toList();
    return _sorted(list);
  }

  Iterable<Store> get _filtered {
    return (_searchResult ?? _stores).where((s) {
      if (_wantHonbap && !s.kind.hasHonbap) return false;
      if (_wantHonsul && !s.kind.hasHonsul) return false;
      if (_cuisines.isNotEmpty && !s.cuisines.any(_cuisines.contains))
        return false;
      if (_drinks.isNotEmpty && !s.drinks.any(_drinks.contains)) return false;
      return true;
    });
  }

  List<Store> _sorted(List<Store> list) {
    int key(Store s) => (s.isAd ? 2 : 0) + (_mine.contains(s.id) ? 1 : 0);
    // 스폰서 → 전에 간 곳 → 가까운 순(검색 결과는 서버 순서 그대로)
    final idx = {for (final (i, s) in list.indexed) s.id: i};
    final ref = _searchResult == null ? _ref : null;
    final dist = ref == null
        ? null
        : {for (final s in list) s.id: _meters(ref.$1, ref.$2, s.lat, s.lng)};
    list.sort((a, b) {
      if (key(b) != key(a)) return key(b) - key(a);
      if (dist != null) return dist[a.id]!.compareTo(dist[b.id]!);
      return idx[a.id]! - idx[b.id]!;
    });
    return list;
  }

  Future<void> _drawMarkers() async {
    final map = _map;
    if (map == null) return;
    await map.clearOverlays();
    final markers = <NMarker>{};
    for (final s in _visible) {
      // 제휴(인증·제휴 브랜드)는 작은 고양이 마크, 그 밖의 가게는 아이콘과 같은 주황 핀(스폰서는 조금 크게).
      final partner =
          s.tier == StoreTier.certified || s.tier == StoreTier.brandPartner;
      final marker = NMarker(
        id: s.id,
        position: NLatLng(s.lat, s.lng),
        caption: NOverlayCaption(
          text:
              '${s.isAd ? '★ ' : ''}${context.isEn ? storeNameEn(s.name) : s.name}',
          textSize: partner || s.isAd ? 12 : 10,
        ),
        isHideCollidedCaptions: true, // 넓게 볼 때 겹치는 이름은 숨긴다
        icon: NOverlayImage.fromAssetImage(
          partner ? 'assets/marker_partner.png' : 'assets/marker_pin.png',
        ),
        size: partner
            ? const Size(22, 22)
            : s.isAd
            ? const Size(24, 32)
            : const Size(18, 24),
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
        title: Text(isTravel ? travelShortName : l.appShortName),
        actions: [
          const LanguageMenu(),
          // 가게 등록은 로그인한 사장님에게만(손님 화면에는 두지 않는다)
          if (AppSettings.role.value == 'owner' && Auth.loggedIn)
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
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).bottom + 16,
            ),
            children: [
              if (_failed)
                ListTile(
                  leading: const Icon(Icons.wifi_off),
                  title: Text(l.loadFailed),
                  trailing: TextButton(onPressed: _load, child: Text(l.retry)),
                ),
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
              if (visible.isEmpty && !_failed)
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

  /// 좁은 화면 = 지도 위·목록 아래, 넓은 화면(태블릿·펼친 폴더블) = 지도 왼쪽·목록 오른쪽.
  Widget _layout(List<Widget> panel) {
    if (!isWide(context)) {
      return Column(
        children: [
          // 폰을 가로로 눕혀도 목록이 보이게 지도 높이를 화면의 42% 로 묶는다
          SizedBox(
            height: math.min(260.0, MediaQuery.sizeOf(context).height * 0.42),
            child: _mapArea(),
          ),
          ...panel,
        ],
      );
    }
    // 목록은 폭의 45%(300~420), 나머지는 지도 — 폴드처럼 좁은 넓은 화면에서 지도가 30%대로 줄지 않게
    return LayoutBuilder(
      builder: (context, c) => Row(
        children: [
          Expanded(child: _mapArea()),
          const VerticalDivider(width: 1),
          SizedBox(
            width: (c.maxWidth * 0.45).clamp(300.0, 420.0),
            child: Column(children: panel),
          ),
        ],
      ),
    );
  }

  Widget _tile(Store s) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final mine = _mine.contains(s.id);
    return ListTile(
      title: Row(
        children: [
          Flexible(
            child: Text(
              context.isEn ? storeNameEn(s.name) : s.name,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          if (s.isAd) ...[SponsorTag(l.sponsored), const SizedBox(width: 6)],
          if (s.openNow == false) ...[
            Text(l.closedNow, style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.outline)),
            const SizedBox(width: 6),
          ],
          CertBadge(s),
        ],
      ),
      subtitle: Text(
        '${context.isEn ? '${s.name} · ${categoryEn(s.category)}' : s.category} · ${s.cuisines.map((c) => c.lbl(context)).join(', ')}'
        '${s.matchedMenu != null ? ' · ${l.menuMatch(s.matchedMenu!)}' : ''}'
        '${mine ? ' · ✓ ${l.visitedBefore}' : ''}\n${context.isEn ? addressEn(s.address) : s.address}',
        style: mine
            ? theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              )
            : null,
      ),
      isThreeLine: true,
      // 평가가 없으면 "아직 평가 없음"을 줄마다 되풀이하지 않고 거리만
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_distLabel(s) case final d?)
            Text(d, style: theme.textTheme.bodySmall),
          if (_etaLabel(s) case final e?)
            Text(e, style: theme.textTheme.bodySmall),
          if (s.ratings.total > 0) RatingBadge(s.ratings),
        ],
      ),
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
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < _reaches.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      avatar: Icon(
                        i == 0 ? Icons.directions_walk : Icons.directions_car,
                        size: 18,
                      ),
                      label: Text(
                        i == 0
                            ? l.reachWalk
                            : i == 4
                            ? l.reachCarHour
                            : l.reachCar(i * 10),
                      ),
                      selected: _reach == i,
                      showCheckmark: false,
                      onSelected: (_) => _onReach(i),
                    ),
                  ),
              ],
            ),
          ),
          if (_closedHidden > 0 || _showClosed)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                icon: Icon(_showClosed ? Icons.visibility_off_outlined : Icons.schedule, size: 18),
                label: Text(_showClosed ? l.openOnly : l.showClosed(_closedHidden)),
                onPressed: () => _refilter(() => _showClosed = !_showClosed),
              ),
            ),
          const SizedBox(height: 6),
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
          onCameraChange: (reason, _) {
            // 손으로 지도를 움직이면 이동 방식 선택을 풀고 보이는 범위대로 찾는다
            if (reason == NCameraUpdateReason.gesture && _reach != null) {
              setState(() => _reach = null);
            }
          },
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
                    Color(0x12F4801C),
                    Color(0x00FFFFFF),
                    Color(0x125B4FCF),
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
