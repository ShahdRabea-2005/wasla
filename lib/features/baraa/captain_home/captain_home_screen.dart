import 'package:flutter/material.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/w_screen.dart';
import '../widgets/captain_bottom_nav.dart';
import 'widgets/captain_home_content.dart';

/// ٣٫١ — الرئيسية · كابتن
/// المالك: براء · الفرع: feature/baraa/captain_screens
///
/// الفروع في widgets/captain_home_content.dart:
/// - الترحيب باسم الكابتن وعدد الإشعارات
/// - كارت حالة استقبال الطلبات (من حقل online في بيانات الكابتن)
/// - كارت «تم الاتفاق» (أول رحلة نشطة من trips.active())
/// - قايمة الطلبات المتاحة مع زر «قدّم عرض سعرك»
///
/// ملاحظة: `WScreen` عنده باراميتر bottomNav بس مش بيرسمه حاليًا، فعشان
/// مفيش تعديل في `lib/core/`، الشريط بيتحط هنا بـ Scaffold خارجي — نفس
/// أسلوب علاء في شاشاته. والشريط نفسه `CaptainBottomNav` (نسخة محلية
/// بـ maxLines: 1 عشان تمانع عرض ٣٦٠ مع خط الاختبار) — أول ما
/// `WBottomNav` المشترك يتصلح نرجعله.
class CaptainHomeScreen extends StatelessWidget {
  const CaptainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      bottomNavigationBar: CaptainBottomNav(
        items: AppNav.captainTabs,
        currentIndex: 0,
        onTap: (int index) =>
            AppNav.go(context, AppNav.captainTabs[index].route),
      ),
      body: const WScreen(
        title: 'الرئيسية',
        subtitle: '٣٫١ · كابتن',
        showBack: false,
        showBell: false,
        child: CaptainHomeScreenContent(),
      ),
    );
  }
}
