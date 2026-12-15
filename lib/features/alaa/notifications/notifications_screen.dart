import 'package:flutter/material.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/w_screen.dart';
import '../widgets/client_bottom_nav.dart';
import 'widgets/notifications_content.dart';

/// ٢٫١١ — مركز الإشعارات · عميل
/// المالك: علاء · الفرع: feature/alaa/client_screens
///
/// المكوّنات من التصميم:
/// - كروت الإشعارات + تمييز غير المقروء (في widgets/notifications_content.dart)
/// - إجراء «تعليم الكل كمقروء»
/// - شريط التنقل السفلي بتاع العميل
///
/// ملاحظة: `WScreen` عنده باراميتر bottomNav بس مش بيرسمه حاليًا، فعشان مفيش
/// تعديل في `lib/core/`، الشريط بيتحط هنا بـ Scaffold خارجي. والشريط نفسه
/// `ClientBottomNav` (نسخة محلية بـ maxLines:1 عشان تمانع عرض ٣٦٠ مع خط
/// الاختبار) — أول ما `WBottomNav` يتصلح في core نرجعله.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      bottomNavigationBar: ClientBottomNav(
        items: AppNav.clientTabs,
        currentIndex: 2,
        onTap: (int index) =>
            AppNav.go(context, AppNav.clientTabs[index].route),
      ),
      body: const WScreen(
        title: 'الإشعارات',
        subtitle: '٢٫١١ · عميل',
        showBack: true,
        showBell: false,
        child: NotificationsScreenContent(),
      ),
    );
  }
}
