import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_account_content.dart';

/// ٣٫٩ — حساب الكابتن · كابتن
/// المالك: شهد · الفرع: feature/shahd/captain_account
///
/// المكوّنات المطلوبة من التصميم:
/// - حالة التوثيق
/// - بيانات المركبة (مخفية)
/// - تسجيل خروج
///
/// ملاحظات التصميم:
/// - البيانات الحساسة لا تظهر للعميل.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_account_content.dart — ده ملفك إنت، غيّره براحتك.
class CaptainAccountScreen extends StatelessWidget {
  const CaptainAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'حساب الكابتن',
      subtitle: '٣٫٩ · كابتن',
      showBack: true,
      showBell: false,
      child: CaptainAccountScreenContent(),
    );
  }
}
