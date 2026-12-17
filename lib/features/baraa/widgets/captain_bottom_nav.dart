import 'package:flutter/material.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/w_bottom_nav.dart';
import '../../../core/widgets/w_icon.dart';

/// شريط التنقل السفلي للكابتن — نسخة محلية مؤقتة داخل فولدر براء.
///
/// ليها إيه؟ نفس شكل `WBottomNav` المشترك وبنفس البيانات
/// (`AppNav.captainTabs`) وبنفس التوكنز، بس نص التبويب فيه بـ
/// `maxLines: 1`. المشكلة في النسخة المشتركة إن نص التبويب بيلف لسطرين
/// على عرض ٣٦٠ مع خط الاختبار، وبيعمل overflow بـ٢ بكسل جوه الارتفاع
/// ٦٤ — وده تعديل في `lib/core/` (بتاعة شهد) مينفعش يتعمل من هنا.
/// نفس الحل اللي عمله علاء في `ClientBottomNav`. أول ما النسخة المشتركة
/// تتصلح (سطر واحد: maxLines/ellipsis على نص الـ tab)، نرجع نستخدم
/// `WBottomNav` مباشرة ونشيل الملف ده.
class CaptainBottomNav extends StatelessWidget {
  const CaptainBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    this.onTap,
  });

  final List<WNavItem> items;
  final int currentIndex;

  /// لو مش متحدد، كل عنصر بيفتح الـ route بتاعه بـ `AppNav.go`.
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
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: AppColors.navy.withAlpha(20),
              blurRadius: 18,
              offset: const Offset(0, 6),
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
                      AppNav.go(context, items[i].route);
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
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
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
