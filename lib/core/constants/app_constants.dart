/// ثوابت التطبيق: الاسم، الشعار، أسماء الأدوار، وأرقام ثابتة.
///
/// أي نص بيتكرر في أكتر من شاشة يتكتب هنا، عشان يتغيّر من مكان واحد.
class AppConstants {
  const AppConstants._();

  static const String appName = 'وصلة';
  static const String appNameLatin = 'Wasla';
  static const String tagline = 'وصلة.. نقل أسهل، أمان أكبر، وتكلفة أقل.';
  static const String welcomeNew = 'أهلاً بيك في وصلة';
  static const String welcomeBack = 'أهلاً بعودتك';
  static const String clientRole = 'عميل';
  static const String captainRole = 'كابتن';
  static const String currency = 'ج.م';

  /// مدة شريط التحميل في الشاشة الافتتاحية (٥ ثواني زي التصميم).
  static const int splashMillis = 5000;

  /// أقل عرض موبايل بنختبر عليه (٣٦٠ نقطة).
  static const double testWidth = 360;
}
