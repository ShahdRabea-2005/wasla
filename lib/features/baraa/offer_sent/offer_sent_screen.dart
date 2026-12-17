import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/offer_sent_content.dart';

/// ٣٫٣ — تأكيد إرسال العرض · كابتن
/// المالك: براء · الفرع: feature/baraa/captain_screens
///
/// المحتوى في widgets/offer_sent_content.dart:
/// - ملخص العرض زي ما المستخدم كتبه بالظبط (من OfferDraft المشتركة)
/// - زر «تعديل» بيرجّع لشاشة التقديم والقيم محفوظة
/// - زر «إرسال» هو نقطة الحفظ الوحيدة: بيسيب المسودة ويخزّن العرض عن
///   طريق `AppRepositories.offers.add` وبعدها بيرجع لـ«عروضي»
///
/// مفيش حفظ عند فتح الشاشة ولا عند «مراجعة العرض» — الحفظ بيحصل من
/// زر «إرسال» هنا بس، والزر بيتقفل أثناء الحفظ عشان مفيش عرضين.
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
