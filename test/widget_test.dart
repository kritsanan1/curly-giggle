import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:contentflow_pro/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: ContentflowProApp(),
      ),
    );

    // Verify that splash screen shows up
    expect(find.text('Contentflow Pro'), findsOneWidget);
  });
}
