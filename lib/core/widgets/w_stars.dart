import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'w_icon.dart';

/// النجوم: ٣٤ للتقييم، ١٤ مصغّرة. فارغة: حد Disabled.
class WStars extends StatelessWidget {
  const WStars({
    super.key,
    this.value = 0,
    this.size = 34,
    this.onChanged,
    this.activeColor = AppColors.sky,
  });

  final int value;
  final double size;
  final ValueChanged<int>? onChanged;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int i = 1; i <= 5; i++)
          GestureDetector(
            onTap: onChanged == null ? null : () => onChanged!(i),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: WaslaIcon(
                'star',
                size: size,
                filled: i <= value,
                color: i <= value ? activeColor : AppColors.disabled,
              ),
            ),
          ),
      ],
    );
  }
}
