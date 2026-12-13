import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'w_icon.dart';

/// الحالة الفارغة: أيقونة ٤٤ داخل دائرة ٩٦ + عنوان + وصف.
class WEmptyState extends StatelessWidget {
  const WEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.body,
  });

  final String icon;
  final String title;
  final String? body;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          width: 96,
          height: 96,
          decoration: const BoxDecoration(
            color: AppColors.sky100,
            shape: BoxShape.circle,
          ),
          child: Center(child: WaslaIcon(icon, size: 44, color: AppColors.sky)),
        ),
        const SizedBox(height: 16),
        Text(title, style: AppText.section, textAlign: TextAlign.center),
        if (body != null) ...<Widget>[
          const SizedBox(height: 6),
          Text(body!, style: AppText.body, textAlign: TextAlign.center),
        ],
      ],
    );
  }
}
