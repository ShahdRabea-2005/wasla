import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تقييماتي» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class MyRatingsScreenContent extends StatelessWidget {
  const MyRatingsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'star',
      title: 'الشاشة لسه فاضية',
      body: 'المتوسط وعدد التقييمات · أكتر الوسوم · آخر التقييمات (وسوم فقط)',
    );
  }
}
