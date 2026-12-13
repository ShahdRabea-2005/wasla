import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «عروض الكباتن» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class OffersScreenContent extends StatelessWidget {
  const OffersScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'cash',
      title: 'الشاشة لسه فاضية',
      body: 'كارت عرض · وسم "الأقرب لمكان التحميل" · زمن الوصول (للطلب الحالي فقط) · زر قبول العرض',
    );
  }
}
