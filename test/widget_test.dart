import 'package:flutter_test/flutter_test.dart';
import 'package:l200230214_minggu6/main.dart';

void main() {
  testWidgets('BrandStudio smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BrandStudioApp());

    // Verify that our app title is present.
    expect(find.text('BrandStudio'), findsOneWidget);

    // Verify that the Hero text is present.
    expect(find.text('Ignite Your Brand Identity'), findsOneWidget);

    // Verify that the Submit Brief button exists.
    expect(find.text('Submit Brief'), findsOneWidget);
  });
}
