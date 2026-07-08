import 'package:flutter_test/flutter_test.dart';
import 'package:pet_shop_app/core/app/app.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const App());

    expect(find.byType(App), findsOneWidget);
  });
}