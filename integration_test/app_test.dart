import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flavoria/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('FLAVORIA Welcome to Home navigation test',
      (WidgetTester tester) async {

    await tester.pumpWidget(const FlavoriaApp());
    await tester.pumpAndSettle();

    expect(find.text('FLAVORIA'), findsWidgets);
    expect(find.text('GET STARTED'), findsOneWidget);

    await tester.tap(find.text('GET STARTED'));
    await tester.pumpAndSettle();

    expect(find.text('API TEST'), findsOneWidget);
    expect(find.text('PERMISSIONS'), findsOneWidget);
  });
}
