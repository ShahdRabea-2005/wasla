import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_notifications_content.dart';

class CaptainNotificationsScreen extends StatelessWidget {
  const CaptainNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WScreen(
      title: 'الإشعارات',
      scroll: false,
      child: CaptainNotificationsContent(),
    );
  }
}
