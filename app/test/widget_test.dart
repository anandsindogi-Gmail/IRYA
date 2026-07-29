import 'package:flutter_test/flutter_test.dart';

import 'package:app/app.dart';

void main() {
  testWidgets('Home screen renders headline', (WidgetTester tester) async {
    await tester.pumpWidget(const IryaApp());

    expect(find.text('Search Once. Shop Smarter.'), findsOneWidget);
    expect(find.text('IRYA'), findsOneWidget);
  });
}
