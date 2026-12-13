import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تأكيد إرسال العرض» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class OfferSentScreenContent extends StatelessWidget {
  const OfferSentScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'check',
      title: 'الشاشة لسه فاضية',
      body: 'ورقة تأكيد · السعر والملاحظة',
    );
  }
}
