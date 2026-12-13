import 'auth_repository.dart';
import 'notifications_repository.dart';
import 'offers_repository.dart';
import 'ratings_repository.dart';
import 'requests_repository.dart';
import 'trips_repository.dart';

/// نقطة واحدة توصل منها كل الشاشات للبيانات.
///
/// مثال في أي شاشة:
/// ```dart
/// final List<Offer> offers = AppRepositories.offers.forRequest('r1');
/// ```
///
/// كل المستودعات دي فوق Hive: بتقرأ وتكتب في صناديق محفوظة على الجهاز
/// (شوف `data/local/`). الشاشة بتقرأ في `initState` وبعد أي كتابة بتنادي
/// `setState` عشان تعرض اللي اتغيّر.
class AppRepositories {
  const AppRepositories._();

  static final RequestsRepository requests = HiveRequestsRepository();
  static final OffersRepository offers = HiveOffersRepository();
  static final TripsRepository trips = HiveTripsRepository();
  static final NotificationsRepository notifications =
      HiveNotificationsRepository();
  static final RatingsRepository ratings = HiveRatingsRepository();
  static final AuthRepository auth = HiveAuthRepository();
}
