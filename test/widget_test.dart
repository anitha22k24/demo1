import 'package:flutter_test/flutter_test.dart';
import 'package:pawplan/app.dart';

void main() {
  testWidgets('PawPlanApp renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const PawPlanApp());

    expect(find.text('PawPlan'), findsOneWidget);
    expect(find.text('Milo'), findsOneWidget);
    expect(find.text("Today's Care"), findsOneWidget);
  });
}
