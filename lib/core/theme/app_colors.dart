import 'package:flutter/material.dart';

/// ألوان هوية وصلة — منقولة حرفيًا من تبويب «دليل التصميم» في ملف التصميم.
///
/// قاعدة: أي لون في التطبيق لازم ييجي من هنا. ممنوع كتابة كود لون في أي شاشة.
class AppColors {
  const AppColors._();

  /// الأساس: الخلفيات الغامقة، النصوص، الزر الأساسي، الشريط.
  static const Color navy = Color(0xFF142B4A);

  /// العنصر النشط، زر الإجراء، خط التقدم، المؤشرات.
  static const Color sky = Color(0xFF36B7E9);

  /// الكروت والحقول.
  static const Color white = Color(0xFFFFFFFF);

  /// خلفية الشاشات.
  static const Color canvas = Color(0xFFEEF3FA);

  /// اختيار نشط، إشعار غير مقروء، أيقونة داخل بلاطة.
  static const Color sky100 = Color(0xFFE3F5FC);

  /// نص ثانوي غامق.
  static const Color navy700 = Color(0xFF2B4768);

  /// نص مساعد، أيقونات غير نشطة.
  static const Color muted = Color(0xFF52627A);

  /// حدود الكروت والحقول.
  static const Color border = Color(0xFFD5DDE8);

  /// تم، متاح، تحقق.
  static const Color success = Color(0xFF12805C);

  /// خطأ، عدّاد إشعارات.
  static const Color error = Color(0xFFC0392B);

  /// خلفية حالة نجاح.
  static const Color successBg = Color(0xFFE7F5EF);

  /// خلفية بانر «قيد المراجعة».
  static const Color warnBg = Color(0xFFFFF6DC);

  /// حد بانر «قيد المراجعة».
  static const Color warnBorder = Color(0xFFF1D98B);

  /// نص الحقل الفارغ (placeholder).
  static const Color hint = Color(0xFF7A889C);

  /// مفتاح مغلق، نجمة فارغة.
  static const Color disabled = Color(0xFFC5CEDB);

  /// خلفية الزر المتعطل.
  static const Color disabledBg = Color(0xFFE3E8EF);

  /// خطوط فاصلة داخل القوائم.
  static const Color hair = Color(0xFFEEF1F6);

  /// تدرّج رمادي فاتح للفواصل الكبيرة.
  static const Color sand = Color(0xFFE6ECF4);
}
