/// المقاسات والتنظيم من تبويب «دليل التصميم» وتبويب «الأيقونات والمقاسات».
///
/// قاعدة: أي رقم ارتفاع أو نصف قطر ييجي من هنا.
class AppSizes {
  const AppSizes._();

  /// عرض الشاشة المرجعي في التصميم.
  static const double screenWidth = 390;
  static const double screenHeight = 844;

  /// هامش المحتوى الجانبي.
  static const double pagePadding = 18;

  /// الشريط السفلي: ارتفاع ٦٤، مسافة ١٢ من الحواف، نصف قطر ٢٢.
  static const double navHeight = 64;
  static const double navInset = 12;
  static const double navRadius = 22;
  static const double navActiveRadius = 16;
  static const double navIconSize = 22;

  /// الأزرار.
  static const double buttonHero = 54;
  static const double buttonPrimary = 52;
  static const double buttonSecondary = 46;
  static const double buttonSmall = 42;
  static const double buttonTiny = 40;
  static const double buttonInCard = 38;

  /// الحقول: ارتفاع ٥٢، نصف قطر ١٤، حد ١٫٥.
  static const double fieldHeight = 52;
  static const double fieldRadius = 14;
  static const double fieldBorder = 1.5;
  static const double fieldFocusHalo = 4;

  /// الكروت: نصف قطر ١٨-٢٠، حد ١، حشو ١٢ × ١٤.
  static const double cardRadius = 18;
  static const double cardRadiusLarge = 20;
  static const double cardPaddingV = 12;
  static const double cardPaddingH = 14;

  /// الأوراق السفلية.
  static const double sheetRadius = 28;
  static const double sheetHandleWidth = 44;
  static const double sheetHandleHeight = 5;

  /// أهداف اللمس لا تقل عن ٤٤ × ٤٤.
  static const double minTouch = 44;

  /// الأيقونات: شبكة ٢٤، خط ١٫٧٥.
  static const double iconGrid = 24;
  static const double iconStroke = 1.75;

  /// نصف القطر المستخدم في التصميم.
  static const double r12 = 12;
  static const double r13 = 13;
  static const double r14 = 14;
  static const double r16 = 16;
  static const double r18 = 18;
  static const double r20 = 20;
  static const double r22 = 22;
  static const double r26 = 26;
  static const double r28 = 28;
  static const double r36 = 36;
  static const double pill = 99;

  static double? get buttonHeight => null;
}
