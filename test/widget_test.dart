import 'package:flutter_test/flutter_test.dart';
import 'package:azhari_b2b/main.dart';

void main() {
  testWidgets('App starts without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const AzhariB2BApp());

    // نتحقق فقط أن التطبيق خدم
    expect(find.byType(AzhariB2BApp), findsOneWidget);
  });
}
