import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تسجيل كابتن» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class CaptainSignupScreenContent extends StatelessWidget {
  const CaptainSignupScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'truck',
      title: 'الشاشة لسه فاضية',
      body: 'قسم البيانات الأساسية + Google · قسم التوثيق (إلزامي) · رفع صورة اللوحة',
    );
  }
}
