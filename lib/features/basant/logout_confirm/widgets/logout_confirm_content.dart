import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تأكيد تسجيل الخروج» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class LogoutScreenContent extends StatelessWidget {
  const LogoutScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'logout',
      title: 'الشاشة لسه فاضية',
      body: 'ورقة تأكيد',
    );
  }
}
