import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_card.dart';

class CaptainNotificationItem {
  const CaptainNotificationItem({
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.icon,
    this.isUnread = false,
  });

  final String title;
  final String body;
  final String timeLabel;
  final IconData icon;
  final bool isUnread;
}

class CaptainNotificationsContent extends StatefulWidget {
  const CaptainNotificationsContent({
    super.key,
    this.items,
    this.onTapNotification,
  });

  final List<CaptainNotificationItem>? items;
  final ValueChanged<CaptainNotificationItem>? onTapNotification;

  @override
  State<CaptainNotificationsContent> createState() =>
      _CaptainNotificationsContentState();
}

class _CaptainNotificationsContentState
    extends State<CaptainNotificationsContent> {
  late List<CaptainNotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = widget.items ??
        const [
          CaptainNotificationItem(
            title: 'طلب جديد قريب منك',
            body: 'نقل عفش في الحي الثاني',
            timeLabel: 'منذ ١٠ د',
            icon: Icons.location_on_outlined,
            isUnread: true,
          ),
          CaptainNotificationItem(
            title: 'تم قبول عرضك',
            body: 'اضغط لتفاصيل الرحلة',
            timeLabel: 'منذ ساعة',
            icon: Icons.check_circle_outline,
            isUnread: true,
          ),
        ];
  }

  void _markAllAsRead() {
    setState(() {
      _items = _items
          .map(
            (e) => CaptainNotificationItem(
              title: e.title,
              body: e.body,
              timeLabel: e.timeLabel,
              icon: e.icon,
              isUnread: false,
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasUnread = _items.any((e) => e.isUnread);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.cardPaddingV),
        children: [
          for (final item in _items) ...[
            InkWell(
              onTap: () => widget.onTapNotification?.call(item),
              borderRadius: BorderRadius.circular(AppSizes.cardRadius),
              child: WCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:
                            item.isUnread ? AppColors.sky100 : AppColors.sand,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        item.icon,
                        size: 20,
                        color: item.isUnread ? AppColors.sky : AppColors.muted,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title, style: AppText.row),
                          const SizedBox(height: 4),
                          Text(item.body, style: AppText.body),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(item.timeLabel, style: AppText.hint),
                        if (item.isUnread) ...[
                          const SizedBox(height: 8),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.sky,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (hasUnread)
            Center(
              child: TextButton(
                onPressed: _markAllAsRead,
                child: Text(
                  'تعليم الكل كمقروء',
                  style: AppText.label.copyWith(color: AppColors.navy),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
