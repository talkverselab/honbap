import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/store_repository.dart';
import '../models/recommendation.dart';
import '../models/store.dart';
import '../widgets/principle_tags.dart';
import 'store_detail_screen.dart';

/// "AI 추천" — 지금 위치 근처에서 소비 패턴·거리·평점·간 곳·비슷한 이용자를 점수화해 보여 준다.
class RecommendScreen extends StatefulWidget {
  const RecommendScreen({super.key, required this.repository});

  final StoreRepository repository;

  @override
  State<RecommendScreen> createState() => _RecommendScreenState();
}

class _RecommendScreenState extends State<RecommendScreen> {
  List<Recommendation>? _items;
  String? _error;
  StoreKind? _kind;
  final Set<Cuisine> _cuisines = {};
  Profile _profile = const Profile();
  bool _profileOpen = false;
  bool _surprise = false;

  @override
  void initState() {
    super.initState();
    _loadProfile().then((_) => _run());
  }

  Future<void> _loadProfile() async {
    final p = await SharedPreferences.getInstance();
    _profile = Profile(gender: p.getString('gender'), ageBand: p.getString('age_band'));
    _profileOpen = _profile.gender == null && _profile.ageBand == null;
  }

  Future<void> _saveProfile(Profile np) async {
    final p = await SharedPreferences.getInstance();
    if (np.gender != null) await p.setString('gender', np.gender!);
    if (np.ageBand != null) await p.setString('age_band', np.ageBand!);
    setState(() => _profile = np);
    await widget.repository.setProfile(np);
    _run();
  }

  /// 위치 권한이 없거나 꺼져 있으면 서울시청 기준으로라도 보여 준다.
  Future<(double, double)> _position() async {
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) perm = await Geolocator.requestPermission();
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) return (37.5666, 126.979);
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium, timeLimit: Duration(seconds: 8)),
      );
      return (pos.latitude, pos.longitude);
    } catch (_) {
      return (37.5666, 126.979);
    }
  }

  Future<void> _run() async {
    setState(() {
      _items = null;
      _error = null;
    });
    try {
      final (lat, lng) = await _position();
      final items = await widget.repository.recommend(lat: lat, lng: lng, cuisines: _cuisines, kind: _kind, surprise: _surprise);
      if (!mounted) return;
      setState(() => _items = items);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = '추천을 불러오지 못했어요: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI 추천'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: '나와 비슷한 사람의 추천',
            onPressed: () => setState(() => _profileOpen = !_profileOpen),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _run,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text('오늘은 어디서 혼자 드실래요?', style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text('지금 위치 3km 안에서 평소 드시는 가격대, 거리, 평가, 다녀오신 곳을 함께 봤어요.',
                style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            if (_profileOpen) _profileCard(theme),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  setState(() => _surprise = true);
                  _run();
                },
                icon: const Icon(Icons.casino_outlined),
                label: const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Text('뭐 먹을지 모르겠어요 🎲')),
              ),
            ),
            if (_surprise)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() => _surprise = false);
                    _run();
                  },
                  child: const Text('점수 순으로'),
                ),
              ),
            const SizedBox(height: 8),
            _filters(),
            const SizedBox(height: 8),
            if (_error != null) Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            if (_items == null && _error == null)
              const Padding(padding: EdgeInsets.all(32), child: Center(child: CircularProgressIndicator())),
            if (_items != null && _items!.isEmpty)
              const Padding(padding: EdgeInsets.all(32), child: Center(child: Text('근처에 아직 등록된 가게가 없어요'))),
            if (_items != null)
              for (final (i, r) in _items!.indexed) _card(theme, i + 1, r),
          ],
        ),
      ),
    );
  }

  Widget _profileCard(ThemeData theme) {
    Widget chips(Map<String, String> opts, String? sel, void Function(String) on) => Wrap(
          spacing: 6,
          children: [
            for (final e in opts.entries)
              ChoiceChip(label: Text(e.value), selected: sel == e.key, onSelected: (_) => on(e.key)),
          ],
        );
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('나와 비슷한 사람들이 간 곳도 보려면 (선택)', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            chips(Profile.genders, _profile.gender, (v) => _saveProfile(Profile(gender: v, ageBand: _profile.ageBand))),
            const SizedBox(height: 6),
            chips(Profile.ageBands, _profile.ageBand, (v) => _saveProfile(Profile(gender: _profile.gender, ageBand: v))),
          ],
        ),
      ),
    );
  }

  Widget _filters() {
    return Column(
      children: [
        Row(
          children: [
            for (final k in [null, StoreKind.honbap, StoreKind.honsul])
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: Text(k?.label ?? '전체'),
                  selected: _kind == k,
                  onSelected: (_) {
                    setState(() => _kind = k);
                    _run();
                  },
                ),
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
                    onSelected: (v) {
                      setState(() => v ? _cuisines.add(c) : _cuisines.remove(c));
                      _run();
                    },
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _card(ThemeData theme, int rank, Recommendation r) {
    final s = r.store;
    final price = r.soloPrice;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(
          builder: (_) => StoreDetailScreen(store: s, repository: widget.repository),
        )),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor: theme.colorScheme.primary,
                    child: Text('$rank', style: const TextStyle(color: Colors.white, fontSize: 13)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(s.name, style: theme.textTheme.titleMedium, overflow: TextOverflow.ellipsis)),
                  if (s.isAd)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(border: Border.all(color: theme.colorScheme.outline), borderRadius: BorderRadius.circular(4)),
                        child: Text('광고', style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurfaceVariant)),
                      ),
                    ),
                  CertBadge(s),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '${s.category}${price != null ? ' · 1인 메뉴 약 ${_won(price)}' : ''} · ${r.km < 1 ? '${(r.km * 1000).round()}m' : '${r.km.toStringAsFixed(1)}km'}',
                style: theme.textTheme.bodySmall,
              ),
              if (r.reasons.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    for (final why in r.reasons)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text('✨ $why', style: const TextStyle(fontSize: 12)),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static String _won(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return '$b원';
  }
}
