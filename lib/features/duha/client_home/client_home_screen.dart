import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/router/app_routes.dart';
import 'widgets/client_bottom_bar.dart';
import 'widgets/client_home_content.dart';

class ClientHomeScreen extends StatelessWidget {
  const ClientHomeScreen({super.key});

  void _onTabSelected(BuildContext context, int index) {
    switch (index) {
      case 0:
        AppNav.go(context, AppRoutes.clientHome);
      case 1:
        AppNav.go(context, AppRoutes.clientOrders, arguments: 0);
      case 2:
        AppNav.go(context, AppRoutes.clientNotifications);
      case 3:
        AppNav.go(context, AppRoutes.clientAccount);
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.isBoxOpen('client_box') ? Hive.box('client_box') : null;
    final clientName = (box?.get('name') as String?)?.trim();

    final data = ClientHomeData(
      clientName: (clientName != null && clientName.isNotEmpty)
          ? clientName
          : 'عبدالله',
      unreadNotifications: (box?.get('unread_notifications') as int?) ?? 3,
      offersCount: (box?.get('offers_count') as int?) ?? 3,
      timeLabel: (box?.get('time_label') as String?) ?? 'النهاردة ٢:٠٠ م',
      pickup: (box?.get('pickup') as String?) ?? 'مدينة السادات - الحي الثالث',
      dropoff: (box?.get('dropoff') as String?) ??
          'مدينة السادات - المنطقة الصناعية',
      activeOrdersSubtitle:
          (box?.get('active_orders_subtitle') as String?) ?? 'طلب واحد شغال',
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FA),
      body: SafeArea(
        bottom: false,
        child: ClientHomeContent(
          data: data,
          onRequestMove: () => AppNav.push(context, AppRoutes.clientRequest),
          onViewOffers: () => AppNav.push(context, AppRoutes.clientOffers),
          onOpenNotifications: () =>
              AppNav.go(context, AppRoutes.clientNotifications),
          onOpenActiveOrders: () =>
              AppNav.go(context, AppRoutes.clientOrders, arguments: 0),
          onOpenHistory: () =>
              AppNav.go(context, AppRoutes.clientOrders, arguments: 1),
        ),
      ),
      bottomNavigationBar: ClientBottomBar(
        currentIndex: 0,
        unreadNotifications: data.unreadNotifications,
        onSelect: (index) => _onTabSelected(context, index),
      ),
    );
  }
}
