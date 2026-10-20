import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';

import '../data/store_repository.dart';
import '../models/store.dart';
import '../widgets/principle_tags.dart';
import '../widgets/rating_view.dart';
import 'register_screen.dart';
import 'store_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.repository, required this.mapEnabled});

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

  @override
  void initState() {
    super.initState();
    _load();
  }

  Bounds? _bounds;
  bool _loading = false;
  final _search = TextEditingController();
  List<Store>? _searchResult;

  Future<void> _doSearch(String q) async {
    if (q.trim().isEmpty) {
      setState(() => _searchResult = null);
      _drawMarkers();
      return;
    }
    final r = await widget.repository.searchStores(q);
    if (!mounted) return;
    setState(() => _searchResult = r);
    _drawMarkers();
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

  List<Store> get _visible => (_searchResult ?? _stores).where((s) {
        if (_wantHonbap && !s.kind.hasHonbap) return false;
        if (_wantHonsul && !s.kind.hasHonsul) return false;
        if (_cuisines.isNotEmpty && !s.cuisines.any(_cuisines.contains)) return false;
        if (_drinks.isNotEmpty && !s.drinks.any(_drinks.contains)) return false;
        return true;
      }).toList();

  Future<void> _drawMarkers() async {
    final map = _map;
    if (map == null) return;
    await map.clearOverlays();
    final markers = <NMarker>{};
    for (final s in _visible) {
      // 제휴(인증·제휴 브랜드)만 작은 고양이 마크. 공공데이터로 예측한 가게는 아무 표시 없는 기본 핀.
      final partner = s.tier == StoreTier.certified || s.tier == StoreTier.brandPartner;
      final marker = NMarker(
        id: s.id,
        position: NLatLng(s.lat, s.lng),
        caption: NOverlayCaption(text: s.name, textSize: partner ? 12 : 10),
        icon: partner ? const NOverlayImage.fromAssetImage('assets/marker_partner.png') : null,
        size: partner ? const Size(22, 22) : const Size(18, 24),
        iconTintColor: partner ? Colors.transparent : const Color(0xFF9E9E9E),
      );
      marker.setOnTapListener((_) => _open(s));
      markers.add(marker);
    }
    await map.addOverlayAll(markers);
  }

  Future<void> _open(Store store) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => StoreDetailScreen(store: store, repository: widget.repository),
    ));
    _load();
  }

  void _refilter(VoidCallback change) {
    setState(change);
    _drawMarkers();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    return Scaffold(
      appBar: AppBar(
        title: const Text('혼술혼밥'),
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => RegisterScreen(repository: widget.repository),
            )),
            icon: const Icon(Icons.storefront_outlined, size: 18),
            label: const Text('우리 가게 등록'),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 280, child: _mapArea()),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: TextField(
              controller: _search,
              textInputAction: TextInputAction.search,
              onSubmitted: _doSearch,
              decoration: InputDecoration(
                hintText: '가게 이름으로 찾기',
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
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          _filterBar(),
          Expanded(
            child: visible.isEmpty
                ? const Center(child: Text('조건에 맞는 가게가 아직 없어요'))
                : ListView.separated(
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final s = visible[i];
                      return ListTile(
                        title: Row(
                          children: [
                            Flexible(child: Text(s.name, overflow: TextOverflow.ellipsis)),
                            const SizedBox(width: 8),
                            CertBadge(s),
                          ],
                        ),
                        subtitle: Text(
                          '${s.category} · ${s.cuisines.map((c) => c.label).join(', ')}\n${s.address}',
                        ),
                        isThreeLine: true,
                        trailing: RatingBadge(s.ratings),
                        onTap: () => _open(s),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _filterBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FilterChip(
                label: const Text('혼밥'),
                selected: _wantHonbap,
                onSelected: (v) => _refilter(() => _wantHonbap = v),
              ),
              const SizedBox(width: 8),
              FilterChip(
                label: const Text('혼술'),
                selected: _wantHonsul,
                onSelected: (v) => _refilter(() => _wantHonsul = v),
              ),
              const Spacer(),
              if (_wantHonbap || _wantHonsul || _cuisines.isNotEmpty || _drinks.isNotEmpty)
                TextButton(
                  onPressed: () => _refilter(() {
                    _wantHonbap = false;
                    _wantHonsul = false;
                    _cuisines.clear();
                    _drinks.clear();
                  }),
                  child: const Text('초기화'),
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
                      label: Text(c.label),
                      selected: _cuisines.contains(c),
                      onSelected: (v) => _refilter(() => v ? _cuisines.add(c) : _cuisines.remove(c)),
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
                        label: Text(d.label),
                        selected: _drinks.contains(d),
                        onSelected: (v) => _refilter(() => v ? _drinks.add(d) : _drinks.remove(d)),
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
      // 지도 없이도 목록은 보이게 서울시청 주변을 기본 범위로
      _bounds ??= const Bounds(south: 37.54, north: 37.59, west: 126.95, east: 127.01);
      return Container(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(24),
        child: const Text(
          '네이버 지도 Client ID 를 넣으면 여기에 지도가 보여요.\n'
          '(--dart-define-from-file=config/dart_defines.json)',
          textAlign: TextAlign.center,
        ),
      );
    }
    return NaverMap(
      options: const NaverMapViewOptions(
        initialCameraPosition: NCameraPosition(target: NLatLng(37.5666, 126.979), zoom: 15),
      ),
      onMapReady: (controller) {
        _map = controller;
        _onCameraIdle();
      },
      onCameraIdle: _onCameraIdle,
    );
  }
}
