import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «رحلاتي» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class MyTripsScreenContent extends StatelessWidget {
  const MyTripsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'truck',
      title: 'الشاشة لسه فاضية',
      body: 'تبويب الجاية / السابقة · كروت الرحلات',
    );
  }
}
