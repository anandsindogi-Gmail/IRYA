import 'package:app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'IRYA delivery location screen renders',
    (WidgetTester tester) async {
      await tester.pumpWidget(const IryaApp());

      expect(
        find.text('Set Delivery Location'),
        findsOneWidget,
      );

      expect(
        find.text('Enter your delivery location PIN code'),
        findsOneWidget,
      );

      expect(
        find.text('PIN Code'),
        findsOneWidget,
      );

      expect(
        find.text('Continue'),
        findsOneWidget,
      );
    },
  );
}