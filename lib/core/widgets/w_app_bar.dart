import 'package:flutter/material.dart';

import '../nav/app_nav.dart';
import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import '../theme/app_typography.dart';
import 'w_icon.dart';

/// الهيدر الموحّد لكل الشاشات: زرار رجوع دائري + العنوان + تحت العنوان سطر
/// صغير + جرس اختياري على الشمال.
///
/// مش لازم تستخدمه على طول — لو شاشتك ليها هيدر مختلف (زي الافتتاحية أو
/// الرئيسية)، اعمل هيدرك. بس خليك على نفس المقاسات والألوان.
class WAppBar extends StatelessWidget {
  const WAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = true,
    this.showBell = false,
    this.bellRoute,
    this.actions,
  });

  final String title;
  final String? subtitle;
  final bool showBack;
  final bool showBell;

  /// الـ route اللي بيفتحه الجرس. لو null الجرس مش بيعمل حاجة.
  final String? bellRoute;

  /// أي widgets تانية تتحط قبل الجرس.
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.pagePadding,
        10,
        AppSizes.pagePadding,
        8,
      ),
      child: Row(
        children: <Widget>[
          if (showBack)
            _CircleButton(
              icon: 'back',
              onTap: () => AppNav.back(context),
            ),
          if (showBack) const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: AppText.screenTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: AppText.body,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (actions != null) ...actions!,
          if (showBell)
            _CircleButton(
              icon: 'bell',
              onTap: bellRoute == null
                  ? null
                  : () => AppNav.push(context, bellRoute!),
            ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, this.onTap});

  final String icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 42,
      height: 42,
      child: Material(
        color: AppColors.white,
        shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Center(
            child: WaslaIcon(icon, size: 20, color: AppColors.navy),
          ),
        ),
      ),
    );
  }
}
