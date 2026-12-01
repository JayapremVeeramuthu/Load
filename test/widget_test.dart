import 'package:flutter_test/flutter_test.dart';
import 'package:loadlink/main.dart';

void main() {
  testWidgets('LoadLinkApp renders Customer LoginPage smoke test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const LoadLinkApp());
    expect(find.text('LoadLink'), findsOneWidget);
  });
}
