import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/rate_client_content.dart';

/// ٣٫٧ — تقييم العميل · كابتن
/// المالك: أحمد علاء · الفرع: feature/ahmed_alaa/rate_client
///
/// المكوّنات المطلوبة من التصميم:
/// - نجوم
/// - وسوم
/// - تعليق اختياري
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/rate_client_content.dart — ده ملفك إنت، غيّره براحتك.
class RateClientScreen extends StatelessWidget {
  const RateClientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تقييم العميل',
      subtitle: '٣٫٧ · كابتن',
      showBack: true,
      showBell: false,
      child: RateClientScreenContent(),
    );
  }
}
