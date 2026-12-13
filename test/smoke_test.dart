import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/app.dart';
import 'package:wasla/core/router/app_router.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/theme/app_theme.dart';

/// اختبار سريع: التطبيق بيفتح، وكل شاشة من الـ٢٧ بتبني من غير أخطاء.
void main() {
  testWidgets('التطبيق بيفتح على الشاشة الافتتاحية من غير أخطاء', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const WaslaApp());
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.byType(Scaffold), findsOneWidget);
  });

  for (final String route in AppRoutes.all) {
    testWidgets('يفتح $route من غير أخطاء', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp.router(
          theme: AppTheme.light,
          locale: const Locale('ar', 'EG'),
          routerConfig: AppRouter.createRouter(initialLocation: route),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }
}
