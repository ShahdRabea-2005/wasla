import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/notifications_content.dart';

/// ٢٫١١ — مركز الإشعارات · عميل
/// المالك: علاء · الفرع: feature/alaa/notifications
///
/// المكوّنات المطلوبة من التصميم:
/// - صفوف إشعار
/// - نقطة غير مقروء
///
/// ملاحظات التصميم:
/// - مدة الاحتفاظ وإعدادات الإشعارات غير محددة.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/notifications_content.dart — ده ملفك إنت، غيّره براحتك.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'مركز الإشعارات',
      subtitle: '٢٫١١ · عميل',
      showBack: true,
      showBell: false,
      child: NotificationsScreenContent(),
    );
  }
}
