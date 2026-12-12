import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:honbap/data/store_repository.dart';
import 'package:honbap/l10n/app_localizations.dart';
import 'package:honbap/models/rating.dart';
import 'package:honbap/screens/home_screen.dart';
import 'package:honbap/screens/store_detail_screen.dart';
import 'package:honbap/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('홈: 예시 가게 목록과 필터', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);
    final repo = SampleStoreRepository();
    await tester.pumpWidget(MaterialApp(theme: honbapTheme(), locale: const Locale('ko'), localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: HomeScreen(repository: repo, mapEnabled: false)));
    await tester.pumpAndSettle();
    expect(find.text('한그릇 국밥'), findsOneWidget);
    // 혼술 필터 → 혼밥 전용 가게는 사라지고 혼술 가게만 남음
    await tester.tap(find.widgetWithText(FilterChip, '혼술'));
    await tester.pumpAndSettle();
    expect(find.text('오늘의 백반'), findsNothing);
    expect(find.text('버거 프랜차이즈 시청점'), findsNothing);
    expect(find.text('혼자서도 이자카야'), findsOneWidget);
  });

  testWidgets('상세: 평가 4단계와 신고 버튼', (tester) async {
    final repo = SampleStoreRepository();
    final store = (await repo.fetchStores()).firstWhere((s) => s.id == 's3');
    await tester.pumpWidget(MaterialApp(theme: honbapTheme(), locale: const Locale('ko'), localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: StoreDetailScreen(store: store, repository: repo)));
    await tester.pumpAndSettle();
    final list = find.byType(Scrollable).first;
    for (final t in ThumbRating.values) {
      await tester.scrollUntilVisible(find.text(t.label), 200, scrollable: list);
      expect(find.text(t.label), findsOneWidget);
    }
    await tester.scrollUntilVisible(find.text(ThumbRating.twoUp.label), 200, scrollable: list);
    await tester.tap(find.text(ThumbRating.twoUp.label));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.textContaining('평가 2'), -200, scrollable: list);
    expect(find.textContaining('평가 2'), findsOneWidget); // 1건 → 2건
    await tester.scrollUntilVisible(find.textContaining('안 되거나 없어진'), 200, scrollable: list);
    expect(find.textContaining('안 되거나 없어진'), findsOneWidget);
  });
}
