import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_my_offers_content.dart';

/// ٣٫٤ — عروضي · كابتن
/// المالك: أحمد علاء · الفرع: feature/ahmed_alaa/captain_my_offers
///
/// المكوّنات المطلوبة من التصميم:
/// - تبويبات الحالة
/// - كارت العرض
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_my_offers_content.dart — ده ملفك إنت، غيّره براحتك.
class MyOffersScreen extends StatelessWidget {
  const MyOffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'عروضي',
      subtitle: '٣٫٤ · كابتن',
      showBack: true,
      showBell: false,
      child: MyOffersScreenContent(),
    );
  }
}
