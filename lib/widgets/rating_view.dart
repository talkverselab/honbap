import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/rating.dart';

/// "4.4점 · 평가 38" 한 줄.
class RatingBadge extends StatelessWidget {
  const RatingBadge(this.summary, {super.key});

  final RatingSummary summary;

  @override
  Widget build(BuildContext context) {
    final avg = summary.average;
    final text = avg == null
        ? context.l10n.noRatingsYet
        : context.l10n.ratingLine(avg.toStringAsFixed(1), summary.total);
    return Text(text, style: Theme.of(context).textTheme.bodyMedium);
  }
}

/// 4단계별 비율 막대.
class RatingBreakdown extends StatelessWidget {
  const RatingBreakdown(this.summary, {super.key});

  final RatingSummary summary;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // 평가가 없으면 0% 막대 4개 대신 한 줄 안내
    if (summary.total == 0) return Align(alignment: Alignment.centerLeft, child: Text(context.l10n.noRatingsHint, style: Theme.of(context).textTheme.bodySmall));
    return Column(
      children: [
        for (final t in ThumbRating.values.reversed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                SizedBox(width: 36, child: Text(t.emoji)),
                SizedBox(width: 110, child: Text(t.shortLbl(context), style: const TextStyle(fontSize: 12))),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: summary.ratio(t),
                      minHeight: 8,
                      backgroundColor: scheme.surfaceContainerHighest,
                      color: t.score >= 4 ? scheme.primary : scheme.outline,
                    ),
                  ),
                ),
                SizedBox(
                  width: 44,
                  child: Text(
                    '${(summary.ratio(t) * 100).round()}%',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 손님이 고르는 4개 버튼. 다시 누르면 다른 단계로 바꿀 수 있다.
class ThumbPicker extends StatelessWidget {
  const ThumbPicker({super.key, required this.selected, required this.onPick});

  final ThumbRating? selected;
  final ValueChanged<ThumbRating> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final t in ThumbRating.values.reversed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: SizedBox(
              width: double.infinity,
              child: t == selected
                  ? FilledButton(
                      onPressed: () => onPick(t),
                      child: _label(context, t),
                    )
                  : OutlinedButton(
                      onPressed: () => onPick(t),
                      child: _label(context, t),
                    ),
            ),
          ),
      ],
    );
  }

  Widget _label(BuildContext context, ThumbRating t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            SizedBox(width: 40, child: Text(t.emoji, style: const TextStyle(fontSize: 18))),
            Expanded(child: Text(t.lbl(context))),
          ],
        ),
      );
}
