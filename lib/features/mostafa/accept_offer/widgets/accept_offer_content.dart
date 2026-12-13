import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تأكيد قبول العرض» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class AcceptOfferScreenContent extends StatelessWidget {
  const AcceptOfferScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'check',
      title: 'الشاشة لسه فاضية',
      body: 'ورقة تأكيد · ملخص الكابتن والسعر',
    );
  }
}
