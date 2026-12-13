import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «اختيار الموقع على الخريطة» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class MapPickerScreenContent extends StatelessWidget {
  const MapPickerScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'pin',
      title: 'الشاشة لسه فاضية',
      body: 'خريطة · دبوس · بحث · زر موقعي · زر التأكيد',
    );
  }
}
