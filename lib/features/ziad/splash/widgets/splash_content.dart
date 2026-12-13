import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم الشاشة الافتتاحية — placeholder.
class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'truck',
      title: 'الشاشة الافتتاحية',
      body: 'هنا الشعار وشريط التحميل. (شعار وصلة (الشاحنة + الكلمة) · خلفية Navy)',
    );
  }
}
