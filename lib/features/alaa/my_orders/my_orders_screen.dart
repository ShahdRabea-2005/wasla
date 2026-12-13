import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/my_orders_content.dart';

/// ٢٫٩ — طلباتي · عميل
/// المالك: علاء · الفرع: feature/alaa/my_orders
///
/// المكوّنات المطلوبة من التصميم:
/// - تبويب الحالية / السابقة
/// - كروت الطلبات
///
/// ملاحظات التصميم:
/// - قواعد الإلغاء غير محددة.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/my_orders_content.dart — ده ملفك إنت، غيّره براحتك.
class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'طلباتي',
      subtitle: '٢٫٩ · عميل',
      showBack: true,
      showBell: false,
      child: MyOrdersScreenContent(),
    );
  }
}
