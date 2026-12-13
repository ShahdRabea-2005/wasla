import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_home_content.dart';

/// ٣٫١ — الرئيسية · كابتن
/// المالك: براء · الفرع: feature/baraa/captain_home
///
/// المكوّنات المطلوبة من التصميم:
/// - مفتاح متاح الآن
/// - كارت الرحلة المتفق عليها
/// - كروت الطلبات (حالي / مجدول)
/// - بانر قيد المراجعة
///
/// ملاحظات التصميم:
/// - في المراجعة: الطلبات مقفولة (معتمد في موكاب الرئيسية).
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_home_content.dart — ده ملفك إنت، غيّره براحتك.
class CaptainHomeScreen extends StatelessWidget {
  const CaptainHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'الرئيسية',
      subtitle: '٣٫١ · كابتن',
      showBack: true,
      showBell: false,
      child: CaptainHomeScreenContent(),
    );
  }
}
