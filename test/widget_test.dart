import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/app.dart';

/// اختبار أساسي: التطبيق بيفتح من غير أخطاء.
///
/// الاختبار القديم كان اختبار القالب الافتراضي لـ Flutter (`MyApp`) والكلاس
/// ده مش موجود في المشروع أصلاً فكان بيكسر تشغيل الاختبارات كلها.
void main() {
  testWidgets('التطبيق بيفتح على الشاشة الافتتاحية من غير أخطاء', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WaslaApp());
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
