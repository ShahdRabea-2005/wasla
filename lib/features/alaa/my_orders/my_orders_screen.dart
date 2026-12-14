import 'package:flutter/material.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/w_screen.dart';
import '../widgets/client_bottom_nav.dart';
import 'widgets/my_orders_content.dart';

/// ٢٫٩ — طلباتي · عميل
/// المالك: علاء · الفرع: feature/alaa/client_screens
///
/// المكوّنات من التصميم:
/// - تبويب الحالية / السابقة + كروت الطلبات (في widgets/my_orders_content.dart)
/// - زر طلب نقل جديد بيفتح /client/request
/// - شريط التنقل السفلي بتاع العميل
///
/// ملاحظة: `WScreen` عنده باراميتر bottomNav بس مش بيرسمه حاليًا، فعشان مفيش
/// تعديل في `lib/core/`، الشريط بيتحط هنا بـ Scaffold خارجي. والشريط نفسه
/// `ClientBottomNav` (نسخة محلية بـ maxLines:1 عشان تمانع عرض ٣٦٠ مع خط
/// الاختبار) — أول ما `WBottomNav` يتصلح في core نرجعله.
class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      bottomNavigationBar: ClientBottomNav(
        items: AppNav.clientTabs,
        currentIndex: 1,
        onTap: (int index) =>
            AppNav.go(context, AppNav.clientTabs[index].route),
      ),
      body: const WScreen(
        title: 'طلباتي',
        subtitle: '٢٫٩ · عميل',
        showBack: true,
        showBell: false,
        child: MyOrdersScreenContent(),
      ),
    );
  }
}
