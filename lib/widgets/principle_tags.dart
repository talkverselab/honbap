import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/store.dart';

/// 인증 마크: "혼밥 인증" / "혼술 인증" / "혼술혼밥 인증" / "제휴 브랜드" / "혼밥 OK".
class CertBadge extends StatelessWidget {
  const CertBadge(this.store, {super.key});

  final Store store;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final auto = store.tier == StoreTier.franchise || store.tier == StoreTier.candidate;
    final l = context.l10n;
    final k = store.kind.lbl(context);
    final text = switch (store.tier) {
      StoreTier.certified => l.badgeCertified(k),
      StoreTier.brandPartner => l.badgePartner(k),
      StoreTier.franchise => l.badgeOk(k),
      StoreTier.candidate => l.badgeCandidate(k),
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
        for (final c in Cuisine.values.where(cuisines.contains)) tag(c.lbl(context)),
        for (final d in Drink.values.where(drinks.contains)) tag('🍶 ${d.lbl(context)}', drink: true),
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
    final l = context.l10n;
    if (store.tier == StoreTier.franchise || store.tier == StoreTier.candidate) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(store.tier == StoreTier.candidate ? l.preCertCandidate : l.preCertFranchise,
            style: Theme.of(context).textTheme.bodySmall),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _row(context, Icons.event_seat, l.seat, l.seatPromise, store.shareNote ?? store.sharePolicy.lbl(context)),
        _row(context, Icons.rice_bowl, l.meal, l.mealPromise, store.soloNote ?? l.sameForSolo),
        _row(context, Icons.sentiment_satisfied, l.service, l.servicePromise, null),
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
                  Text(context.l10n.headsUp(note), style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


/// "스폰서" 표시 — 결제한 가게는 항상 이 표시와 함께 위에 뜬다.
class SponsorTag extends StatelessWidget {
  const SponsorTag(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(border: Border.all(color: scheme.primary), borderRadius: BorderRadius.circular(4)),
      child: Text(text, style: TextStyle(fontSize: 11, color: scheme.primary, fontWeight: FontWeight.w600)),
    );
  }
}
