import '../util/en_text.dart';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../models/rating.dart';
import '../models/store.dart';
import '../util/directions.dart';
import '../widgets/principle_tags.dart';
import '../widgets/rating_view.dart';
import '../widgets/scene_image.dart';
import '../widgets/illust.dart';
import '../models/recommendation.dart';
import '../util/countries.dart';
import '../models/dish.dart';
import '../widgets/dish_row.dart';

class StoreDetailScreen extends StatefulWidget {
  const StoreDetailScreen({
    super.key,
    required this.store,
    required this.repository,
  });

  final Store store;
  final StoreRepository repository;

  @override
  State<StoreDetailScreen> createState() => _StoreDetailScreenState();
}

class _StoreDetailScreenState extends State<StoreDetailScreen> {
  late Store _store = widget.store;

  /// 내가 고른 평가(기기 기준).
  ThumbRating? _mine;
  List<MenuItem> _menus = [];
  bool _visited = false;

  List<CountryRating> _byCountry = const [];
  List<Dish> _dishes = const [];
  bool _dishesReady = false;

  @override
  void initState() {
    super.initState();
    widget.repository.myRatings().then((m) {
      if (mounted && m[_store.id] != null) setState(() => _mine = m[_store.id]);
    });
    widget.repository.storeDishes(_store.id).then((v) {
      if (mounted) {
        setState(() {
          _dishes = v;
          _dishesReady = true;
        });
      }
    }).catchError((_) {
      if (mounted) setState(() => _dishesReady = true);
    });
    widget.repository.ratingsByCountry(_store.id).then((v) {
      if (mounted) setState(() => _byCountry = v);
    }).catchError((_) {});
    widget.repository.menus(_store.id).then((m) {
      if (mounted) setState(() => _menus = m);
    });
    widget.repository.myVisits().then((v) {
      if (mounted)
        setState(() => _visited = v.any((x) => x.storeId == _store.id));
    });
  }

  Future<void> _markVisited() async {
    final l = context.l10n;
    await widget.repository.visit(
      _store.id,
      source: 'manual',
      removed: _visited,
    );
    if (!mounted) return;
    setState(() => _visited = !_visited);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(_visited ? l.visitedSaved : l.visitedRemoved)),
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

  Future<void> _report() async {
    final l = context.l10n;
    final reason = await showModalBottomSheet<ReportReason>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l.reportWhat,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            for (final r in ReportReason.values)
              ListTile(
                title: Text(r.lbl(ctx)),
                onTap: () => Navigator.pop(ctx, r),
              ),
          ],
        ),
      ),
    );
    if (reason == null || !mounted) return;
    final n = await widget.repository.report(_store, reason);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l.reportDone(reason.lbl(context), n))),
    );
  }

  Future<void> _rate(ThumbRating t) async {
    if (t == _mine) return;
    final updated = await widget.repository.rate(_store, t, previous: _mine);
    if (!mounted) return;
    setState(() {
      _store = updated;
      _mine = t;
    });
  }

  /// 네이버 리뷰는 API 가 없어서 네이버 지도(앱 또는 웹)로 넘긴다.
  /// 구글 지도에서 이 가게를 연다(영어 화면). 평점·리뷰는 구글 쪽에서 보이고, 리뷰 번역도 구글이 해 준다.
  Future<void> _openGoogleReviews() async {
    final q = Uri.encodeComponent('${_store.name} ${_store.address}');
    await launchUrl(Uri.parse('https://www.google.com/maps/search/?api=1&query=$q'), mode: LaunchMode.externalApplication);
  }

  Future<void> _openNaverReviews() async {
    final id = _store.naverPlaceId;
    final src = _store.sourceUrl;
    final uri = id != null
        ? Uri.parse('https://m.place.naver.com/restaurant/$id/review/visitor')
        : (src != null && src.contains('naver'))
        ? Uri.parse(src)
        : Uri.parse(
            'https://map.naver.com/p/search/${Uri.encodeComponent(_store.name)}',
          );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final s = _store;
    return Scaffold(
      appBar: AppBar(title: Text(context.isEn ? storeNameEn(s.name) : s.name)),
      body: ListView(
        padding: pagePadding(context, 16),
        children: [
          SceneImage(s, waiting: !_dishesReady, url: [for (final d in _dishes) if (d.scene != null) d.scene!].firstOrNull),
          const SizedBox(height: 14),
          Row(
            children: [
              if (s.isAd) ...[
                SponsorTag(l.sponsored),
                const SizedBox(width: 8),
              ],
              CertBadge(s),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  context.isEn ? categoryEn(s.category) : s.category,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          CuisineTags(s.cuisines, drinks: s.drinks),
          const SizedBox(height: 6),
          Text(
            context.isEn
                ? '${addressEn(s.address)}\n${s.name} · ${s.address}'
                : s.address,
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 20),
          Text(l.promise, style: theme.textTheme.titleMedium),
          PrincipleList(s),
          if (_menus.isNotEmpty) ...[
            const Divider(height: 32),
            Text(l.soloMenu, style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            if (_menus.any((m) => m.isEstimate))
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l.estimateNote,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            for (final m in _menus.where((m) => !m.isSide))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    if (m.isSoloMain)
                      const Padding(
                        padding: EdgeInsets.only(right: 6),
                        child: Text('👍'),
                      ),
                    Expanded(child: Text(m.name)),
                    Text(
                      '${m.isEstimate ? l.approx : ''}${_won(m.price)}',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            if (_menus.any((m) => m.isSoloMain && !m.isSide))
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(l.soloMainLegend, style: theme.textTheme.bodySmall),
              ),
          ],
          if (s.menuPhotos.isNotEmpty) ...[
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final u in s.menuPhotos)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(u, width: 160, fit: BoxFit.cover),
                      ),
                    ),
                ],
              ),
            ),
          ],
          if (_dishes.isNotEmpty) ...[
            const Divider(height: 32),
            DishRow(_dishes),
          ],
          const Divider(height: 32),
          Row(
            children: [
              Text(l.ourRatings, style: theme.textTheme.titleMedium),
              const Spacer(),
              if (s.ratings.total > 0) RatingBadge(s.ratings),
            ],
          ),
          const SizedBox(height: 8),
          RatingBreakdown(s.ratings),
          if (_byCountry.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(l.ratingsByCountry, style: theme.textTheme.bodySmall),
            const SizedBox(height: 4),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final c in _byCountry)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text('${flagOf(c.country)} ${countryName(c.country, en: context.isEn)} ${c.avg.toStringAsFixed(1)} (${c.n})'),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _openNaverReviews,
            icon: const Icon(Icons.open_in_new),
            label: Text(l.naverReviews),
          ),
          if (context.isEn) ...[
            const SizedBox(height: 8),
            OutlinedButton.icon(onPressed: _openGoogleReviews, icon: const Icon(Icons.open_in_new), label: Text(l.googleReviews)),
          ],
          const SizedBox(height: 16),
          Text(l.directions, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          // 대중교통·걷기(영어 화면에서는 기기 기본 지도를 앞에 — 한국 지도 앱이 없는 사람이 많다)
          Text(l.navTransit, style: theme.textTheme.bodySmall),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final a
                  in context.isEn
                      ? [NavApp.system, NavApp.naver, NavApp.kakao]
                      : [NavApp.naver, NavApp.kakao, NavApp.system])
                FilledButton.tonal(
                  onPressed: () => Directions.open(a, s),
                  child: Text(context.isEn ? a.labelEn : a.label),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(l.navCar, style: theme.textTheme.bodySmall),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final a
                  in context.isEn
                      ? [
                          NavApp.google,
                          NavApp.naverNavi,
                          NavApp.kakaoCar,
                          NavApp.tmap,
                        ]
                      : [
                          NavApp.tmap,
                          NavApp.naverNavi,
                          NavApp.kakaoCar,
                          NavApp.google,
                        ])
                FilledButton.tonal(
                  onPressed: () => Directions.open(a, s),
                  child: Text(context.isEn ? a.labelEn : a.label),
                ),
            ],
          ),
          const Divider(height: 32),
          Row(
            children: [
              if (_mine == null) ...[
                const Illust(5, height: 56, radius: 28),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _mine == null ? l.didYouVisit : l.myRating,
                      style: theme.textTheme.titleMedium,
                    ),
                    if (_mine == null)
                      Text(l.tapOnce, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ThumbPicker(selected: _mine, onPick: _rate),
          const SizedBox(height: 12),
          Center(
            child: TextButton.icon(
              onPressed: _markVisited,
              icon: Icon(
                _visited ? Icons.check_circle : Icons.add_location_alt_outlined,
                size: 18,
              ),
              label: Text(_visited ? l.markedVisited : l.markVisited),
            ),
          ),
          Center(
            child: TextButton.icon(
              onPressed: _report,
              icon: const Icon(Icons.flag_outlined, size: 18),
              label: Text(l.reportButton),
            ),
          ),
        ],
      ),
    );
  }
}
