import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

/// الصورة الرمزية للكابتن: دايرة Navy فيها أول حرف من اسمه.
/// بتتستخدم في كارت العرض (٢٫٥) وورقة التأكيد (٢٫٦) وشاشة التقييم (٢٫٨).
class CaptainAvatar extends StatelessWidget {
  const CaptainAvatar({
    super.key,
    required this.name,
    this.size = 46,
    this.withRing = false,
  });

  final String name;
  final double size;

  /// حلقة Sky حوالين الدايرة (شاشة التقييم).
  final bool withRing;

  String get _initial {
    final String trimmed = name.trim();
    return trimmed.isEmpty ? '؟' : trimmed.characters.first;
  }

  @override
  Widget build(BuildContext context) {
    final TextStyle base = size >= 60 ? AppText.hero : AppText.section;
    final Widget circle = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.navy,
        shape: BoxShape.circle,
      ),
      child: Text(_initial, style: base.copyWith(color: AppColors.white)),
    );

    if (!withRing) return circle;

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.sky, width: 3),
      ),
      child: circle,
    );
  }
}
