import 'package:flutter_test/flutter_test.dart';
import 'package:pump_platform/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const PumpPlatformApp());
    expect(find.byType(PumpPlatformApp), findsOneWidget);
  });
}
