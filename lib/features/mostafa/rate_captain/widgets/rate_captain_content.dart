import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تقييم الكابتن» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class RateCaptainScreenContent extends StatelessWidget {
  const RateCaptainScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'star',
      title: 'الشاشة لسه فاضية',
      body: 'نجوم · وسوم · تعليق اختياري · رابط الإبلاغ عن مشكلة',
    );
  }
}
