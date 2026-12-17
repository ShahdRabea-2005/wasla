import 'package:flutter/material.dart';

import '../../../data/models/offer.dart';
import '../../../data/models/transport_request.dart';

/// مسودة العرض بتتقاسم بين شاشات براء التلاتة (الرئيسية ← تقديم عرض ← تأكيد).
///
/// دي حالة محلية جوه فولدر براء بس (مش من `lib/data/`): الرئيسية بتكتب
/// الطلب المختار، وتقديم العرض بتكمّل السعر والملاحظة، والتأكيد بيعرض
/// المسودة كلها وبعدين بيتخزن العرض الحقيقي عن طريق
/// `AppRepositories.offers.add` زي ما الـ README بيحدد.
///
/// نفس أسلوب `RequestDraft` بتاع طاهر: بتستمع للتغييرات عشان شاشة تقديم
/// العرض تعرض القيم اللي رجعت من شاشة التأكيد بعد «تعديل»، بنفس نمط
/// `setState` اللي المشروع ماشي عليه (بدون Cubit أو Provider أو GetX).
class OfferDraft extends ChangeNotifier {
  OfferDraft._();

  /// نقطة واحدة توصل منها الشاشات التلاتة لنفس المسودة.
  static final OfferDraft instance = OfferDraft._();

  /// الطلب اللي الكابتن اختار يقدّم عليه عرض.
  TransportRequest? request;

  /// السعر المكتوب (جنيه). بيفضل محفوظ لو رجع من التأكيد بـ«تعديل».
  String priceText = '';

  /// الملاحظة الاختيارية للعميل.
  String noteText = '';

  /// هل في طلب مختار من الرئيسية.
  bool get hasRequest => request != null;

  /// السعر صالح: رقم صحيح أكبر من صفر.
  int? get priceOrNull {
    // الكيبورد العربي بيكتب أرقام عربية-هندية (٤٢٠) وint.tryParse مش
    // بيفهمها، فبنحولها لأرقام لاتينية الأول بنفس خريطة أرقام العرض.
    final String normalized = priceText.trim().replaceAllMapped(
          RegExp(r'[٠-٩]'),
          (Match match) => '٠١٢٣٤٥٦٧٨٩'.indexOf(match.group(0)!).toString(),
        );
    final int? value = int.tryParse(normalized);
    if (value == null || value <= 0) return null;
    return value;
  }

  /// الملاحظة بعد التنظيف: null لو فاضية (مفيش سطر ملاحظة في التأكيد).
  String? get noteOrNull {
    final String trimmed = noteText.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// المسودة كاملة وقابلة للمراجعة: طلب محدد + سعر صالح.
  bool get isReviewable => hasRequest && priceOrNull != null;

  /// بيرجّع المسودة لحالة البداية. بيتنادى من الرئيسية عند اختيار طلب جديد،
  /// عشان سعر الطلب السابق ما يفضلش معلّق للطلب الجديد.
  void clear() {
    request = null;
    priceText = '';
    noteText = '';
    notifyListeners();
  }

  /// اختيار طلب جديد للعرض: بيمسح أي مدخلات قديمة ويبدأ مسودة نضيفة.
  void setRequest(TransportRequest value) {
    request = value;
    priceText = '';
    noteText = '';
    notifyListeners();
  }

  /// الكتابة في حقل السعر بتحصل مع كل ضغطة، فمنغيرش بناء الشاشة عشان
  /// المؤشر ميتحركش من مكانه.
  void setPrice(String value) {
    priceText = value;
  }

  /// نفس فكرة setPrice: الكتابة في الملاحظة مش بتبني الشاشة.
  void setNote(String value) {
    noteText = value;
  }

  /// بناء العرض النهائي بعد ما المستخدم يدمس «إرسال» في شاشة التأكيد.
  /// بيرجع null لو المسودة مش كاملة (مفيش طلب أو السعر مش صالح).
  Offer? toOffer({
    required String captainId,
    required String captainName,
    required double captainRating,
    required double distanceKm,
    required int etaMinutes,
  }) {
    final TransportRequest? selected = request;
    final int? price = priceOrNull;
    if (selected == null || price == null) return null;
    return Offer(
      id: 'o${DateTime.now().millisecondsSinceEpoch}',
      requestId: selected.id,
      captainId: captainId,
      captainName: captainName,
      captainRating: captainRating,
      price: price,
      distanceKm: distanceKm,
      etaMinutes: etaMinutes,
      note: noteOrNull,
      status: OfferStatus.pending,
    );
  }
}
