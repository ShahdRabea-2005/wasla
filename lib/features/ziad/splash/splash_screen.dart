import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import 'widgets/splash_content.dart';

/// ١٫١ — الشاشة الافتتاحية · الكل
/// المالك: زياد · الفرع: feature/ziad/splash
///
/// خلفية Navy بملء الشاشة. الشريط بيعدّي ٥ ثواني وبعدها «اضغط للمتابعة»
/// بيفتح اختيار نوع الحساب — التنقل كله في widgets/splash_content.dart.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(child: SplashContent()),
    );
  }
}
