import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import '../theme/app_typography.dart';
import 'w_icon.dart';

/// نوع الزر حسب دليل التصميم.
enum WButtonKind {
  /// الزر الأساسي — Navy، ارتفاع ٥٢.
  primary,

  /// زر الإجراء — Sky، ارتفاع ٥٢.
  action,

  /// الزر الثانوي — أبيض بحد رمادي، ارتفاع ٤٦.
  secondary,

  /// زر الخروج — أبيض بحد أحمر، ارتفاع ٤٦.
  danger,
}

/// مقاس الزر.
enum WButtonSize { normal, small }

/// الزر الموحّد للتطبيق. استخدمه بدل ElevatedButton عشان الشكل يفضل واحد.
class WButton extends StatelessWidget {
  const WButton({
    super.key,
    required this.label,
    this.onPressed,
    this.kind = WButtonKind.primary,
    this.size = WButtonSize.normal,
    this.icon,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final WButtonKind kind;
  final WButtonSize size;

  /// اسم أيقونة من [WaslaIcons] تظهر قبل النص.
  final String? icon;

  /// لو false الزر ياخد عرض المحتوى بس.
  final bool expand;

  bool get _enabled => onPressed != null;

  double get _height {
    if (size == WButtonSize.small) return AppSizes.buttonSmall;
    switch (kind) {
      case WButtonKind.primary:
      case WButtonKind.action:
        return AppSizes.buttonPrimary;
      case WButtonKind.secondary:
      case WButtonKind.danger:
        return AppSizes.buttonSecondary;
    }
  }

  Color get _background {
    if (!_enabled) return AppColors.disabledBg;
    switch (kind) {
      case WButtonKind.primary:
        return AppColors.navy;
      case WButtonKind.action:
        return AppColors.sky;
      case WButtonKind.secondary:
      case WButtonKind.danger:
        return AppColors.white;
    }
  }

  Color get _foreground {
    if (!_enabled) return AppColors.disabled;
    switch (kind) {
      case WButtonKind.primary:
      case WButtonKind.action:
        return AppColors.white;
      case WButtonKind.secondary:
        return AppColors.navy;
      case WButtonKind.danger:
        return AppColors.error;
    }
  }

  Border? get _border {
    if (kind == WButtonKind.secondary) {
      return Border.all(color: AppColors.border, width: AppSizes.fieldBorder);
    }
    if (kind == WButtonKind.danger) {
      return Border.all(
        color: AppColors.error.withAlpha(90),
        width: AppSizes.fieldBorder,
      );
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final double fontSize = size == WButtonSize.small ? 14 : 16;
    final Widget content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (icon != null) ...<Widget>[
          WaslaIcon(icon!, size: 20, color: _foreground),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppText.button.copyWith(
              color: _foreground,
              fontSize: fontSize,
            ),
          ),
        ),
      ],
    );

    final Widget button = Material(
      color: _background,
      borderRadius: BorderRadius.circular(AppSizes.r14),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppSizes.r14),
        child: Container(
          height: _height,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.r14),
            border: _border,
          ),
          child: content,
        ),
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
