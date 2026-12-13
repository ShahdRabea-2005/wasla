import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/my_ratings_content.dart';

/// ٢٫١٤ — تقييماتي · عميل
/// المالك: بسنت · الفرع: feature/basant/my_ratings
///
/// المكوّنات المطلوبة من التصميم:
/// - المتوسط وعدد التقييمات
/// - أكتر الوسوم
/// - آخر التقييمات (وسوم فقط)
///
/// ملاحظات التصميم:
/// - ظهور التعليقات النصية قرار مفتوح.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/my_ratings_content.dart — ده ملفك إنت، غيّره براحتك.
class MyRatingsScreen extends StatelessWidget {
  const MyRatingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تقييماتي',
      subtitle: '٢٫١٤ · عميل',
      showBack: true,
      showBell: false,
      child: MyRatingsScreenContent(),
    );
  }
}
