import '../mock/mock_data.dart';
import '../models/app_notification.dart';
import '../models/offer.dart';
import '../models/rating.dart';
import '../models/transport_request.dart';
import '../models/trip.dart';
import 'hive_boxes.dart';
import 'local_box.dart';
import 'local_store.dart';
import 'model_maps.dart';

/// البيانات الوهمية اللي بتتزرع أول مرة التطبيق يفتح.
///
/// بتتزرع مرة واحدة بس (بيتسجل [version] في صندوق `meta`). بعد كده أي تعديل
/// المستخدم عمله بيفضل زي ما هو، ومفيش أي زرع تاني يكتب فوقه.
class LocalSeed {
  const LocalSeed._();

  /// لو البيانات الوهمية نفسها اتغيّرت، زوّد الرقم ده عشان تتزرع من جديد.
  static const int version = 1;

  static void write(LocalStore store) {
    _writeProfiles(store);
    _writeRequests(store);
    _writeOffers(store);
    _writeTrips(store);
    _writeNotifications(store);
    _writeRatings(store);
  }

  static void _writeProfiles(LocalStore store) {
    final LocalBox profiles = store.box(HiveBoxes.profiles);
    profiles.put(HiveBoxes.clientProfileKey, MockData.user.toMap());
    profiles.put(HiveBoxes.captainProfileKey, MockData.captain.toMap());
  }

  static void _writeRequests(LocalStore store) {
    final LocalBox box = store.box(HiveBoxes.requests);
    int seq = 0;
    for (final TransportRequest request in MockData.requests) {
      box.put(request.id, transportRequestRecord(request, mine: true, seq: seq));
      seq++;
    }
    for (final TransportRequest request in MockData.openRequests) {
      box.put(
        request.id,
        transportRequestRecord(request, mine: false, seq: seq),
      );
      seq++;
    }
  }

  static void _writeOffers(LocalStore store) {
    final LocalBox box = store.box(HiveBoxes.offers);
    int seq = 0;
    for (final Offer offer in MockData.offers) {
      box.put(offer.id, offerRecord(offer, mine: false, seq: seq));
      seq++;
    }
    for (final Offer offer in MockData.captainOffers) {
      box.put(offer.id, offerRecord(offer, mine: true, seq: seq));
      seq++;
    }
  }

  static void _writeTrips(LocalStore store) {
    final LocalBox box = store.box(HiveBoxes.trips);
    for (final Trip trip in MockData.trips) {
      box.put(trip.id, trip.toMap());
    }
  }

  static void _writeNotifications(LocalStore store) {
    final LocalBox box = store.box(HiveBoxes.notifications);
    for (final AppNotification item in MockData.notifications) {
      box.put(item.id, item.toMap());
    }
  }

  static void _writeRatings(LocalStore store) {
    final LocalBox box = store.box(HiveBoxes.ratings);
    for (final Rating rating in MockData.ratings) {
      box.put(rating.id, rating.toMap());
    }
  }
}
