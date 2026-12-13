import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «مركز الإشعارات» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class NotificationsScreenContent extends StatelessWidget {
  const NotificationsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'bell',
      title: 'الشاشة لسه فاضية',
      body: 'صفوف إشعار · نقطة غير مقروء',
    );
  }
}
