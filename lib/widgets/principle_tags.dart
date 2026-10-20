import 'package:flutter/material.dart';

import '../models/store.dart';

/// 인증 마크: "혼밥 인증" / "혼술 인증" / "혼술혼밥 인증" / "제휴 브랜드" / "혼밥 OK".
class CertBadge extends StatelessWidget {
  const CertBadge(this.store, {super.key});

  final Store store;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final auto = store.tier == StoreTier.franchise || store.tier == StoreTier.candidate;
    final text = switch (store.tier) {
      StoreTier.certified => '${store.kind.label} 인증',
      StoreTier.brandPartner => '제휴 브랜드 · ${store.kind.label}',
      StoreTier.franchise => '${store.kind.label} OK',
      StoreTier.candidate => '${store.kind.label} 후보',
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: auto ? scheme.surfaceContainerHighest : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: auto ? scheme.onSurfaceVariant : scheme.onPrimaryContainer,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// 음식 분류 + 술 분류 태그.
class CuisineTags extends StatelessWidget {
  const CuisineTags(this.cuisines, {super.key, this.drinks = const {}});

  final Set<Cuisine> cuisines;
  final Set<Drink> drinks;

  @override
  Widget build(BuildContext context) {
    if (cuisines.isEmpty && drinks.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    Widget tag(String text, {bool drink = false}) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: drink ? scheme.secondaryContainer : null,
            border: Border.all(color: scheme.outlineVariant),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(text, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant)),
        );
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      children: [
        for (final c in Cuisine.values.where(cuisines.contains)) tag(c.label),
        for (final d in Drink.values.where(drinks.contains)) tag('🍶 ${d.label}', drink: true),
      ],
    );
  }
}

/// 원칙 3가지와 이 가게가 미리 알린 내용.
class PrincipleList extends StatelessWidget {
  const PrincipleList(this.store, {super.key});

  final Store store;

  @override
  Widget build(BuildContext context) {
    if (store.tier == StoreTier.franchise || store.tier == StoreTier.candidate) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(store.tier == StoreTier.candidate
                ? '인증 전 가게예요. "혼밥·혼술"로 검색되는 곳이라 후보로 보여 드려요. 아니면 아래에서 알려 주세요.'
                : '인증 전 가게예요. 1인 손님이 흔한 곳이라 함께 보여 드려요.',
            style: Theme.of(context).textTheme.bodySmall),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _row(context, Icons.event_seat, '자리', '어느 자리든 앉을 수 있어요',
            store.shareNote ?? store.sharePolicy.label),
        _row(context, Icons.rice_bowl, '상차림', '1인분도 제대로 차려요',
            store.soloNote ?? '1인 주문도 똑같이 나와요'),
        _row(context, Icons.sentiment_satisfied, '응대', '눈치 주지 않아요', null),
      ],
    );
  }

  Widget _row(BuildContext context, IconData icon, String title, String promise, String? note) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$title · $promise', style: theme.textTheme.titleSmall),
                if (note != null)
                  Text('미리 알림: $note', style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
