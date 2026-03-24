// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flut_test_proj/first_flutter_test_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Random color screen renders initial values',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FirstFlutterTestApp());

    expect(find.text('Tap me to change my color!'), findsOneWidget);
    expect(find.text('Red: 0'), findsOneWidget);
    expect(find.text('Green: 0'), findsOneWidget);
    expect(find.text('Blue: 0'), findsOneWidget);
  });
}
