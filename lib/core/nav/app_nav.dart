import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';
import '../widgets/w_bottom_nav.dart';

/// كل التنقّل من مكان واحد، عشان لو الـ routes اتغيّرت تتغيّر هنا بس.
///
/// ملاحظة: مفيش شاشة بتستدعي `Navigator` على طول، كلها بتعدي من هنا.
class AppNav {
  const AppNav._();

  static void go(BuildContext context, String route) {
    GoRouter.of(context).go(route);
  }

  static void push(BuildContext context, String route) {
    GoRouter.of(context).push(route);
  }

  static void replace(BuildContext context, String route) {
    GoRouter.of(context).pushReplacement(route);
  }

  /// يمسح كل الشاشات اللي ورا ويفتح [route] (بعد تسجيل الخروج مثلًا).
  static void reset(BuildContext context, String route) {
    GoRouter.of(context).go(route);
  }

  static void back(BuildContext context) {
    final GoRouter router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
    }
  }

  /// تبويبات العميل.
  static const List<WNavItem> clientTabs = <WNavItem>[
    WNavItem(icon: 'home', label: 'الرئيسية', route: AppRoutes.clientHome),
    WNavItem(icon: 'list', label: 'طلباتي', route: AppRoutes.clientOrders),
    WNavItem(
      icon: 'bell',
      label: 'الإشعارات',
      route: AppRoutes.clientNotifications,
    ),
    WNavItem(icon: 'user', label: 'حسابي', route: AppRoutes.clientAccount),
  ];

  /// تبويبات الكابتن.
  static const List<WNavItem> captainTabs = <WNavItem>[
    WNavItem(icon: 'home', label: 'الرئيسية', route: AppRoutes.captainHome),
    WNavItem(icon: 'list', label: 'عروضي', route: AppRoutes.captainOffers),
    WNavItem(icon: 'truck', label: 'رحلاتي', route: AppRoutes.captainTrips),
    WNavItem(
      icon: 'bell',
      label: 'الإشعارات',
      route: AppRoutes.captainNotifications,
    ),
  ];
}
