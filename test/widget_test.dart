// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_animation_demo/main.dart';

void main() {
  testWidgets('Home page displays animation menu', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Flutter Animations Demo'), findsOneWidget);
    expect(find.text('Implicit Animation'), findsOneWidget);
    expect(find.text('Explicit Animation'), findsOneWidget);
    expect(find.text('Interactive Animation'), findsOneWidget);
    expect(find.text('Transition Example'), findsOneWidget);
  });
}
