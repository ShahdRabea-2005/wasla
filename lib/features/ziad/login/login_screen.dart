import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/login_content.dart';

/// ١٫٣ — تسجيل الدخول · الكل
/// المالك: زياد · الفرع: feature/ziad/login
///
/// المكوّنات من التصميم:
/// - تعليمات قصيرة فوق الحقول
/// - حقل موبايل + حقل كلمة سر مع زرار إظهار/إخفاء
/// - رابط «نسيت كلمة السر؟»
/// - زر «دخول» Navy بارز
/// - رابط إنشاء حساب جديد
///
/// الدخول محلي بالكامل عبر `AppRepositories.auth` (مفيش باك إند): لو فيه
/// بروفايل محفوظ على الجهاز الجلسة بتبدا والشاشة بتحوّل على الرئيسية
/// (عميل أو كابتن حسب الحساب الموجود). الجسم كله في
/// widgets/login_content.dart.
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
