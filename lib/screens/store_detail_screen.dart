import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/store_repository.dart';
import '../models/rating.dart';
import '../models/store.dart';
import '../util/directions.dart';
import '../widgets/principle_tags.dart';
import '../widgets/rating_view.dart';
import '../widgets/scene_image.dart';

class StoreDetailScreen extends StatefulWidget {
  const StoreDetailScreen({super.key, required this.store, required this.repository});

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

  @override
  void initState() {
    super.initState();
    widget.repository.myRatings().then((m) {
      if (mounted && m[_store.id] != null) setState(() => _mine = m[_store.id]);
    });
    widget.repository.menus(_store.id).then((m) {
      if (mounted) setState(() => _menus = m);
    });
    widget.repository.myVisits().then((v) {
      if (mounted) setState(() => _visited = v.any((x) => x.storeId == _store.id));
    });
  }

  Future<void> _markVisited() async {
    await widget.repository.visit(_store.id, source: 'manual', removed: _visited);
    if (!mounted) return;
    setState(() => _visited = !_visited);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_visited ? '간 곳으로 기록했어요' : '기록을 지웠어요')));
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

  Future<void> _report() async {
    final reason = await showModalBottomSheet<ReportReason>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('무엇이 문제였나요?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
            for (final r in ReportReason.values)
              ListTile(title: Text(r.label), onTap: () => Navigator.pop(ctx, r)),
          ],
        ),
      ),
    );
    if (reason == null || !mounted) return;
    final n = await widget.repository.report(_store, reason);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('신고 접수 (${reason.label} $n건). 확인 후 반영할게요.')),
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
  Future<void> _openNaverReviews() async {
    final id = _store.naverPlaceId;
    final src = _store.sourceUrl;
    final uri = id != null
        ? Uri.parse('https://m.place.naver.com/restaurant/$id/review/visitor')
        : (src != null && src.contains('naver'))
            ? Uri.parse(src)
            : Uri.parse('https://map.naver.com/p/search/${Uri.encodeComponent(_store.name)}');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final s = _store;
    return Scaffold(
      appBar: AppBar(title: Text(s.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SceneImage(s),
          const SizedBox(height: 14),
          Row(children: [CertBadge(s), const SizedBox(width: 8), Text(s.category)]),
          const SizedBox(height: 6),
          CuisineTags(s.cuisines, drinks: s.drinks),
          const SizedBox(height: 6),
          Text(s.address, style: theme.textTheme.bodySmall),
          const SizedBox(height: 20),
          Text('혼밥 약속', style: theme.textTheme.titleMedium),
          PrincipleList(s),
          if (_menus.isNotEmpty) ...[
            const Divider(height: 32),
            Text('1인 메뉴', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            for (final m in _menus.where((m) => !m.isSide))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  children: [
                    if (m.isSoloMain) const Padding(padding: EdgeInsets.only(right: 6), child: Text('👍')),
                    Expanded(child: Text(m.name)),
                    Text('${m.isEstimate ? '약 ' : ''}${_won(m.price)}', style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            if (_menus.any((m) => m.isEstimate))
              Text('"약"이 붙은 가격은 추정값이에요. 가게 확인 전엔 달라질 수 있어요.', style: theme.textTheme.bodySmall),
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
                      child: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(u, width: 160, fit: BoxFit.cover)),
                    ),
                ],
              ),
            ),
          ],
          const Divider(height: 32),
          Row(
            children: [
              Text('우리 손님 평가', style: theme.textTheme.titleMedium),
              const Spacer(),
              RatingBadge(s.ratings),
            ],
          ),
          const SizedBox(height: 8),
          RatingBreakdown(s.ratings),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _openNaverReviews,
            icon: const Icon(Icons.open_in_new),
            label: const Text('네이버 리뷰 보기'),
          ),
          const SizedBox(height: 16),
          Text('길찾기', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              for (final a in NavApp.values) ...[
                Expanded(
                  child: FilledButton.tonal(
                    onPressed: () => Directions.open(a, s),
                    child: Text(a.label),
                  ),
                ),
                if (a != NavApp.values.last) const SizedBox(width: 8),
              ],
            ],
          ),
          const Divider(height: 32),
          Text(_mine == null ? '다녀오셨나요?' : '내 평가 (눌러서 바꿀 수 있어요)',
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          ThumbPicker(selected: _mine, onPick: _rate),
          const SizedBox(height: 12),
          Center(
            child: TextButton.icon(
              onPressed: _markVisited,
              icon: Icon(_visited ? Icons.check_circle : Icons.add_location_alt_outlined, size: 18),
              label: Text(_visited ? '간 곳으로 기록됨 (누르면 지움)' : '간 곳으로 기록'),
            ),
          ),
          Center(
            child: TextButton.icon(
              onPressed: _report,
              icon: const Icon(Icons.flag_outlined, size: 18),
              label: const Text('혼술혼밥이 안 되거나 없어진 가게예요'),
            ),
          ),
        ],
      ),
    );
  }
}
