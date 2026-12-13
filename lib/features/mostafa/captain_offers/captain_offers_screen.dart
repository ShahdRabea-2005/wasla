import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_offers_content.dart';

/// ٢٫٥ — عروض الكباتن · عميل
/// المالك: مصطفى · الفرع: feature/mostafa/captain_offers
///
/// المكوّنات المطلوبة من التصميم:
/// - كارت عرض
/// - وسم "الأقرب لمكان التحميل"
/// - زمن الوصول (للطلب الحالي فقط)
/// - زر قبول العرض
///
/// ملاحظات التصميم:
/// - رفض عرض أو مدة بقاء الطلب مفتوحًا غير محدد.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/captain_offers_content.dart — ده ملفك إنت، غيّره براحتك.
class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'عروض الكباتن',
      subtitle: '٢٫٥ · عميل',
      showBack: true,
      showBell: false,
      child: OffersScreenContent(),
    );
  }
}
