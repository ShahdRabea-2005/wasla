import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/hour_picker_content.dart';

/// ٢٫٤ — اختيار الساعة · عميل
/// المالك: طاهر · الفرع: feature/taher/hour_picker
///
/// المكوّنات المطلوبة من التصميم:
/// - ورقة سفلية
/// - عقارب الساعة
/// - ص / م
///
/// ملاحظات التصميم:
/// - ألوان الاختيار Navy و Sky حسب هوية التطبيق.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/hour_picker_content.dart — ده ملفك إنت، غيّره براحتك.
class TimePickerScreen extends StatelessWidget {
  const TimePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'اختيار الساعة',
      subtitle: '٢٫٤ · عميل',
      showBack: true,
      showBell: false,
      child: TimePickerScreenContent(),
    );
  }
}
