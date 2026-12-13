import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/logout_confirm_content.dart';

/// ٢٫١٧ — تأكيد تسجيل الخروج · عميل
/// المالك: بسنت · الفرع: feature/basant/logout_confirm
///
/// المكوّنات المطلوبة من التصميم:
/// - ورقة تأكيد
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/logout_confirm_content.dart — ده ملفك إنت، غيّره براحتك.
class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تأكيد تسجيل الخروج',
      subtitle: '٢٫١٧ · عميل',
      showBack: true,
      showBell: false,
      child: LogoutScreenContent(),
    );
  }
}
