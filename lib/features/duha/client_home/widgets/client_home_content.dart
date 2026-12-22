import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';

class ClientHomeData {
  const ClientHomeData({
    required this.clientName,
    required this.unreadNotifications,
    required this.offersCount,
    required this.timeLabel,
    required this.pickup,
    required this.dropoff,
    required this.activeOrdersSubtitle,
  });

  final String clientName;
  final int unreadNotifications;
  final int offersCount;
  final String timeLabel;
  final String pickup;
  final String dropoff;
  final String activeOrdersSubtitle;
}

class ClientHomeContent extends StatelessWidget {
  const ClientHomeContent({
    super.key,
    required this.data,
    this.onRequestMove,
    this.onViewOffers,
    this.onOpenNotifications,
    this.onOpenActiveOrders,
    this.onOpenHistory,
  });

  final ClientHomeData data;
  final VoidCallback? onRequestMove,
      onViewOffers,
      onOpenNotifications,
      onOpenActiveOrders,
      onOpenHistory;

  static const _cardDecoration = BoxDecoration(
    color: AppColors.white,
    borderRadius: BorderRadius.all(Radius.circular(18)),
    border: Border.fromBorderSide(BorderSide(color: AppColors.hair)),
    boxShadow: [
      BoxShadow(color: Color(0x140B192C), blurRadius: 10, offset: Offset(0, 4)),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final name = data.clientName.trim();
    final initial = name.isNotEmpty ? name.characters.first : 'ع';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.cardPaddingH,
          12,
          AppSizes.cardPaddingH,
          24,
        ),
        children: [
          _Header(
            initial: initial,
            name: data.clientName,
            count: data.unreadNotifications,
            onBellTap: onOpenNotifications,
          ),
          const SizedBox(height: 16),
          _HeroBanner(onRequestMove: onRequestMove),
          const SizedBox(height: 18),
          Text('طلبك الحالي', style: AppText.section),
          const SizedBox(height: 10),
          _CurrentOrderCard(data: data, onViewOffers: onViewOffers),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _QuickTile(
                  icon: Icons.assignment_outlined,
                  title: 'طلباتي الحالية',
                  subtitle: data.activeOrdersSubtitle,
                  onTap: onOpenActiveOrders,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickTile(
                  icon: Icons.history_rounded,
                  title: 'سجل الطلبات',
                  subtitle: 'الرحلات اللي خلصت',
                  onTap: onOpenHistory,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.initial,
    required this.name,
    required this.count,
    this.onBellTap,
  });

  final String initial, name;
  final int count;
  final VoidCallback? onBellTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.navy,
            border: Border.all(color: AppColors.sky, width: 2.5),
          ),
          alignment: Alignment.center,
          child: Text(
            initial,
            style: AppText.section.copyWith(color: AppColors.white),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('أهلاً بك', style: AppText.hint),
              Text(name, style: AppText.section),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            Material(
              color: AppColors.white,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: onBellTap,
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(Icons.notifications_none, color: AppColors.navy),
                ),
              ),
            ),
            if (count > 0)
              Positioned(
                top: -3,
                left: -3,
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
                    '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({this.onRequestMove});

  final VoidCallback? onRequestMove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1D3557), Color(0xFF0B192C)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'عايز تنقل عفشك؟',
                  style: AppText.screenTitle.copyWith(color: AppColors.white),
                ),
              ),
              const Icon(
                Icons.local_shipping_rounded,
                color: AppColors.sky,
                size: 46,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 48,
            child: ElevatedButton.icon(
              onPressed: onRequestMove,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.sky,
                foregroundColor: AppColors.navy,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.local_shipping_outlined),
              label: const Text(
                'اطلب نقل',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrentOrderCard extends StatelessWidget {
  const _CurrentOrderCard({required this.data, this.onViewOffers});

  final ClientHomeData data;
  final VoidCallback? onViewOffers;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: ClientHomeContent._cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F6FC),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircleAvatar(
                      radius: 3,
                      backgroundColor: AppColors.navy,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${data.offersCount} عروض جاهزة',
                      style: AppText.hint.copyWith(
                        color: AppColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(data.timeLabel, style: AppText.hint),
            ],
          ),
          const SizedBox(height: 12),
          _RouteRow(text: data.pickup, hollowDot: true, showConnector: true),
          _RouteRow(text: data.dropoff, hollowDot: false, showConnector: false),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: const LinearProgressIndicator(
              value: 0.72,
              minHeight: 6,
              backgroundColor: Color(0xFFEAF0F5),
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.sky),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: onViewOffers,
              child: Text(
                'شوف العروض',
                style: AppText.label.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  const _RouteRow({
    required this.text,
    required this.hollowDot,
    required this.showConnector,
  });

  final String text;
  final bool hollowDot, showConnector;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(text, style: AppText.label)),
        const SizedBox(width: 10),
        Column(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: hollowDot ? AppColors.white : AppColors.sky,
                border: Border.all(
                  color: hollowDot ? AppColors.navy : AppColors.sky,
                  width: 2.2,
                ),
              ),
            ),
            if (showConnector)
              const SizedBox(
                width: 2,
                height: 22,
                child: ColoredBox(color: AppColors.hair),
              ),
          ],
        ),
      ],
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final String title, subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: ClientHomeContent._cardDecoration,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.chevron_left, color: AppColors.navy),
                  const Spacer(),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF3F8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: AppColors.navy, size: 22),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(title, style: AppText.section),
              const SizedBox(height: 4),
              Text(subtitle, style: AppText.hint),
            ],
          ),
        ),
      ),
    );
  }
}
