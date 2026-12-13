import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/map_picker_content.dart';

/// ٢٫٣ — اختيار الموقع على الخريطة · عميل
/// المالك: طاهر · الفرع: feature/taher/map_picker
///
/// المكوّنات المطلوبة من التصميم:
/// - خريطة
/// - دبوس
/// - بحث
/// - زر موقعي
/// - زر التأكيد
///
/// ملاحظات التصميم:
/// - التحميل أولًا ثم الوجهة. شكل الخريطة توضيحي.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/map_picker_content.dart — ده ملفك إنت، غيّره براحتك.
class MapPickerScreen extends StatelessWidget {
  const MapPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'اختيار الموقع على الخريطة',
      subtitle: '٢٫٣ · عميل',
      showBack: true,
      showBell: false,
      child: MapPickerScreenContent(),
    );
  }
}
