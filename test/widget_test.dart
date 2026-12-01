import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kopiloka/main.dart';
import 'package:kopiloka/presentation/widgets/category_filter_bar.dart';

void main() {
  testWidgets('KopiLoka renders menu catalog and supports search and filters', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const KopiLokaApp());
    await tester.pumpAndSettle();

    expect(find.text('KopiLoka'), findsOneWidget);
    expect(find.text('Kopi Susu Gula Aren'), findsWidgets);
    expect(find.text('Pilihan Populer'), findsOneWidget);
    expect(find.text('Katalog Menu'), findsOneWidget);

    final categoryScrollable = find.descendant(
      of: find.byType(CategoryFilterBar),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('Pastry'),
      150,
      scrollable: categoryScrollable,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pastry'));
    await tester.pumpAndSettle();

    expect(find.text('Almond Butter Croissant'), findsOneWidget);
    expect(find.text('Espresso Tiramisu Slice'), findsOneWidget);
    expect(find.text('2 menu tersedia'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Tiramisu');
    await tester.pumpAndSettle();

    expect(find.text('Espresso Tiramisu Slice'), findsOneWidget);
    expect(find.text('1 menu tersedia'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    expect(find.text('8 menu tersedia'), findsOneWidget);

    await tester.tap(find.text('Favorit'));
    await tester.pumpAndSettle();

    expect(find.text('Menu Favorit Saya'), findsOneWidget);
    expect(find.text('2 menu tersedia'), findsOneWidget);
  });

  testWidgets('KopiLoka supports adding items and placing order on small screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const KopiLokaApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.add_rounded).first);
    await tester.pumpAndSettle();

    expect(find.text('1 item dipilih'), findsOneWidget);
    expect(find.text('Pesan'), findsOneWidget);

    await tester.tap(find.text('Pesan'));
    await tester.pumpAndSettle();

    expect(find.text('1 item dipilih'), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets(
    'Pilihan Populer cards render without overflow on enlarged text scale',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(() {
        tester.platformDispatcher.clearTextScaleFactorTestValue();
        tester.view.reset();
      });

      await tester.pumpWidget(const KopiLokaApp());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Pilihan Populer'), findsOneWidget);
      expect(find.text('Kopi Susu Gula Aren'), findsWidgets);
    },
  );
}
