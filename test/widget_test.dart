import 'package:flutter_test/flutter_test.dart';
import 'package:pawplan/app.dart';

void main() {
  testWidgets('PawPlanApp shows splash, onboarding, and home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PawPlanApp());

    // Splash screen
    expect(find.text('PawPlan'), findsOneWidget);
    expect(find.text('Every paw Deserves Care'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    // Onboarding page 1: Pet Care
    expect(find.text('Complete Pet Care'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Tap Next -> Page 2: Reminders
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Smart Reminders'), findsOneWidget);

    // Tap Next -> Page 3: Family Sharing
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Family Sharing'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Tap Get Started -> HomeScreen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Milo'), findsWidgets);
    expect(find.text('Add Pet'), findsOneWidget);
    expect(find.text('Daily Progress'), findsOneWidget);
    expect(find.text("Today's Tasks"), findsOneWidget);
    expect(find.text('Pending Tasks (4)'), findsOneWidget);
    expect(find.text('Completed Tasks (0)'), findsOneWidget);
  });
}
