import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/account_content.dart';

/// ٢٫١٢ — حسابي · عميل
/// المالك: علاء · الفرع: feature/alaa/account
///
/// المكوّنات المطلوبة من التصميم:
/// - بطاقة الاسم والتقييم
/// - قائمة: تعديل البيانات، تقييماتي، كلمة السر، المساعدة
/// - تسجيل خروج بتأكيد
///
/// ملاحظات التصميم:
/// - تغيير رقم الموبايل (هل يحتاج تحقق) غير محدد.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/account_content.dart — ده ملفك إنت، غيّره براحتك.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'حسابي',
      subtitle: '٢٫١٢ · عميل',
      showBack: true,
      showBell: false,
      child: AccountScreenContent(),
    );
  }
}
