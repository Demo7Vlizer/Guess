// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:guess_game/main.dart';

void main() {
  testWidgets('App loads and shows category screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const GuessGameApp());

    // Pump frames to allow animations to settle
    await tester.pumpAndSettle(const Duration(seconds: 2));

    // Verify that the category screen title is displayed
    expect(find.text('GUESS'), findsOneWidget);
    expect(find.text('THE GAME'), findsOneWidget);
    
    // Verify that category cards are displayed
    expect(find.text('Flags'), findsOneWidget);
    expect(find.text('Logos'), findsOneWidget);
  });
}
