import 'package:flutter_test/flutter_test.dart';
import 'package:honbap/models/rating.dart';

void main() {
  test('점수는 1/2/4/5', () {
    expect(ThumbRating.values.map((t) => t.score), [1, 2, 4, 5]);
  });

  test('평균과 보정 점수', () {
    const one = RatingSummary({ThumbRating.twoUp: 1});
    expect(one.average, 5.0);
    expect(one.rankScore, closeTo(20 / 6, 1e-9)); // (5 + 3×5) / 6 ≈ 3.3

    const many = RatingSummary({ThumbRating.twoUp: 30, ThumbRating.oneUp: 20});
    expect(many.average, closeTo(4.6, 1e-9));
    expect(many.rankScore, greaterThan(one.rankScore));
  });

  test('평가 없음', () {
    const none = RatingSummary({});
    expect(none.average, isNull);
    expect(none.rankScore, 3.0);
    expect(none.ratio(ThumbRating.oneUp), 0);
  });

  test('평가 바꾸기', () {
    const r = RatingSummary({ThumbRating.oneDown: 1});
    final changed = r.remove(ThumbRating.oneDown).add(ThumbRating.twoUp);
    expect(changed.total, 1);
    expect(changed.average, 5.0);
  });
}
