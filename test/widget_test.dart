import 'package:flutter_test/flutter_test.dart';

import 'package:strike_badminton_shop/main.dart';

void main() {
  testWidgets('App launches test', (WidgetTester tester) async {
    // Build our app
    await tester.pumpWidget(const StrikeBadmintonApp());

    // Verify app title exists
    expect(find.text('Strike Badminton Shop'), findsOneWidget);
  });
}
