import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';

/// الكارت الموحّد: أبيض، حد ١، نصف قطر ١٨-٢٠، حشو ١٢ × ١٤.
class WCard extends StatelessWidget {
  const WCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.radius = AppSizes.cardRadius,
    this.color = AppColors.white,
    this.borderColor = AppColors.border,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color color;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final Widget content = Container(
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSizes.cardPaddingH,
            vertical: AppSizes.cardPaddingV,
          ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: content,
      ),
    );
  }
}
