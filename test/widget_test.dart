import 'package:flutter_test/flutter_test.dart';
import 'package:pawplan/app.dart';

void main() {
  testWidgets('PawPlanApp shows splash screen then navigates to home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PawPlanApp());

    expect(find.text('PawPlan'), findsOneWidget);
    expect(find.text('Every paw Deserves Care'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.text('Milo'), findsOneWidget);
    expect(find.text("Today's Care"), findsOneWidget);
  });
}
