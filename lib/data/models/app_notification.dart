/// إشعار داخل التطبيق. الاسم AppNotification عشان مفيش تعارض مع Notification بتاعة Flutter.
class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    this.read = false,
    this.route,
  });

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final bool read;

  /// الشاشة اللي بيفتحها الإشعار (اسم route).
  final String? route;

  AppNotification copyWith({bool? read}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      createdAt: createdAt,
      read: read ?? this.read,
      route: route,
    );
  }
}
