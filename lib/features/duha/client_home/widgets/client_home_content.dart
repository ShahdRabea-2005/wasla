import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «الرئيسية» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class ClientHomeScreenContent extends StatelessWidget {
  const ClientHomeScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'home',
      title: 'الشاشة لسه فاضية',
      body: 'هيرو Navy بزر "اطلب نقل" · كروت: طلباتي الحالية + سجل الطلبات · بطاقة الطلب النشط · شريط تنقل سفلي',
    );
  }
}
