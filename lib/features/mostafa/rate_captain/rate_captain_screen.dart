import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/rate_captain_content.dart';

/// ٢٫٨ — تقييم الكابتن · عميل
/// المالك: مصطفى · الفرع: feature/mostafa/client_screens
///
/// المكوّنات المطلوبة من التصميم:
/// - نجوم
/// - وسوم
/// - تعليق اختياري
/// - رابط الإبلاغ عن مشكلة
///
/// ملاحظات التصميم:
/// - نافذة التقييم وظهور التعليق للعامة غير محددين.
///
/// جسم الشاشة في
/// widgets/rate_captain_content.dart
class RateCaptainScreen extends StatelessWidget {
  const RateCaptainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تقييم الكابتن',
      subtitle: '٢٫٨ · عميل',
      showBack: true,
      showBell: false,
      child: RateCaptainScreenContent(),
    );
  }
}
