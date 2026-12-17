import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/submit_offer_content.dart';

/// ٣٫٢ — تقديم عرض سعر · كابتن
/// المالك: براء · الفرع: feature/baraa/captain_screens
///
/// الفورم في widgets/submit_offer_content.dart:
/// - ملخص الطلب المختار من الرئيسية (من OfferDraft المشتركة)
/// - حقل «سعرك للرحلة» (رقم صحيح أكبر من صفر بالجنيه)
/// - ملاحظة اختيارية للعميل
/// - زر «مراجعة العرض» بيفتح شاشة التأكيد ٣٫٣ من غير أي حفظ
///
/// لو رجع المستخدم من التأكيد بـ«تعديل» بيلاقي سعره وملاحظته زي ما هم،
/// لأن القيم محفوظة في المسودة المشتركة مش في الشاشة نفسها.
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
