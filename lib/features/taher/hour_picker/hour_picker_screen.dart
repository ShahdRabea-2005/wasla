import 'package:flutter/material.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import 'widgets/hour_picker_content.dart';

/// ٢٫٤ — اختيار الساعة · عميل
/// المالك: طاهر · الفرع: feature/taher/hour_picker
///
/// زي الصفحة ٤ في ملف التصميم: ورقة سفلية فوق الشاشة اللي قبلها — شاشة
/// معتمة (scrim) وأسفلها الورقة بعقارب الساعة والدقائق واختيار ص / م
/// وإلغاء / تأكيد. الضغط على المعتم أو إلغاء بيرجع للشاشة اللي فتحتها.
class TimePickerScreen extends StatelessWidget {
  const TimePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy.withAlpha(115),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => AppNav.back(context),
        child: Column(
          children: <Widget>[
            // المعمة بتاخد المساحة اللي فوق الورقة.
            const Spacer(),
            // الجوّب ده بيوقف وصول الضغط جوه الورقة لمعمة الرجوع،
            // والارتفاع محدود بـ ٨٥٪ من الشاشة عشان المحتوى يسكرول جوه
            // الورقة على أي مقاس شاشة.
            GestureDetector(
              onTap: () {},
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.85,
                ),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppSizes.sheetRadius),
                    ),
                  ),
                  child: const SafeArea(
                    top: false,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        16,
                        AppSizes.pagePadding,
                        22,
                      ),
                      // سكرول احتياطي: لو محتوى الورقة أطول من الشاشة
                      // (زي مساحة اختبار صغيرة) مفيش حاجة تطلع برة الشاشة.
                      child: SingleChildScrollView(
                        child: TimePickerScreenContent(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
