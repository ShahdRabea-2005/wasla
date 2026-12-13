import 'package:flutter/material.dart';

import 'app_colors.dart';

/// مقاسات الخط من تبويب «دليل التصميم»: Cairo أوزان ٤٠٠ و٦٠٠ و٧٠٠ و٨٠٠.
///
/// قاعدة: أي TextStyle في الشاشات ييجي من هنا أو من textTheme، ممنوع مقاس عشوائي.
class AppText {
  const AppText._();

  static const String fontFamily = 'Cairo';

  /// ٣٤ / ٨٠٠ — سعر العرض في حقل السعر.
  static const TextStyle price = TextStyle(
    fontFamily: fontFamily,
    fontSize: 34,
    fontWeight: FontWeight.w800,
    color: AppColors.navy,
    height: 1.15,
  );

  /// ٢٤ / ٨٠٠ — رقم السعر في ورقة التأكيد.
  static const TextStyle sheetPrice = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.navy,
    height: 1.2,
  );

  /// ٢٢ / ٨٠٠ — عنوان الهيرو.
  static const TextStyle hero = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.navy,
    height: 1.3,
  );

  /// ٢٠ / ٨٠٠ — عنوان الشاشة.
  static const TextStyle screenTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.navy,
    height: 1.3,
  );

  /// ١٦ / ٨٠٠ — عنوان قسم.
  static const TextStyle section = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: AppColors.navy,
    height: 1.35,
  );

  /// ١٦ / ٧٠٠ — نص الزر.
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    height: 1.2,
  );

  /// ١٥ / ٦٠٠ — نص الحقل.
  static const TextStyle field = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.navy,
    height: 1.3,
  );

  /// ١٤ / ٦٠٠-٧٠٠ — نص الصف والقائمة.
  static const TextStyle row = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.navy,
    height: 1.4,
  );

  /// ١٤ / ٦٠٠ — نص الصف العادي (بدون تشديد).
  static const TextStyle rowSoft = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.navy700,
    height: 1.4,
  );

  /// ١٣ / ٤٠٠ — نص الجسم.
  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
    height: 1.6,
  );

  /// ١٣ / ٧٠٠ — تسمية صغيرة.
  static const TextStyle label = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.navy,
    height: 1.3,
  );

  /// ١٢ / ٦٠٠-٧٠٠ — الوسوم والبيانات الثانوية.
  static const TextStyle tag = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.navy700,
    height: 1.3,
  );

  /// ١١ / ٤٠٠ — تلميحات صغيرة.
  static const TextStyle hint = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.hint,
    height: 1.3,
  );
}
