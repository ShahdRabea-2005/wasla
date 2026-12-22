import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import 'widgets/captain_offers_content.dart';

/// ٢٫٥ — عروض الكباتن · عميل
class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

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
    final unread = (box?.get('unread_notifications') as int?) ?? 3;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.canvas,
        appBar: AppBar(
          title: const Text('عروض الكباتن'),
          backgroundColor: AppColors.canvas,
          foregroundColor: AppColors.navy,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.chevron_right_rounded),
            onPressed: () => AppNav.back(context),
          ),
        ),
        body: const SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 108),
            child: OffersScreenContent(),
          ),
        ),
        bottomNavigationBar: _FloatingClientNavBar(
          currentIndex: 0,
          unreadCount: unread,
          onSelect: (index) => _onTabSelected(context, index),
        ),
      ),
    );
  }
}

class _FloatingClientNavBar extends StatelessWidget {
  const _FloatingClientNavBar({
    required this.currentIndex,
    required this.unreadCount,
    required this.onSelect,
  });

  final int currentIndex;
  final int unreadCount;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1F0B192C),
                blurRadius: 18,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: _PillTab(
                  label: 'الرئيسية',
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home_rounded,
                  selected: currentIndex == 0,
                  onTap: () => onSelect(0),
                ),
              ),
              Expanded(
                child: _PillTab(
                  label: 'طلباتي',
                  icon: Icons.assignment_outlined,
                  activeIcon: Icons.assignment_rounded,
                  selected: currentIndex == 1,
                  onTap: () => onSelect(1),
                ),
              ),
              Expanded(
                child: _PillTab(
                  label: 'الإشعارات',
                  icon: Icons.notifications_none_rounded,
                  activeIcon: Icons.notifications_rounded,
                  selected: currentIndex == 2,
                  badgeCount: unreadCount,
                  onTap: () => onSelect(2),
                ),
              ),
              Expanded(
                child: _PillTab(
                  label: 'حسابي',
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  selected: currentIndex == 3,
                  onTap: () => onSelect(3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillTab extends StatelessWidget {
  const _PillTab({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.selected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool selected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.navy : AppColors.muted;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.sky : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(selected ? activeIcon : icon, color: fg, size: 22),
                if (badgeCount > 0)
                  Positioned(
                    top: -5,
                    left: -8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB3261E),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$badgeCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontSize: 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
