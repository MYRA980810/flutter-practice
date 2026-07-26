import 'package:flutter_test/flutter_test.dart';

import 'package:fiesta_planer/app.dart';

void main() {
  testWidgets('Onboarding shows the first slide and navigates forward', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Omitir introducción'), findsOneWidget);

    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    expect(find.text('Gestión de Élite'), findsOneWidget);
  });
}
