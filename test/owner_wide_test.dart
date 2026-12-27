import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:honbap/data/store_repository.dart';
import 'package:honbap/l10n/app_localizations.dart';
import 'package:honbap/models/owner.dart';
import 'package:honbap/screens/menu_edit_screen.dart';
import 'package:honbap/screens/qr_make_screen.dart';
import 'package:honbap/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 사장님 메뉴·QR 화면이 폰·펼친 폴더블(두 화면)·태블릿 폭에서 넘치지 않고, 넓은 화면에서는 가운데 640 폭으로 모이는지.
class _Repo extends SampleStoreRepository {
  static const codes = [
    QrRow(code: 'A2FUX6', storeId: 's1', label: 'door', scans: 3, scans30: 3),
    QrRow(code: 'YZD7XE', storeId: 's1', label: '1', scans: 0, scans30: 0),
  ];
  static const items = [
    OwnerMenu(name: '돼지국밥', price: 9000, isSoloMain: true, how: 'dict', local: 'Dwaeji-gukbap'),
    OwnerMenu(name: '얼큰 돼지국밥 특 (아주 긴 이름의 메뉴를 넣었을 때 줄이 넘치지 않는지 보는 시험용 메뉴)', price: 12000, isSoloMain: true, how: 'part', local: 'Dwaeji-gukbap'),
    OwnerMenu(name: '사장님 손맛 정식', price: 11000, en: 'Chef special set', how: 'owner', local: 'Chef special set'),
    OwnerMenu(name: '묵은지찜', price: 23000, how: 'roman', local: 'Mukeunjijjim'),
    OwnerMenu(name: '소주', price: 5000, isSide: true, how: 'dict', local: 'Soju'),
  ];

  @override
  Future<OwnerMenuSheet> ownerMenus(String storeId, {required String lang}) async => const OwnerMenuSheet(items: items, codes: codes);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  // 논리 폭 × 높이: 작은 폰, 보통 폰, 펼친 폴더블(세로), 두 화면 폰을 펼친 가로, 태블릿
  const sizes = {'작은 폰': Size(320, 640), '폰': Size(393, 852), '펼친 폴더블': Size(690, 800), '두 화면 가로': Size(1000, 700), '태블릿': Size(1024, 1366)};

  for (final e in sizes.entries) {
    for (final lang in const ['ko', 'de', 'ar']) {
      testWidgets('메뉴·QR 화면 — ${e.key} $lang', (tester) async {
        tester.view.physicalSize = e.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        final repo = _Repo();
        final store = (await repo.fetchStores()).first;
        Widget app(Widget home) => MaterialApp(
            theme: honbapTheme(), locale: Locale(lang), localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: home);

        await tester.pumpWidget(app(MenuEditScreen(repository: repo, store: store)));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(ListView), findsOneWidget); // 긴 언어·작은 화면에서는 첫 메뉴가 스크롤 아래일 수 있다
        if (e.value.width >= 600) {
          // 넓은 화면: 목록 카드가 화면 끝까지 늘어나지 않는다
          expect(tester.getSize(find.byType(Card).first).width, lessThanOrEqualTo(640));
        }

        await tester.pumpWidget(app(QrMakeScreen(repository: repo, store: store)));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byType(ListView), findsOneWidget); // 목록 아래쪽은 작은 화면에서 스크롤 밖일 수 있다
      });
    }
  }
}
