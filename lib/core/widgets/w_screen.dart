import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';
import 'w_app_bar.dart';

/// هيكل الشاشة الموحّد: خلفية canvas، هامش ١٨، هيدر [WAppBar]، ومحتوى
/// بيسكرول لوحده.
///
/// استخدمه بدل ما تكرر `Scaffold` + `SafeArea` + الهامش في كل شاشة.
class WScreen extends StatelessWidget {
  const WScreen({
    super.key,
    required this.title,
    this.subtitle,
    this.child,
    this.showBack = true,
    this.showBell = false,
    this.bellRoute,
    this.bottomNav,
    this.actions,
    this.scroll = true,
  });

  final String title;
  final String? subtitle;
  final Widget? child;
  final bool showBack;
  final bool showBell;

  /// الـ route اللي بيفتحه الجرس. لو null الجرس مش بيعمل حاجة.
  final String? bellRoute;
  final Widget? bottomNav;
  final List<Widget>? actions;

  /// لو false المحتوى مش بيسكرول (لما الشاشة يكون فيها قايمة بتسكرول لوحدها).
  final bool scroll;

  @override
  Widget build(BuildContext context) {
    final Widget body = child ?? const SizedBox.shrink();
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            WAppBar(
              title: title,
              subtitle: subtitle,
              showBack: showBack,
              showBell: showBell,
              bellRoute: bellRoute,
              actions: actions,
            ),
            Expanded(
              child: scroll
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        6,
                        AppSizes.pagePadding,
                        24,
                      ),
                      child: body,
                    )
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSizes.pagePadding,
                        6,
                        AppSizes.pagePadding,
                        0,
                      ),
                      child: body,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
