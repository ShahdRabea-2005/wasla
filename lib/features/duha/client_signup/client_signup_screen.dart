import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/client_signup_content.dart';

/// ١٫٨ — تسجيل مستخدم · عميل
/// المالك: ضحى · الفرع: feature/duha/client_signup
///
/// المكوّنات المطلوبة من التصميم:
/// - الاسم
/// - الموبايل
/// - كلمة السر
///
/// ملاحظات التصميم:
/// - هل فيه OTP عند تسجيل العميل؟ محتاج قرار.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/client_signup_content.dart — ده ملفك إنت، غيّره براحتك.
class ClientSignupScreen extends StatelessWidget {
  const ClientSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تسجيل مستخدم',
      subtitle: '١٫٨ · عميل',
      showBack: true,
      showBell: false,
      child: ClientSignupScreenContent(),
    );
  }
}
