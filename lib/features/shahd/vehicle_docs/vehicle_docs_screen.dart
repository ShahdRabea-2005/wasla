import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/vehicle_docs_content.dart';

/// ٣٫١٠ — بيانات العربية والتوثيق · كابتن
/// المالك: شهد · الفرع: feature/shahd/vehicle_docs
///
/// المكوّنات المطلوبة من التصميم:
/// - موديل المركبة
/// - الرقم القومي (مخفي)
/// - استبدال صورة اللوحة
/// - بانر: التعديل يرجع للإدارة
///
/// ملاحظات التصميم:
/// - الرقم القومي ورقم الرخصة مش بيظهروا بالكامل.
///
/// الشاشة دلوقتي placeholder: هيدر + حالة فاضية. جسمها في
/// widgets/vehicle_docs_content.dart — ده ملفك إنت، غيّره براحتك.
class VehicleDocsScreen extends StatelessWidget {
  const VehicleDocsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'بيانات العربية والتوثيق',
      subtitle: '٣٫١٠ · كابتن',
      showBack: true,
      showBell: false,
      child: VehicleDocsScreenContent(),
    );
  }
}
