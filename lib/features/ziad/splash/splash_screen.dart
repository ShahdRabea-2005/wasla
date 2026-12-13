import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'widgets/splash_content.dart';

/// ١٫١ — الشاشة الافتتاحية · الكل
/// المالك: زياد · الفرع: feature/ziad/splash
///
/// المكوّنات المطلوبة من التصميم:
/// - شعار وصلة (الشاحنة + الكلمة)
/// - خلفية Navy
///
/// ملاحظات التصميم:
/// - شريط تحميل ٥ ثواني، وبعدها اضغط للمتابعة لاختيار نوع الحساب.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/splash_content.dart — ده ملفك إنت، غيّره براحتك.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(child: Center(child: SplashContent())),
    );
  }
}
