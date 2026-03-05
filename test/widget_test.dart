import 'package:flutter_test/flutter_test.dart';
import 'package:lifestack_ui/main.dart';

void main() {
  testWidgets('ProtocolApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProtocolApp());

    // Verify that the title 'LIFESTACK / PROTOCOL 30' is present.
    expect(find.text('LIFESTACK / PROTOCOL 30'), findsOneWidget);
  });
}
