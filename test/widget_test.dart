import 'package:flutter_test/flutter_test.dart';
import 'package:chuyen_doi_app/main.dart';

void main() {
  testWidgets('Hiển thị tab Nhiệt độ', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Nhiệt độ'), findsOneWidget);
  });
}
