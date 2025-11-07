// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'package:coco_amphawa_store/main.dart';

void main() {
  testWidgets('App shows welcome screen', (WidgetTester tester) async {
    // Build our app inside a ProviderScope and trigger a frame.
    await tester.pumpWidget(ProviderScope(child: const MyApp()));
    await tester.pumpAndSettle();

    // Verify that the welcome text is shown.
    expect(find.text('COCO STORE'), findsOneWidget);
  });
}
