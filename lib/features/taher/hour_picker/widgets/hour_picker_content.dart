import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «اختيار الساعة» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class TimePickerScreenContent extends StatelessWidget {
  const TimePickerScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'clock',
      title: 'الشاشة لسه فاضية',
      body: 'ورقة سفلية · عقارب الساعة · ص / م',
    );
  }
}
