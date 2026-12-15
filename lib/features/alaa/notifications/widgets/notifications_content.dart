import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../data/models/app_notification.dart';
import '../../../../data/repositories/app_repositories.dart';

/// جسم شاشة «الإشعارات»: كروت الإشعارات + تمييز غير المقروء + تعليم الكل كمقروء.
///
/// القراءة والكتابة كلها من [AppRepositories.notifications]، وبعد أي كتابة
/// بنعمل `setState` بإعادة القراءة من المستودع. التعديل بيتحفظ في Hive
/// فبيفضل موجود بعد قفل التطبيق.
class NotificationsScreenContent extends StatefulWidget {
  const NotificationsScreenContent({super.key});

  @override
  State<NotificationsScreenContent> createState() =>
      _NotificationsScreenContentState();
}

class _NotificationsScreenContentState
    extends State<NotificationsScreenContent> {
  List<AppNotification> _items = <AppNotification>[];

  @override
  void initState() {
    super.initState();
    _items = AppRepositories.notifications.all();
  }

  int get _unreadCount =>
      _items.where((AppNotification item) => !item.read).length;

  /// إعادة القراءة من المستودع بعد أي كتابة، وتحديث الواجهة بالـ setState.
  void _reload() {
    setState(() {
      _items = AppRepositories.notifications.all();
    });
  }

  void _markAllRead() {
    AppRepositories.notifications.markAllRead();
    _reload();
  }

  void _openNotification(AppNotification item) {
    if (!item.read) {
      AppRepositories.notifications.markRead(item.id);
    }
    _reload();
    // الإشعار ممكن يكون مربوط بشاشة: الـ route جاي من الموديل نفسه.
    final String? route = item.route;
    if (route != null && route.isNotEmpty) {
      AppNav.push(context, route);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      return const WEmptyState(
        icon: 'bell',
        title: 'مفيش إشعارات',
        body: 'الإشعارات الجديدة عن العروض والرحلات هتظهر هنا.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildHeader(),
        const SizedBox(height: 8),
        for (int i = 0; i < _items.length; i++) ...<Widget>[
          if (i > 0) const SizedBox(height: 10),
          _buildNotificationCard(_items[i]),
        ],
      ],
    );
  }

  /// سطر العدّاد فوق القايمة + إجراء «تعليم الكل كمقروء» لما يكون فيه غير مقروء.
  Widget _buildHeader() {
    final int unread = _unreadCount;
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            unread == 0 ? 'كل الإشعارات مقروءة' : '${ar(unread)} إشعارات جديدة',
            style: AppText.rowSoft,
          ),
        ),
        if (unread > 0)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _markAllRead,
            child: Container(
              height: AppSizes.minTouch,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const WaslaIcon('check', size: 16, color: AppColors.sky),
                  const SizedBox(width: 6),
                  Text(
                    'تعليم الكل كمقروء',
                    style: AppText.row.copyWith(color: AppColors.sky),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  /// كارت الإشعار: غير المقروء بخلفية sky100 ونقطة سماوية، والمقروء أبيض عادي.
  Widget _buildNotificationCard(AppNotification item) {
    final bool unread = !item.read;
    return WCard(
      onTap: () => _openNotification(item),
      color: unread ? AppColors.sky100 : AppColors.white,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: unread ? AppColors.white : AppColors.sky100,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: WaslaIcon(
                'bell',
                size: 20,
                color: unread ? AppColors.sky : AppColors.muted,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        item.title,
                        style: unread ? AppText.label : AppText.rowSoft,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (unread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.sky,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.body,
                  style: AppText.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  '${shortDate(item.createdAt)} · ${clock(item.createdAt)}',
                  style: AppText.hint,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
