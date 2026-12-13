import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تسجيل الدخول» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class LoginScreenContent extends StatelessWidget {
  const LoginScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'lock',
      title: 'الشاشة لسه فاضية',
      body: 'حقل موبايل · حقل كلمة سر مع إظهار · رابط نسيت كلمة السر',
    );
  }
}
