import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/account_type_content.dart';

/// ١٫٢ — اختيار نوع الحساب · الكل
/// المالك: زياد · الفرع: feature/ziad/account_type
///
/// المكوّنات من التصميم:
/// - شعار وصلة فوق + ترحيب وتعليمات قصيرة
/// - بطاقتين اختيار (مستخدم / كابتن) بحدّين واضح للمحدد
/// - زر «متابعة» متعطل لحد ما يتاختر نوع
/// - لينك «عندي حساب بالفعل» بيفتح تسجيل الدخول
///
/// الجسم كله في widgets/account_type_content.dart.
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
