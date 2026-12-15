import 'package:flutter/material.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/w_screen.dart';
import '../widgets/client_bottom_nav.dart';
import 'widgets/account_content.dart';

/// ٢٫١٢ — حسابي · عميل
/// المالك: علاء · الفرع: feature/alaa/client_screens
///
/// المكوّنات من التصميم:
/// - بطاقة الاسم والتقييم (في widgets/account_content.dart)
/// - صفوف تعديل البيانات وتقييماتي — شاشات بسنت، بيتفتحوا بالـ routes الموجودة
/// - تسجيل خروج بيفتح شاشة تأكيد الخروج بتاعة بسنت
/// - شريط التنقل السفلي بتاع العميل
///
/// ملاحظة: `WScreen` عنده باراميتر bottomNav بس مش بيرسمه حاليًا، فعشان مفيش
/// تعديل في `lib/core/`، الشريط بيتحط هنا بـ Scaffold خارجي. والشريط نفسه
/// `ClientBottomNav` (نسخة محلية بـ maxLines:1 عشان تمانع عرض ٣٦٠ مع خط
/// الاختبار) — أول ما `WBottomNav` يتصلح في core نرجعله.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      bottomNavigationBar: ClientBottomNav(
        items: AppNav.clientTabs,
        currentIndex: 3,
        onTap: (int index) =>
            AppNav.go(context, AppNav.clientTabs[index].route),
      ),
      body: const WScreen(
        title: 'حسابي',
        subtitle: '٢٫١٢ · عميل',
        showBack: true,
        showBell: false,
        child: AccountScreenContent(),
      ),
    );
  }
}
