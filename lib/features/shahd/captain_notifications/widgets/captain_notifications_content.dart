import 'package:flutter/material.dart';

import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «إشعارات الكابتن» — placeholder.
/// امسح الـ WEmptyState وحط واجهتك هنا.
class CaptainNotificationsScreenContent extends StatelessWidget {
  const CaptainNotificationsScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const WEmptyState(
      icon: 'bell',
      title: 'الشاشة لسه فاضية',
      body: 'صفوف إشعار',
    );
  }
}
