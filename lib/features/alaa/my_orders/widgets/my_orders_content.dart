import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «طلباتي» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class MyOrdersScreenContent extends StatelessWidget {
  const MyOrdersScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'list',
      title: 'الشاشة لسه فاضية',
      body: 'تبويب الحالية / السابقة · كروت الطلبات',
    );
  }
}
