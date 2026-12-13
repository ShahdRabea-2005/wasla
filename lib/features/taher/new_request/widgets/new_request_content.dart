import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «طلب نقل جديد» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class NewRequestScreenContent extends StatelessWidget {
  const NewRequestScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'plus',
      title: 'الشاشة لسه فاضية',
      body: 'اختيار نوع الطلب (حالي / آجل) · اختيار المركبة · مكان التحميل / الوجهة (يفتح الخريطة) · اليوم (النهاردة أو تقويم للآجل) والساعة · وصف العفش',
    );
  }
}
