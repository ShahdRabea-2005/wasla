import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_trips_content.dart';

/// ٣٫٥ — رحلاتي · كابتن
/// المالك: أحمد علاء · الفرع: feature/ahmed_alaa/captain_trips
///
/// المكوّنات المطلوبة من التصميم:
/// - تبويب الجاية / السابقة
/// - كروت الرحلات
///
/// ملاحظات التصميم:
/// - رحلتين نشطتين في نفس الوقت غير محسوم.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_trips_content.dart — ده ملفك إنت، غيّره براحتك.
class MyTripsScreen extends StatelessWidget {
  const MyTripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'رحلاتي',
      subtitle: '٣٫٥ · كابتن',
      showBack: true,
      showBell: false,
      child: MyTripsScreenContent(),
    );
  }
}
