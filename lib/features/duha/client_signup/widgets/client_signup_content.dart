import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تسجيل مستخدم» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class ClientSignupScreenContent extends StatelessWidget {
  const ClientSignupScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'user',
      title: 'الشاشة لسه فاضية',
      body: 'الاسم · الموبايل · كلمة السر',
    );
  }
}
