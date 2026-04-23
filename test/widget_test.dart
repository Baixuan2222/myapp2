// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Contact form fields render correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const ContactApp());

    expect(find.text('我的通訊錄'), findsOneWidget);
    expect(find.text('好友姓名'), findsOneWidget);
    expect(find.text('好友電話號碼'), findsOneWidget);
    expect(find.text('好友生日'), findsOneWidget);
    expect(find.text('好友興趣'), findsOneWidget);
    expect(find.text('球類運動'), findsOneWidget);
    expect(find.text('游泳'), findsOneWidget);
    expect(find.text('音樂'), findsOneWidget);
    expect(find.text('看電影'), findsOneWidget);
    expect(find.text('旅遊'), findsOneWidget);
    expect(find.text('電腦遊戲'), findsOneWidget);
    expect(find.text('確定'), findsOneWidget);
  });
}
