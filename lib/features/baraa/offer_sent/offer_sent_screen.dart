import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/offer_sent_content.dart';

/// ٣٫٣ — تأكيد إرسال العرض · كابتن
/// المالك: براء · الفرع: feature/baraa/offer_sent
///
/// المكوّنات المطلوبة من التصميم:
/// - ورقة تأكيد
/// - السعر والملاحظة
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/offer_sent_content.dart — ده ملفك إنت، غيّره براحتك.
class OfferSentScreen extends StatelessWidget {
  const OfferSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تأكيد إرسال العرض',
      subtitle: '٣٫٣ · كابتن',
      showBack: true,
      showBell: false,
      child: OfferSentScreenContent(),
    );
  }
}
