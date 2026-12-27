import '../edition.dart';
import '../util/en_text.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/app_settings.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../services/location.dart';
import '../models/recommendation.dart';
import '../models/store.dart';
import '../widgets/principle_tags.dart';
import 'store_detail_screen.dart';
import '../widgets/illust.dart';
import '../widgets/country_picker.dart';

/// "AI 추천" — 지금 위치 근처에서 소비 패턴·거리·평점·간 곳·비슷한 이용자를 점수화해 보여 준다. 스폰서는 맨 위(표시).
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
    _profile = Profile(
      gender: p.getString('gender'),
      ageBand: p.getString('age_band'),
      country: p.getString('country'),
    );
    _profileOpen = _profile.gender == null && _profile.ageBand == null;
  }

  Future<void> _saveProfile(Profile np) async {
    final p = await SharedPreferences.getInstance();
    if (np.gender != null) await p.setString('gender', np.gender!);
    if (np.ageBand != null) await p.setString('age_band', np.ageBand!);
    if (np.country != null) await p.setString('country', np.country!);
    setState(() => _profile = np);
    await widget.repository.setProfile(np);
    _run();
  }

  /// 현재 위치(못 잡으면 마지막 위치). 권한이 없거나 꺼져 있으면 서울시청 기준으로라도 보여 준다.
  Future<(double, double)> _position() async =>
      await LocationService.current(ask: true) ?? (37.5666, 126.979);

  Future<void> _run() async {
    setState(() {
      _items = null;
      _error = null;
    });
    try {
      final (lat, lng) = await _position();
      final items = await widget.repository.recommend(
        lat: lat,
        lng: lng,
        cuisines: _cuisines,
        kind: _kind,
        surprise: _surprise,
        traveler: isTravel || (context.isEn && AppSettings.traveler.value),
      );
      if (!mounted) return;
      setState(() => _items = items);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = context.l10n.recError('$e'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.tabRecommend),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            tooltip: l.similarTooltip,
            onPressed: () => setState(() => _profileOpen = !_profileOpen),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _run,
        child: ListView(
          padding: pagePadding(context, 16, reserved: 80),
          children: [
            // 큰 화면에서는 그림이 결과를 아래로 밀지 않게 작게
            if (isWide(context))
              const Center(child: Illust(6, height: 120, radius: 16))
            else
              const Illust(6, wide: true, radius: 16),
            const SizedBox(height: 12),
            if (context.isEn && !isTravel)
              ValueListenableBuilder<bool>(
                valueListenable: AppSettings.traveler,
                builder: (context, on, _) => Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: SwitchListTile(
                    value: on,
                    onChanged: (v) async {
                      await AppSettings.setTraveler(v);
                      _run();
                    },
                    secondary: const Icon(Icons.luggage_outlined),
                    title: Text(l.travelerMode),
                    subtitle: Text(l.travelerHint),
                  ),
                ),
              ),
            Text(l.recTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(l.recSub, style: theme.textTheme.bodySmall),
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
                label: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(l.surpriseButton),
                ),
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
                  child: Text(l.byScore),
                ),
              ),
            const SizedBox(height: 8),
            _filters(),
            const SizedBox(height: 8),
            if (_error != null) ...[
              Text(
                l.loadFailed,
                style: TextStyle(color: theme.colorScheme.error),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _run,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: Text(l.retry),
                ),
              ),
            ],
            if (_items == null && _error == null)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    Illust(10, height: 110, radius: 55),
                    SizedBox(height: 12),
                    SizedBox(width: 120, child: LinearProgressIndicator()),
                  ],
                ),
              ),
            if (_items != null && _items!.isEmpty)
              EmptyState(illust: 3, text: l.recEmpty, hint: l.noStoresHint),
            if (_items != null)
              for (final (i, r) in _items!.indexed) _card(theme, i + 1, r),
          ],
        ),
      ),
    );
  }

  Widget _profileCard(ThemeData theme) {
    final l = context.l10n;
    final en = context.isEn;
    Widget chips(
      Map<String, String> opts,
      String? sel,
      void Function(String) on,
    ) => Wrap(
      spacing: 6,
      children: [
        for (final e in opts.entries)
          ChoiceChip(
            label: Text(e.value),
            selected: sel == e.key,
            onSelected: (_) => on(e.key),
          ),
      ],
    );
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.profileTitle, style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            chips(
              en ? Profile.gendersEn : Profile.genders,
              _profile.gender,
              (v) =>
                  _saveProfile(Profile(gender: v, ageBand: _profile.ageBand, country: _profile.country)),
            ),
            const SizedBox(height: 6),
            chips(
              en ? Profile.ageBandsEn : Profile.ageBands,
              _profile.ageBand,
              (v) => _saveProfile(Profile(gender: _profile.gender, ageBand: v, country: _profile.country)),
            ),
            const SizedBox(height: 6),
            CountryPicker(
              value: _profile.country,
              onChanged: (v) => _saveProfile(Profile(gender: _profile.gender, ageBand: _profile.ageBand, country: v)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filters() {
    final l = context.l10n;
    return Column(
      children: [
        Row(
          children: [
            for (final k in [null, StoreKind.honbap, StoreKind.honsul])
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: Text(k?.lbl(context) ?? l.all),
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
                    label: Text(c.lbl(context)),
                    selected: _cuisines.contains(c),
                    onSelected: (v) {
                      setState(
                        () => v ? _cuisines.add(c) : _cuisines.remove(c),
                      );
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
    final l = context.l10n;
    final s = r.store;
    final price = r.soloPrice;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) =>
                StoreDetailScreen(store: s, repository: widget.repository),
          ),
        ),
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
                    child: Text(
                      '$rank',
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      context.isEn ? storeNameEn(s.name) : s.name,
                      style: theme.textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (s.isAd)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: SponsorTag(l.sponsored),
                    ),
                  CertBadge(s),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '${context.isEn ? categoryEn(s.category) : s.category}${price != null ? ' · ${l.soloMenuPrice(_won(price))}' : ''} · ${r.km < 1 ? '${(r.km * 1000).round()}m' : '${r.km.toStringAsFixed(1)}km'}',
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
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '✨ $why',
                          style: const TextStyle(fontSize: 12),
                        ),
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

  String _won(int v) {
    final s = v.toString();
    final b = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
      b.write(s[i]);
    }
    return context.isEn ? '₩$b' : '$b원';
  }
}
