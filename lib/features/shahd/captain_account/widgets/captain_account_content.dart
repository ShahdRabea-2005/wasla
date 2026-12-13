import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «حساب الكابتن» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class CaptainAccountScreenContent extends StatelessWidget {
  const CaptainAccountScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'user',
      title: 'الشاشة لسه فاضية',
      body: 'حالة التوثيق · بيانات المركبة (مخفية) · تسجيل خروج',
    );
  }
}
