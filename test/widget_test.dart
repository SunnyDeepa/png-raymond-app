import 'package:flutter_test/flutter_test.dart';
import 'package:png_raymond_app/main.dart';

void main() {
  testWidgets('Home screen shows both app launch options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PngRaymondApp());

    expect(find.text('Go to PNG'), findsOneWidget);
    expect(find.text('Go to Raymond'), findsOneWidget);
    expect(find.text('Choose an application'), findsOneWidget);
  });
}
