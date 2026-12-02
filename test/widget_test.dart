import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:jeu_pendu/main.dart';

void main() {
  testWidgets('home screen opens the difficulty selection', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 275);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MonJeu());

    expect(find.text('LE GRAND PENDU'), findsOneWidget);

    await tester.ensureVisible(find.text('COMMENCER À JOUER'));
    await tester.tap(find.text('COMMENCER À JOUER'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('À TOI DE CHOISIR !'), findsOneWidget);
    expect(find.text('FACILE'), findsOneWidget);
  });
}
