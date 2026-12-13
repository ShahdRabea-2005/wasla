import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/client_home_content.dart';

/// ٢٫١ — الرئيسية · عميل
/// المالك: ضحى · الفرع: feature/duha/client_home
///
/// المكوّنات المطلوبة من التصميم:
/// - هيرو Navy بزر "اطلب نقل"
/// - كروت: طلباتي الحالية + سجل الطلبات
/// - بطاقة الطلب النشط
/// - شريط تنقل سفلي
///
/// ملاحظات التصميم:
/// - مفيش عناوين محفوظة (متشالة بقرارك).
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/client_home_content.dart — ده ملفك إنت، غيّره براحتك.
class ClientHomeScreen extends StatelessWidget {
  const ClientHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'الرئيسية',
      subtitle: '٢٫١ · عميل',
      showBack: true,
      showBell: false,
      child: ClientHomeScreenContent(),
    );
  }
}
