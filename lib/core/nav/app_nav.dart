import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';
import '../widgets/w_bottom_nav.dart';

abstract final class AppNav {
  static const List<WNavItem> clientTabs = <WNavItem>[
    WNavItem(
      label: 'الرئيسية',
      route: AppRoutes.clientHome,
      icon: 'home',
    ),
    WNavItem(
      label: 'طلباتي',
      route: AppRoutes.clientOrders,
      icon: 'orders',
    ),
    WNavItem(
      label: 'الإشعارات',
      route: AppRoutes.clientNotifications,
      icon: 'bell',
    ),
    WNavItem(
      label: 'حسابي',
      route: AppRoutes.clientAccount,
      icon: 'user',
    ),
  ];

  static const List<WNavItem> captainTabs = <WNavItem>[
    WNavItem(
      label: 'الرئيسية',
      route: AppRoutes.captainHome,
      icon: 'home',
    ),
    WNavItem(
      label: 'عروضي',
      route: AppRoutes.captainOffers,
      icon: 'offers',
    ),
    WNavItem(
      label: 'رحلاتي',
      route: AppRoutes.captainTrips,
      icon: 'trips',
    ),
    WNavItem(
      label: 'حسابي',
      route: AppRoutes.captainAccount,
      icon: 'user',
    ),
  ];

  static Future<T?> push<T>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return context.push<T>(routeName, extra: arguments);
  }

  static void go(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    context.go(routeName, extra: arguments);
  }

  static String _fallbackRouteFor(BuildContext context) {
    final String location = GoRouterState.of(context).matchedLocation;
    if (location.startsWith('/captain')) {
      return AppRoutes.captainHome;
    }
    if (location.startsWith('/client')) {
      return AppRoutes.clientHome;
    }
    return AppRoutes.accountType;
  }

  static void back<T>(
    BuildContext context, [
    T? result,
    String? fallbackRoute,
  ]) {
    if (context.canPop()) {
      context.pop<T>(result);
    } else {
      context.go(fallbackRoute ?? _fallbackRouteFor(context));
    }
  }

  static void replace(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    context.pushReplacement(routeName, extra: arguments);
  }

  static void replaceAll(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    context.go(routeName, extra: arguments);
  }

  static void reset(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    context.go(routeName, extra: arguments);
  }
}
