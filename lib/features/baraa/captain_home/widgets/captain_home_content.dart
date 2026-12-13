import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «الرئيسية» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class CaptainHomeScreenContent extends StatelessWidget {
  const CaptainHomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'home',
      title: 'الشاشة لسه فاضية',
      body: 'مفتاح متاح الآن · كارت الرحلة المتفق عليها · كروت الطلبات (حالي / مجدول) · بانر قيد المراجعة',
    );
  }
}
