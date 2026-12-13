import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/new_request_content.dart';

/// ٢٫٢ — طلب نقل جديد · عميل
/// المالك: طاهر · الفرع: feature/taher/new_request
///
/// المكوّنات المطلوبة من التصميم:
/// - اختيار نوع الطلب (حالي / آجل)
/// - اختيار المركبة
/// - مكان التحميل / الوجهة (يفتح الخريطة)
/// - اليوم (النهاردة أو تقويم للآجل) والساعة
/// - وصف العفش
///
/// ملاحظات التصميم:
/// - الطلب الحالي: التاريخ النهاردة والمستخدم يختار الساعة. المجدول: يختار اليوم ثم الساعة.
/// - أقل مدة قبل الرحلة المجدولة غير محددة.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/new_request_content.dart — ده ملفك إنت، غيّره براحتك.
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
