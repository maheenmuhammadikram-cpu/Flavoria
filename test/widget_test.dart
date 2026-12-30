import 'package:flutter_test/flutter_test.dart';
import 'package:flavoria/main.dart';

void main() {
  testWidgets('FLAVORIA app launches successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FlavoriaApp());

    expect(find.text('FLAVORIA'), findsWidgets);
  });
}