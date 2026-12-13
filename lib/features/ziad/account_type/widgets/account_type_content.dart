import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «اختيار نوع الحساب» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class AccountTypeScreenContent extends StatelessWidget {
  const AccountTypeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'user',
      title: 'الشاشة لسه فاضية',
      body: 'بطاقتين اختيار (مستخدم / كابتن) · زر أساسي · رابط "عندي حساب بالفعل"',
    );
  }
}
