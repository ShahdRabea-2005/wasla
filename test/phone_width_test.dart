import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/core/router/app_router.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/theme/app_theme.dart';

/// كل شاشة لازم تفتح على عرض موبايل عادي (٣٦٠ نقطة) من غير ما أي حاجة تعدّي
/// حدود الشاشة. الاختبار ده بيمسك مشاكل الـ overflow بدري.
void main() {
  for (final String route in AppRoutes.all) {
    testWidgets('$route على عرض ٣٦٠', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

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
