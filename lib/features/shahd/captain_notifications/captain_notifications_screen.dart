import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_notifications_content.dart';

/// ٣٫٨ — إشعارات الكابتن · كابتن
/// المالك: شهد · الفرع: feature/shahd/captain_notifications
///
/// المكوّنات المطلوبة من التصميم:
/// - صفوف إشعار
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_notifications_content.dart — ده ملفك إنت، غيّره براحتك.
class CaptainNotificationsScreen extends StatelessWidget {
  const CaptainNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'إشعارات الكابتن',
      subtitle: '٣٫٨ · كابتن',
      showBack: true,
      showBell: false,
      child: CaptainNotificationsScreenContent(),
    );
  }
}
