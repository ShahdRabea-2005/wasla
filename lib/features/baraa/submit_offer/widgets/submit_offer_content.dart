import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تقديم عرض سعر» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class SubmitOfferScreenContent extends StatelessWidget {
  const SubmitOfferScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'cash',
      title: 'الشاشة لسه فاضية',
      body: 'ملخص الطلب · حقل السعر بالجنيه · ملاحظة اختيارية · ورقة التأكيد',
    );
  }
}
