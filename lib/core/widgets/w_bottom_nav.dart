import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import '../theme/app_typography.dart';
import 'w_icon.dart';

/// عنصر في الشريط السفلي.
class WNavItem {
  const WNavItem({
    required this.icon,
    required this.label,
    required this.route,
  });

  /// اسم أيقونة من [WaslaIcons].
  final String icon;
  final String label;
  final String route;
}

/// الشريط السفلي: ارتفاع ٦٤، مسافة ١٢ من الحواف، نصف قطر ٢٢، العنصر النشط Sky.
class WBottomNav extends StatelessWidget {
  const WBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    this.onTap,
  });

  final List<WNavItem> items;
  final int currentIndex;

  /// لو مش متحدد، كل عنصر بيفتح الـ route بتاعه بـ pushNamed.
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.navInset,
        0,
        AppSizes.navInset,
        AppSizes.navInset,
      ),
      child: Container(
        height: AppSizes.navHeight,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.navRadius),
          border: Border.all(color: AppColors.border),
          boxShadow: const <BoxShadow>[
            BoxShadow(
              color: Color(0x14142B4A),
              blurRadius: 18,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: <Widget>[
            for (int i = 0; i < items.length; i++)
              Expanded(
                child: _NavButton(
                  item: items[i],
                  active: i == currentIndex,
                  onTap: () {
                    if (onTap != null) {
                      onTap!(i);
                    } else {
                      Navigator.of(context).pushNamed(items[i].route);
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.active,
    required this.onTap,
  });

  final WNavItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color = active ? AppColors.sky : AppColors.muted;
    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: active ? AppColors.sky100 : Colors.transparent,
        borderRadius: BorderRadius.circular(AppSizes.navActiveRadius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.navActiveRadius),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              WaslaIcon(item.icon, size: AppSizes.navIconSize, color: color),
              const SizedBox(height: 2),
              Text(
                item.label,
                style: AppText.tag.copyWith(
                  color: color,
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
