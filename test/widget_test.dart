import 'package:flutter_test/flutter_test.dart';

import 'package:defcon_alert_demo/main.dart';

void main() {
  testWidgets('Escalate button raises the DEFCON level shown on screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DefconAlertApp());

    // Starts at DEFCON 5 (peacetime, lowest alert).
    expect(find.text('DEFCON 5'), findsOneWidget);
    expect(find.text('FADE OUT'), findsOneWidget);

    // Tap "Escalate" and confirm the panel steps up to DEFCON 4.
    await tester.tap(find.text('Escalate'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('DEFCON 5'), findsNothing);
    expect(find.text('DEFCON 4'), findsOneWidget);
  });
}
