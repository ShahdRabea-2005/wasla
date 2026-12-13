import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import '../theme/app_typography.dart';

/// وسم صغير (حالة طلب، حالة عرض، وسم تقييم).
class WTag extends StatelessWidget {
  const WTag({
    super.key,
    required this.label,
    this.color = AppColors.navy700,
    this.background = AppColors.sand,
    this.icon,
  });

  final String label;
  final Color color;
  final Color background;
  final String? icon;

  /// وسم أخضر «تم / متاح».
  const WTag.success({super.key, required this.label, this.icon})
    : color = AppColors.success,
      background = AppColors.successBg;

  /// وسم أصفر «قيد المراجعة».
  const WTag.warning({super.key, required this.label, this.icon})
    : color = AppColors.navy,
      background = AppColors.warnBg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSizes.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(Icons.circle, size: 6, color: color),
            const SizedBox(width: 6),
          ],
          Text(label, style: AppText.tag.copyWith(color: color)),
        ],
      ),
    );
  }
}
