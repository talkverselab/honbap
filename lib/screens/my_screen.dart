import '../edition.dart';
import '../util/en_text.dart';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/app_settings.dart';
import '../data/store_repository.dart';
import '../l10n/l10n.dart';
import '../util/layout.dart';
import '../models/rating.dart';
import '../models/recommendation.dart';
import '../models/store.dart';
import '../widgets/principle_tags.dart';
import 'owner_login_screen.dart';
import 'role_screen.dart';
import 'store_detail_screen.dart';
import '../widgets/illust.dart';

/// 내 혼밥 기록장 — 포인트·배지·내가 평가한 가게(내 단골 지도) + 언어 + 사장님 입구.
class MyScreen extends StatefulWidget {
  const MyScreen({super.key, required this.repository, this.onFind});

  /// 빈 단골 지도에서 '근처 가게 찾기' → 찾기 탭으로.
  final VoidCallback? onFind;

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
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      await _fetch();
      if (mounted && _failed) setState(() => _failed = false);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _deleteMine() async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.deleteMyData),
        content: Text(l.deleteMyDataBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(
              l.deleteMyData,
              style: TextStyle(color: Theme.of(c).colorScheme.error),
            ),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await widget.repository.deleteMyData();
    } catch (_) {
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.loadFailed)));
      return;
    }
    await _load();
    if (mounted)
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l.deleteMyDataDone)));
  }

  Future<void> _fetch() async {
    final status = await widget.repository.myStatus();
    final mine = await widget.repository.myRatings();
    final stores = mine.isEmpty
        ? <Store>[]
        : await widget.repository.fetchByIds(mine.keys.toList());
    final visits = await widget.repository.myVisits();
    final vids = visits
        .map((v) => v.storeId)
        .toSet()
        .difference(mine.keys.toSet())
        .toList();
    final vstores = vids.isEmpty
        ? <Store>[]
        : await widget.repository.fetchByIds(vids);
    if (!mounted) return;
    setState(() {
      _status = status;
      _mine = mine;
      _stores = stores;
      _visits = visits;
      _visitStores = {
        for (final s in [...stores, ...vstores]) s.id: s,
      };
    });
  }

  Future<void> _ownerLogin() async {
    final ok = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => OwnerLoginScreen(repository: widget.repository),
      ),
    );
    if (ok == true) await AppSettings.setRole('owner');
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final st = _status;
    final favorites = _stores
        .where((s) => (_mine[s.id]?.score ?? 0) >= 4)
        .toList();
    final others = _stores.where((s) => (_mine[s.id]?.score ?? 0) < 4).toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(l.myTitle),
        actions: [
          // 손님으로 시작한 사람도 한눈에 사장님 쪽으로 갈 수 있게(맨 아래 단추만으로는 못 찾음)
          if (!isTravel)
            TextButton.icon(
              onPressed: _ownerLogin,
              icon: const Icon(Icons.storefront_outlined, size: 18),
              label: Text(l.tabOwner),
            ),
          const LanguageMenu(),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: pagePadding(context, 16, reserved: 80),
          children: [
            if (_failed)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.wifi_off),
                  title: Text(l.loadFailed),
                  trailing: TextButton(onPressed: _load, child: Text(l.retry)),
                ),
              ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Illust(7, height: 64, radius: 32),
                    const SizedBox(width: 8),
                    _stat(theme, l.points, st == null ? '-' : '${st.points}p'),
                    _stat(theme, l.ratings, st == null ? '-' : '${st.ratings}'),
                    _stat(theme, l.visits, st == null ? '-' : '${st.visits}'),
                    _stat(theme, l.badge, st?.badge ?? '–'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(l.pointsNote, style: theme.textTheme.bodySmall),
            const SizedBox(height: 20),
            Text(l.favorites, style: theme.textTheme.titleMedium),
            if (favorites.isEmpty)
              EmptyState(
                illust: 8,
                text: l.favoritesEmpty,
                hint: l.tapOnce,
                actionLabel: widget.onFind == null ? null : l.findNearby,
                actionIcon: Icons.map_outlined,
                onAction: widget.onFind,
              ),
            for (final s in favorites) _tile(s),
            if (others.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l.notAgain, style: theme.textTheme.titleMedium),
              for (final s in others) _tile(s),
            ],
            if (_visits.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l.visitsHeader, style: theme.textTheme.titleMedium),
              Text(l.visitsNote, style: theme.textTheme.bodySmall),
              for (final v in _visits.take(30))
                if (_visitStores[v.storeId] case final st?)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(context.isEn ? storeNameEn(st.name) : st.name),
                    subtitle: Text(
                      '${v.date.month}/${v.date.day} · ${v.source == 'gps' ? l.auto : l.manual}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () async {
                        await widget.repository.visit(
                          v.storeId,
                          removed: true,
                          source: v.source,
                        );
                        _load();
                      },
                    ),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => StoreDetailScreen(
                          store: st,
                          repository: widget.repository,
                        ),
                      ),
                    ),
                  ),
            ],
            // 사장님 입구는 여기 한 곳(가게 등록·광고 문의는 로그인 뒤 사장님 탭에서). 여행자용에는 없다.
            if (!isTravel) ...[
              const SizedBox(height: 28),
              Text(l.areYouOwner, style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              OutlinedButton.icon(
                onPressed: _ownerLogin,
                icon: const Icon(Icons.storefront_outlined, size: 18),
                label: Text(l.ownerSignIn),
              ),
            ],
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: _deleteMine,
                child: Text(
                  l.deleteMyData,
                  style: TextStyle(
                    color: theme.colorScheme.error,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                for (final (label, path) in [
                  (l.privacyPolicy, 'privacy/'),
                  (l.termsOfUse, 'terms/'),
                  (l.support, 'support/'),
                ])
                  TextButton(
                    onPressed: () => launchUrl(
                      Uri.parse(
                        'https://honbob.app/${context.isEn ? 'en/' : ''}$path',
                      ),
                      mode: LaunchMode.externalApplication,
                    ),
                    child: Text(
                      label,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        decoration: TextDecoration.underline,
                      ),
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
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.primary,
          ),
          textAlign: TextAlign.center,
        ),
        Text(label, style: theme.textTheme.bodySmall),
      ],
    ),
  );

  Widget _tile(Store s) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Text(
      _mine[s.id]?.emoji ?? '',
      style: const TextStyle(fontSize: 20),
    ),
    title: Row(
      children: [
        Flexible(
          child: Text(
            context.isEn ? storeNameEn(s.name) : s.name,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        CertBadge(s),
      ],
    ),
    subtitle: Text(
      context.isEn
          ? '${categoryEn(s.category)} · ${addressEn(s.address)}'
          : '${s.category} · ${s.address}',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
    onTap: () async {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              StoreDetailScreen(store: s, repository: widget.repository),
        ),
      );
      _load();
    },
  );
}
