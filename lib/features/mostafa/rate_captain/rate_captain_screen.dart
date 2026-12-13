import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/rate_captain_content.dart';

/// ٢٫٨ — تقييم الكابتن · عميل
/// المالك: مصطفى · الفرع: feature/mostafa/rate_captain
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
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/rate_captain_content.dart — ده ملفك إنت، غيّره براحتك.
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
