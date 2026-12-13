import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «تعديل البيانات» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class EditProfileScreenContent extends StatelessWidget {
  const EditProfileScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'edit',
      title: 'الشاشة لسه فاضية',
      body: 'الاسم · الموبايل · العنوان · الإيميل',
    );
  }
}
