import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/account_type_content.dart';

/// ١٫٢ — اختيار نوع الحساب · الكل
/// المالك: زياد · الفرع: feature/ziad/account_type
///
/// المكوّنات المطلوبة من التصميم:
/// - بطاقتين اختيار (مستخدم / كابتن)
/// - زر أساسي
/// - رابط "عندي حساب بالفعل"
///
/// ملاحظات التصميم:
/// - الزر متعطل لحد ما يتم الاختيار.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/account_type_content.dart — ده ملفك إنت، غيّره براحتك.
class AccountTypeScreen extends StatelessWidget {
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'اختيار نوع الحساب',
      subtitle: '١٫٢ · الكل',
      showBack: false,
      showBell: false,
      child: AccountTypeScreenContent(),
    );
  }
}
