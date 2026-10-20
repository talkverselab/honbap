import 'package:flutter/material.dart';

import '../data/store_repository.dart';
import '../models/rating.dart';
import '../models/recommendation.dart';
import '../models/store.dart';
import '../widgets/principle_tags.dart';
import 'ad_request_screen.dart';
import 'register_screen.dart';
import 'store_detail_screen.dart';

/// 내 혼밥 기록장 — 포인트·배지·내가 평가한 가게(내 단골 지도).
class MyScreen extends StatefulWidget {
  const MyScreen({super.key, required this.repository});

  final StoreRepository repository;

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  MyStatus? _status;
  Map<String, ThumbRating> _mine = {};
  List<Store> _stores = [];
  List<Visit> _visits = [];
  Map<String, Store> _visitStores = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final status = await widget.repository.myStatus();
    final mine = await widget.repository.myRatings();
    final stores = mine.isEmpty ? <Store>[] : await widget.repository.fetchByIds(mine.keys.toList());
    final visits = await widget.repository.myVisits();
    final vids = visits.map((v) => v.storeId).toSet().difference(mine.keys.toSet()).toList();
    final vstores = vids.isEmpty ? <Store>[] : await widget.repository.fetchByIds(vids);
    if (!mounted) return;
    setState(() {
      _status = status;
      _mine = mine;
      _stores = stores;
      _visits = visits;
      _visitStores = {for (final s in [...stores, ...vstores]) s.id: s};
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final st = _status;
    final favorites = _stores.where((s) => (_mine[s.id]?.score ?? 0) >= 4).toList();
    final others = _stores.where((s) => (_mine[s.id]?.score ?? 0) < 4).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('내 혼밥 기록장')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    _stat(theme, '포인트', st == null ? '-' : '${st.points}p'),
                    _stat(theme, '평가', st == null ? '-' : '${st.ratings}'),
                    _stat(theme, '간 곳', st == null ? '-' : '${st.visits}'),
                    _stat(theme, '배지', st?.badge ?? '아직'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '가게마다 첫 평가에 100p, 평가 5·20·50곳에 배지와 보너스. '
              '지금은 시작 단계라 교환처가 적지만, 리뷰로 쌓인 포인트만큼 제휴 가게 쿠폰으로 반드시 보상하겠습니다.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            Text('내 단골 지도 (👍 이상)', style: theme.textTheme.titleMedium),
            if (favorites.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text('아직 없어요. 다녀온 가게에 👍를 남기면 여기에 쌓여요.', style: theme.textTheme.bodySmall),
              ),
            for (final s in favorites) _tile(s),
            if (others.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('다시 안 갈 곳', style: theme.textTheme.titleMedium),
              for (final s in others) _tile(s),
            ],
            if (_visits.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('간 곳 (GPS 자동 기록)', style: theme.textTheme.titleMedium),
              Text('잘못 잡혔으면 ✕ 로 지울 수 있어요. 지운 기록은 통계에서 빠져요.', style: theme.textTheme.bodySmall),
              for (final v in _visits.take(30))
                if (_visitStores[v.storeId] case final st?)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(st.name),
                    subtitle: Text('${v.date.month}/${v.date.day} · ${v.source == 'gps' ? '자동' : '직접'}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () async {
                        await widget.repository.visit(v.storeId, removed: true, source: v.source);
                        _load();
                      },
                    ),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => StoreDetailScreen(store: st, repository: widget.repository),
                    )),
                  ),
            ],
            const SizedBox(height: 28),
            Text('사장님이세요?', style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => RegisterScreen(repository: widget.repository))),
                    icon: const Icon(Icons.storefront_outlined, size: 18),
                    label: const Text('우리 가게 등록'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AdRequestScreen(repository: widget.repository))),
                    icon: const Icon(Icons.campaign_outlined, size: 18),
                    label: const Text('광고 신청'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(ThemeData theme, String label, String value) => Expanded(
        child: Column(
          children: [
            Text(value, style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.primary)),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      );

  Widget _tile(Store s) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Text(_mine[s.id]?.emoji ?? '', style: const TextStyle(fontSize: 20)),
        title: Row(children: [
          Flexible(child: Text(s.name, overflow: TextOverflow.ellipsis)),
          const SizedBox(width: 8),
          CertBadge(s),
        ]),
        subtitle: Text('${s.category} · ${s.address}', maxLines: 1, overflow: TextOverflow.ellipsis),
        onTap: () async {
          await Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => StoreDetailScreen(store: s, repository: widget.repository),
          ));
          _load();
        },
      );
}
