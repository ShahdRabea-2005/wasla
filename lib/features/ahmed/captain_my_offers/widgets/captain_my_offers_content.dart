import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «عروضي» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class MyOffersScreenContent extends StatelessWidget {
  const MyOffersScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'list',
      title: 'الشاشة لسه فاضية',
      body: 'تبويبات الحالة · كارت العرض',
    );
  }
}
