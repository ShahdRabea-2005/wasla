import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import '../theme/app_typography.dart';
import 'w_icon.dart';

/// حقل الإدخال الموحّد: ارتفاع ٥٢، نصف قطر ١٤، حد ١٫٥، تركيز Sky.
class WField extends StatelessWidget {
  const WField({
    super.key,
    required this.label,
    this.hint,
    this.icon,
    this.controller,
    this.errorText,
    this.obscure = false,
    this.keyboardType,
    this.onChanged,
    this.enabled = true,
    this.maxLines = 1,
    this.trailing,
  });

  final String label;
  final String? hint;
  final String? icon;
  final TextEditingController? controller;
  final String? errorText;
  final bool obscure;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final int maxLines;

  /// ويدجت في آخر الحقل (مثل عين كلمة السر).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final bool hasError = errorText != null && errorText!.isNotEmpty;
    final double height = maxLines > 1
        ? AppSizes.fieldHeight * maxLines
        : AppSizes.fieldHeight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(label, style: AppText.label),
        const SizedBox(height: 6),
        Container(
          height: maxLines > 1 ? null : height,
          constraints: BoxConstraints(minHeight: height),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: enabled ? AppColors.white : AppColors.disabledBg,
            borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
            border: Border.all(
              color: hasError ? AppColors.error : AppColors.border,
              width: AppSizes.fieldBorder,
            ),
          ),
          child: Row(
            children: <Widget>[
              if (icon != null) ...<Widget>[
                WaslaIcon(icon!, size: 18, color: AppColors.muted),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: TextField(
                  controller: controller,
                  obscureText: obscure,
                  keyboardType: keyboardType,
                  onChanged: onChanged,
                  enabled: enabled,
                  maxLines: maxLines,
                  style: AppText.field,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: AppText.field.copyWith(color: AppColors.hint),
                  ),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
        if (hasError) ...<Widget>[
          const SizedBox(height: 6),
          Text(errorText!, style: AppText.tag.copyWith(color: AppColors.error)),
        ],
      ],
    );
  }
}
