import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/new_request_content.dart';

/// ٢٫٢ — طلب نقل جديد · عميل
/// المالك: طاهر · الفرع: feature/taher/new_request
///
/// الفورم الكامل في widgets/new_request_content.dart:
/// - اختيار نوع الطلب (حالي / آجل)
/// - اختيار المركبة
/// - مكان التحميل / الوجهة (بيفتحوا شاشة الخريطة)
/// - اليوم (النهاردة أو تقويم للآجل) والساعة (بتفتح شاشة اختيار الساعة)
/// - وصف العفش
/// - زر «ابحث عن الطلب» بيخزّن الطلب ويفتح عروض الكباتن
class NewRequestScreen extends StatelessWidget {
  const NewRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'طلب نقل جديد',
      subtitle: '٢٫٢ · عميل',
      showBack: true,
      showBell: false,
      child: NewRequestScreenContent(),
    );
  }
}
