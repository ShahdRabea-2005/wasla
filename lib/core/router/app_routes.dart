/// أسماء الـ routes في التطبيق. أي تنقّل بيستخدم الثوابت دي، مش نص.
class AppRoutes {
  const AppRoutes._();

  /// ١٫١
  static const String splash = '/';

  /// ١٫٢
  static const String accountType = '/account-type';

  /// ١٫٣
  static const String login = '/login';

  /// ١٫٨
  static const String clientSignup = '/client-signup';

  /// ١٫١٠
  static const String captainSignup = '/captain-signup';

  /// ٢٫١
  static const String clientHome = '/client/home';

  /// ٢٫٢
  static const String clientRequest = '/client/request';

  /// ٢٫٣
  static const String clientMap = '/client/map';

  /// ٢٫٤
  static const String clientTime = '/client/time';

  /// ٢٫٥
  static const String clientOffers = '/client/offers';

  /// ٢٫٦
  static const String clientAccept = '/client/accept';

  /// ٢٫٨
  static const String clientRate = '/client/rate';

  /// ٢٫٩
  static const String clientOrders = '/client/orders';

  /// ٢٫١١
  static const String clientNotifications = '/client/notifications';

  /// ٢٫١٢
  static const String clientAccount = '/client/account';

  /// ٢٫١٣
  static const String clientEdit = '/client/edit';

  /// ٢٫١٤
  static const String clientRatings = '/client/ratings';

  /// ٢٫١٧
  static const String clientLogout = '/client/logout';

  /// ٣٫١
  static const String captainHome = '/captain/home';

  /// ٣٫٢
  static const String captainOffer = '/captain/offer';

  /// ٣٫٣
  static const String captainOfferSent = '/captain/offer-sent';

  /// ٣٫٤
  static const String captainOffers = '/captain/offers';

  /// ٣٫٥
  static const String captainTrips = '/captain/trips';

  /// ٣٫٧
  static const String captainRate = '/captain/rate';

  /// ٣٫٨
  static const String captainNotifications = '/captain/notifications';

  /// ٣٫٩
  static const String captainAccount = '/captain/account';

  /// ٣٫١٠
  static const String captainVehicle = '/captain/vehicle';

  /// كل الشاشات الـ٢٧، بالترتيب اللي في ملف التصميم.
  /// الاختبارات بتلف عليها كلها، فأي route جديد لازم يتضاف هنا كمان.
  static const List<String> all = <String>[
    splash,
    accountType,
    login,
    clientSignup,
    captainSignup,
    clientHome,
    clientRequest,
    clientMap,
    clientTime,
    clientOffers,
    clientAccept,
    clientRate,
    clientOrders,
    clientNotifications,
    clientAccount,
    clientEdit,
    clientRatings,
    clientLogout,
    captainHome,
    captainOffer,
    captainOfferSent,
    captainOffers,
    captainTrips,
    captainRate,
    captainNotifications,
    captainAccount,
    captainVehicle,
  ];
}
