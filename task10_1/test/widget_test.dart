import 'package:flutter_test/flutter_test.dart';
import 'package:task10_1/main.dart';

void main() {
  testWidgets('Local file screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Local file read/write Demo'), findsOneWidget);
    expect(find.text('Write to local file:'), findsOneWidget);
    expect(find.text('Load'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
  });
}
