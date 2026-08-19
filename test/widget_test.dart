import 'package:flutter_test/flutter_test.dart';
import 'package:soulsister/main.dart';

void main() {
  testWidgets('Telemetry OS App render test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TelemetryApp());

    // Verify that Sistema listo appears on boot animation.
    expect(find.text('Sistema listo'), findsOneWidget);
  });
}
