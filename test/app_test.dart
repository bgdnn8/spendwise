import 'package:flutter_test/flutter_test.dart';
import 'package:spendwise/main.dart';

void main() {
  testWidgets('shows app title on start screen', (tester) async {
    await tester.pumpWidget(const SpendWiseApp());
    expect(find.text('SpendWise'), findsOneWidget);
  });
}
