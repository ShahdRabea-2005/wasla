import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_signup_content.dart';

/// ١٫١٠ — تسجيل كابتن · عميل
/// المالك: ضحى · الفرع: feature/duha/captain_signup
///
/// المكوّنات المطلوبة من التصميم:
/// - قسم البيانات الأساسية + Google
/// - قسم التوثيق (إلزامي)
/// - رفع صورة اللوحة
///
/// ملاحظات التصميم:
/// - الرقم القومي ورقم الرخصة وموديل العربية وصورة اللوحة بتتراجع من الإدارة ومش بتظهر للعميل.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_signup_content.dart — ده ملفك إنت، غيّره براحتك.
class CaptainSignupScreen extends StatelessWidget {
  const CaptainSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تسجيل كابتن',
      subtitle: '١٫١٠ · عميل',
      showBack: true,
      showBell: false,
      child: CaptainSignupScreenContent(),
    );
  }
}
