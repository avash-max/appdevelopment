
import 'package:flutter_test/flutter_test.dart';
import 'package:sprint_one/main.dart';

void main() {
  testWidgets('UNSCROLL app starts successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UnscrollApp());

    expect(find.text('UNSCROLL'), findsOneWidget);
  });
}
