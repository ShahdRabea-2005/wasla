import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «بيانات العربية والتوثيق» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class VehicleDocsScreenContent extends StatelessWidget {
  const VehicleDocsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'id',
      title: 'الشاشة لسه فاضية',
      body: 'موديل المركبة · الرقم القومي (مخفي) · استبدال صورة اللوحة · بانر: التعديل يرجع للإدارة',
    );
  }
}
