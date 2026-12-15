import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/map_picker_content.dart';

/// ٢٫٣ — اختيار الموقع على الخريطة · عميل
/// المالك: طاهر · الفرع: feature/taher/map_picker
///
/// الشاشة بتفتح مرتين من فورم الطلب: مرة لمكان التحميل ومرة للوجهة
/// (زي ما ملاحظات التصميم بتقول: التحميل أولًا ثم الوجهة).
///
/// جسم الشاشة في widgets/map_picker_content.dart: بحث فوق + خريطة توضيحية
/// بدبوس في النص + زر موقعي + كارت العنوان + زر التأكيد. الخريطة توضيحية
/// لأن المشروع مفيهوش حزمة خرائط زي ما الـ README بيحدد.
class MapPickerScreen extends StatelessWidget {
  const MapPickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'اختيار الموقع على الخريطة',
      subtitle: '٢٫٣ · عميل',
      showBack: true,
      showBell: false,
      scroll: false,
      child: MapPickerScreenContent(),
    );
  }
}
