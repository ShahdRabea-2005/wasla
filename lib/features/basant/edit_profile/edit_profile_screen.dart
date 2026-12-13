import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/edit_profile_content.dart';

/// ٢٫١٣ — تعديل البيانات · عميل
/// المالك: بسنت · الفرع: feature/basant/edit_profile
///
/// المكوّنات المطلوبة من التصميم:
/// - الاسم
/// - الموبايل
/// - العنوان
/// - الإيميل
///
/// ملاحظات التصميم:
/// - تغيير الموبايل بكود تحقق؟ قرار مفتوح.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/edit_profile_content.dart — ده ملفك إنت، غيّره براحتك.
class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'تعديل البيانات',
      subtitle: '٢٫١٣ · عميل',
      showBack: true,
      showBell: false,
      child: EditProfileScreenContent(),
    );
  }
}
