import '../local/box_records.dart';
import '../local/hive_boxes.dart';
import '../local/local_store.dart';
import '../local/model_maps.dart';
import '../models/app_notification.dart';

/// الإشعارات (وهمية، مفيش push notifications في المشروع).
abstract class NotificationsRepository {
  List<AppNotification> all();

  int get unreadCount;

  void markRead(String id);

  void markAllRead();
}

/// نفس الواجهة، بس فوق صندوق Hive: المقروء والجديد بيفضلوا محفوظين.
class HiveNotificationsRepository implements NotificationsRepository {
  @override
  List<AppNotification> all() {
    final List<AppNotification> items = <AppNotification>[
      for (final Map<dynamic, dynamic> record
          in recordsOf(LocalStore.instance.box(HiveBoxes.notifications)))
        appNotificationFromMap(record),
    ];
    // الأحدث الأول، زي ما كانت الشاشة بتعرضها.
    items.sort((AppNotification a, AppNotification b) {
      return b.createdAt.compareTo(a.createdAt);
    });
    return items;
  }

  @override
  int get unreadCount =>
      all().where((AppNotification item) => !item.read).length;

  @override
  void markRead(String id) => _setRead(id: id, read: true);

  @override
  void markAllRead() {
    for (final AppNotification item in all()) {
      if (!item.read) _setRead(id: item.id, read: true);
    }
  }

  void _setRead({required String id, required bool read}) {
    final dynamic record = LocalStore.instance
        .box(HiveBoxes.notifications)
        .get(id);
    if (record is! Map) return;
    final AppNotification item = appNotificationFromMap(record);
    LocalStore.instance
        .box(HiveBoxes.notifications)
        .put(id, item.copyWith(read: read).toMap());
  }
}
