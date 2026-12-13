/// أسماء صناديق Hive ومفاتيحها. أي حاجة بتتخزن على الجهاز لازم يكون اسمها هنا.
class HiveBoxes {
  const HiveBoxes._();

  /// نسخة البيانات الوهمية اللي اتزرعت أول مرة + أي إعدادات للتخزين.
  static const String meta = 'meta';

  /// الحساب اللي داخل دلوقتي (عميل أو كابتن).
  static const String session = 'session';

  /// بيانات الحسابين: العميل والكابتن.
  static const String profiles = 'profiles';

  /// طلبات النقل.
  static const String requests = 'requests';

  /// عروض الكباتن.
  static const String offers = 'offers';

  /// الرحلات المؤكدة.
  static const String trips = 'trips';

  /// الإشعارات.
  static const String notifications = 'notifications';

  /// التقييمات.
  static const String ratings = 'ratings';

  /// كل الصناديق اللي بتتفتح مع التطبيق.
  static const List<String> all = <String>[
    meta,
    session,
    profiles,
    requests,
    offers,
    trips,
    notifications,
    ratings,
  ];

  static const String seedVersionKey = 'seedVersion';
  static const String sessionKey = 'current';

  static const String clientProfileKey = 'client';
  static const String captainProfileKey = 'captain';

  static const String roleClient = 'client';
  static const String roleCaptain = 'captain';

  /// مفتاح جوه سجل الطلب أو العرض: هل السجل ده بتاع الحساب المسجل على الجهاز؟
  static const String mineKey = 'mine';

  /// ترتيب السجل في القايمة. Hive بيرتّب المفاتيح أبجديًا، فبنسجّل الترتيب بنفسنا
  /// عشان القوايم تفضل بنفس ترتيب البيانات الوهمية اللي الشاشات اتعملت عليها.
  static const String seqKey = 'seq';
}
