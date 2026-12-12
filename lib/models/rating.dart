import 'package:flutter/widgets.dart';

import '../l10n/l10n.dart';

/// 평점은 4단계만 둔다. 중간(3점)이 없어 좋다/싫다를 꼭 고르게 한다.
enum ThumbRating {
  twoDown(1, '👎👎', '안 갈 거야', "Won't go back", '안 갈 가게', "Won't return"),
  oneDown(2, '👎', '배고프고 대안이 없으면 먹을 거야', 'Only if hungry and nothing else', '대안 없으면', 'If no option'),
  oneUp(4, '👍', '단골이 될 거야', "I'd become a regular", '단골 될 가게', 'Regular'),
  twoUp(5, '👍👍', '친구를 데리고 올 거야. 이런 가게는 계속돼야 해', "I'd bring a friend. Places like this should last", '친구 데려올 가게', 'Bring a friend');

  const ThumbRating(this.score, this.emoji, this.label, this.labelEn, this.short, this.shortEn);

  final int score;
  final String emoji;
  final String label;
  final String labelEn;
  final String short;
  final String shortEn;
  String lbl(BuildContext c) => switch (this) {
        ThumbRating.twoDown => c.l10n.rateTwoDown,
        ThumbRating.oneDown => c.l10n.rateOneDown,
        ThumbRating.oneUp => c.l10n.rateOneUp,
        ThumbRating.twoUp => c.l10n.rateTwoUp,
      };
  String shortLbl(BuildContext c) => switch (this) {
        ThumbRating.twoDown => c.l10n.rateTwoDownShort,
        ThumbRating.oneDown => c.l10n.rateOneDownShort,
        ThumbRating.oneUp => c.l10n.rateOneUpShort,
        ThumbRating.twoUp => c.l10n.rateTwoUpShort,
      };
}

class RatingSummary {
  const RatingSummary(this.counts);

  /// 순위 보정용 가상 평가: 모든 가게가 3.0점 평가 [priorCount]개를 갖고 시작한다.
  static const priorCount = 5;
  static const priorScore = 3.0;

  final Map<ThumbRating, int> counts;

  int get total => counts.values.fold(0, (a, b) => a + b);

  /// 화면에 보여 주는 실제 평균. 평가가 없으면 null.
  double? get average {
    if (total == 0) return null;
    final sum = counts.entries.fold(0, (a, e) => a + e.key.score * e.value);
    return sum / total;
  }

  /// 순위 정렬용 보정 점수. 평가가 적은 가게가 맨 위로 튀지 않게 한다.
  double get rankScore {
    final sum = counts.entries.fold(0, (a, e) => a + e.key.score * e.value);
    return (sum + priorScore * priorCount) / (total + priorCount);
  }

  double ratio(ThumbRating t) => total == 0 ? 0 : (counts[t] ?? 0) / total;

  RatingSummary add(ThumbRating t) =>
      RatingSummary({...counts, t: (counts[t] ?? 0) + 1});

  RatingSummary remove(ThumbRating t) =>
      RatingSummary({...counts, t: ((counts[t] ?? 0) - 1).clamp(0, 1 << 30)});
}
