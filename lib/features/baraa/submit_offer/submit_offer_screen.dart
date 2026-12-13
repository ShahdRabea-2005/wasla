import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/submit_offer_content.dart';

/// ٣٫٢ — تقديم عرض سعر · كابتن
/// المالك: براء · الفرع: feature/baraa/submit_offer
///
/// المكوّنات المطلوبة من التصميم:
/// - ملخص الطلب
/// - حقل السعر بالجنيه
/// - ملاحظة اختيارية
/// - ورقة التأكيد
///
/// ملاحظات التصميم:
/// - تعديل العرض أو سحبه أو انتهاؤه غير محدد. العمولة غير محددة.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/submit_offer_content.dart — ده ملفك إنت، غيّره براحتك.
class SubmitOfferScreen extends StatelessWidget {
  const SubmitOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تقديم عرض سعر',
      subtitle: '٣٫٢ · كابتن',
      showBack: true,
      showBell: false,
      child: SubmitOfferScreenContent(),
    );
  }
}
