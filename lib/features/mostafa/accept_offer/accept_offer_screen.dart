import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/accept_offer_content.dart';

/// ٢٫٦ — تأكيد قبول العرض · عميل
/// المالك: مصطفى · الفرع: feature/mostafa/client_screens
///
/// المكوّنات المطلوبة من التصميم:
/// - ورقة تأكيد
/// - ملخص الكابتن والسعر
///
/// جسم الشاشة في
/// widgets/accept_offer_content.dart
class AcceptOfferScreen extends StatelessWidget {
  const AcceptOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تأكيد قبول العرض',
      subtitle: '٢٫٦ · عميل',
      showBack: true,
      showBell: false,
      child: AcceptOfferScreenContent(),
    );
  }
}
