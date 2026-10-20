import 'package:flutter/material.dart';

import '../models/rating.dart';

/// "4.4점 · 평가 38" 한 줄.
class RatingBadge extends StatelessWidget {
  const RatingBadge(this.summary, {super.key});

  final RatingSummary summary;

  @override
  Widget build(BuildContext context) {
    final avg = summary.average;
    final text = avg == null
        ? '아직 평가 없음'
        : '${avg.toStringAsFixed(1)}점 · 평가 ${summary.total}';
    return Text(text, style: Theme.of(context).textTheme.bodyMedium);
  }
}

/// 4단계별 비율 막대.
class RatingBreakdown extends StatelessWidget {
  const RatingBreakdown(this.summary, {super.key});

  final RatingSummary summary;

  static const _short = {
    ThumbRating.twoUp: '친구 데려올 가게',
    ThumbRating.oneUp: '단골 될 가게',
    ThumbRating.oneDown: '대안 없으면',
    ThumbRating.twoDown: '안 갈 가게',
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        for (final t in ThumbRating.values.reversed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              children: [
                SizedBox(width: 36, child: Text(t.emoji)),
                SizedBox(width: 110, child: Text(_short[t]!)),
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
                      child: _label(t),
                    )
                  : OutlinedButton(
                      onPressed: () => onPick(t),
                      child: _label(t),
                    ),
            ),
          ),
      ],
    );
  }

  Widget _label(ThumbRating t) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            SizedBox(width: 40, child: Text(t.emoji, style: const TextStyle(fontSize: 18))),
            Expanded(child: Text(t.label)),
          ],
        ),
      );
}
