import 'package:flutter/material.dart';

import '../data/find_bus.dart';
import '../l10n/l10n.dart';
import '../models/dish.dart';
import '../theme.dart';

/// 가게 상세의 "대표 음식" 줄: 밑줄 그은 음식 이름을 누르면 그림과 설명이 뜬다.
class DishRow extends StatelessWidget {
  const DishRow(this.dishes, {super.key});
  final List<Dish> dishes;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = Theme.of(context).textTheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(l.dishKnownFor, style: t.bodySmall),
      const SizedBox(height: 6),
      Wrap(spacing: 14, runSpacing: 8, children: [
        for (final d in dishes)
          InkWell(
            onTap: () => showDishSheet(context, d),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (d.img != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(d.img!, width: 36, height: 36, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox(width: 36, height: 36)),
                ),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  d.local,
                  style: t.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: HonbapColors.apricot,
                    decorationThickness: 2,
                  ),
                ),
              ),
            ]),
          ),
      ]),
    ]);
  }
}

Future<void> showDishSheet(BuildContext context, Dish d) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheet) {
      final l = sheet.l10n;
      final t = Theme.of(sheet).textTheme;
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            if (d.img != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 1.4,
                  child: Image.network(d.img!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const SizedBox.shrink()),
                ),
              ),
            const SizedBox(height: 14),
            Text(d.local, style: t.titleLarge),
            if (d.local != d.name) ...[
              const SizedBox(height: 2),
              Text('${l.dishKoreanName}: ${d.name}', style: t.bodySmall),
            ],
            const SizedBox(height: 10),
            Text(d.summary, style: t.bodyLarge),
            const SizedBox(height: 8),
            Text(l.dishGuess, style: t.bodySmall),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.search),
                label: Text(l.dishFind(d.local)),
                onPressed: () {
                  Navigator.of(sheet).pop();
                  Navigator.of(context).popUntil((r) => r.isFirst);
                  findRequest.value = d.name;
                },
              ),
            ),
          ]),
        ),
      );
    },
  );
}
