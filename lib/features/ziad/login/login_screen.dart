import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/login_content.dart';

/// ١٫٣ — تسجيل الدخول · الكل
/// المالك: زياد · الفرع: feature/ziad/login
///
/// المكوّنات المطلوبة من التصميم:
/// - حقل موبايل
/// - حقل كلمة سر مع إظهار
/// - رابط نسيت كلمة السر
///
/// ملاحظات التصميم:
/// - طريقة دخول الكابتن (كلمة سر أو كود) محتاجة قرار.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/login_content.dart — ده ملفك إنت، غيّره براحتك.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تسجيل الدخول',
      subtitle: '١٫٣ · الكل',
      showBack: true,
      showBell: false,
      child: LoginScreenContent(),
    );
  }
}
