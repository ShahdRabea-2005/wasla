import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/captain.dart';
import '../models/geo_point.dart';
import '../models/offer.dart';
import '../models/rating.dart';
import '../models/transport_request.dart';
import '../models/trip.dart';
import '../models/vehicle_type.dart';
import 'hive_boxes.dart';

/// تحويل الكيانات لخرايط عشان تتخزن في Hive، وترجع منها تاني.
///
/// Hive بيخزن Map و List و int و double و String و bool و DateTime، فبنكتب كل
/// كيان كخريطة قيمها من الأنواع دي. الـ enum بيتخزن باسمه (`name`) عشان لو
/// اتضاف عضو جديد القيم القديمة تفضل مقروءة.

// ————————————————————————— الحسابات —————————————————————————

extension AppUserMap on AppUser {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'name': name,
    'phone': phone,
    'address': address,
    'email': email,
  };
}

AppUser appUserFromMap(Map<dynamic, dynamic> map) => AppUser(
  id: _string(map['id']),
  name: _string(map['name']),
  phone: _string(map['phone']),
  address: _string(map['address']),
  email: _stringOrNull(map['email']),
);

extension CaptainMap on Captain {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'name': name,
    'phone': phone,
    'address': address,
    'email': email,
    'vehicle': vehicle.name,
    'nationalId': nationalId,
    'vehicleLicenseNo': vehicleLicenseNo,
    'vehicleModel': vehicleModel,
    'plateImagePath': plateImagePath,
    'status': status.name,
    'rating': rating,
    'tripsCount': tripsCount,
    'online': online,
  };
}

Captain captainFromMap(Map<dynamic, dynamic> map) => Captain(
  id: _string(map['id']),
  name: _string(map['name']),
  phone: _string(map['phone']),
  address: _string(map['address']),
  email: _stringOrNull(map['email']),
  vehicle: _enumByName(VehicleType.values, map['vehicle'], VehicleType.jumbo),
  nationalId: _stringOrNull(map['nationalId']),
  vehicleLicenseNo: _stringOrNull(map['vehicleLicenseNo']),
  vehicleModel: _stringOrNull(map['vehicleModel']),
  plateImagePath: _stringOrNull(map['plateImagePath']),
  status: _enumByName(
    CaptainStatus.values,
    map['status'],
    CaptainStatus.pending,
  ),
  rating: _double(map['rating']),
  tripsCount: _int(map['tripsCount']),
  online: _bool(map['online']),
);

// ————————————————————————— النقاط —————————————————————————

extension GeoPointMap on GeoPoint {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'text': text,
    'lat': lat,
    'lng': lng,
  };
}

GeoPoint geoPointFromMap(Map<dynamic, dynamic> map) => GeoPoint(
  text: _string(map['text']),
  lat: _double(map['lat']),
  lng: _double(map['lng']),
);

// ————————————————————————— الطلبات —————————————————————————

extension TransportRequestMap on TransportRequest {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'clientName': clientName,
    'kind': kind.name,
    'vehicle': vehicle.name,
    'pickup': pickup.toMap(),
    'dropoff': dropoff.toMap(),
    'when': when.toIso8601String(),
    'note': note,
    'status': status.name,
    'offersCount': offersCount,
  };
}

TransportRequest transportRequestFromMap(Map<dynamic, dynamic> map) =>
    TransportRequest(
      id: _string(map['id']),
      clientName: _string(map['clientName']),
      kind: _enumByName(RequestKind.values, map['kind'], RequestKind.now),
      vehicle: _enumByName(
        VehicleType.values,
        map['vehicle'],
        VehicleType.jumbo,
      ),
      pickup: geoPointFromMap(_map(map['pickup'])),
      dropoff: geoPointFromMap(_map(map['dropoff'])),
      when: _dateTime(map['when']) ?? DateTime.now(),
      note: _stringOrNull(map['note']),
      status: _enumByName(
        RequestStatus.values,
        map['status'],
        RequestStatus.open,
      ),
      offersCount: _int(map['offersCount']),
    );

/// سجل الطلب زي ما بيتخزن: بيانات الطلب + بتاع مين + ترتيبه في القايمة.
Map<String, dynamic> transportRequestRecord(
  TransportRequest request, {
  required bool mine,
  required int seq,
}) => <String, dynamic>{
  ...request.toMap(),
  HiveBoxes.mineKey: mine,
  HiveBoxes.seqKey: seq,
};

// ————————————————————————— العروض —————————————————————————

extension OfferMap on Offer {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'requestId': requestId,
    'captainId': captainId,
    'captainName': captainName,
    'captainRating': captainRating,
    'price': price,
    'distanceKm': distanceKm,
    'etaMinutes': etaMinutes,
    'note': note,
    'status': status.name,
  };
}

Offer offerFromMap(Map<dynamic, dynamic> map) => Offer(
  id: _string(map['id']),
  requestId: _string(map['requestId']),
  captainId: _string(map['captainId']),
  captainName: _string(map['captainName']),
  captainRating: _double(map['captainRating']),
  price: _int(map['price']),
  distanceKm: _double(map['distanceKm']),
  etaMinutes: _int(map['etaMinutes']),
  note: _stringOrNull(map['note']),
  status: _enumByName(OfferStatus.values, map['status'], OfferStatus.pending),
);

/// سجل العرض زي ما بيتخزن: بيانات العرض + بعته الكابتن المسجل + ترتيبه.
Map<String, dynamic> offerRecord(
  Offer offer, {
  required bool mine,
  required int seq,
}) => <String, dynamic>{
  ...offer.toMap(),
  HiveBoxes.mineKey: mine,
  HiveBoxes.seqKey: seq,
};

// ————————————————————————— الرحلات والتقييمات —————————————————————————

extension TripMap on Trip {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'requestId': requestId,
    'offerId': offerId,
    'clientName': clientName,
    'captainName': captainName,
    'from': from,
    'to': to,
    'when': when.toIso8601String(),
    'price': price,
    'step': step.name,
  };
}

Trip tripFromMap(Map<dynamic, dynamic> map) => Trip(
  id: _string(map['id']),
  requestId: _string(map['requestId']),
  offerId: _string(map['offerId']),
  clientName: _string(map['clientName']),
  captainName: _string(map['captainName']),
  from: _string(map['from']),
  to: _string(map['to']),
  when: _dateTime(map['when']) ?? DateTime.now(),
  price: _int(map['price']),
  step: _enumByName(TripStep.values, map['step'], TripStep.agreed),
);

extension RatingMap on Rating {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'tripId': tripId,
    'fromRole': fromRole.name,
    'stars': stars,
    'tags': tags,
    'comment': comment,
    'createdAt': createdAt?.toIso8601String(),
  };
}

Rating ratingFromMap(Map<dynamic, dynamic> map) => Rating(
  id: _string(map['id']),
  tripId: _string(map['tripId']),
  fromRole: _enumByName(
    RatingRole.values,
    map['fromRole'],
    RatingRole.client,
  ),
  stars: _int(map['stars']),
  tags: _stringList(map['tags']),
  comment: _stringOrNull(map['comment']),
  createdAt: _dateTime(map['createdAt']),
);

// ————————————————————————— الإشعارات —————————————————————————

extension AppNotificationMap on AppNotification {
  Map<String, dynamic> toMap() => <String, dynamic>{
    'id': id,
    'title': title,
    'body': body,
    'createdAt': createdAt.toIso8601String(),
    'read': read,
    'route': route,
  };
}

AppNotification appNotificationFromMap(Map<dynamic, dynamic> map) =>
    AppNotification(
      id: _string(map['id']),
      title: _string(map['title']),
      body: _string(map['body']),
      createdAt: _dateTime(map['createdAt']) ?? DateTime.now(),
      read: _bool(map['read']),
      route: _stringOrNull(map['route']),
    );

// ————————————————————————— سجلات فيها بتاع مين وترتيب —————————————————————————

/// هل السجل ده بتاع الحساب المسجل على الجهاز؟
bool recordIsMine(Map<dynamic, dynamic> record) =>
    record[HiveBoxes.mineKey] == true;

/// ترتيب السجل في القايمة.
int recordSeq(Map<dynamic, dynamic> record) {
  final dynamic value = record[HiveBoxes.seqKey];
  return value is int ? value : 0;
}

// ————————————————————————— قراية آمنة —————————————————————————

Map<dynamic, dynamic> _map(dynamic value) =>
    value is Map ? value : <dynamic, dynamic>{};

String _string(dynamic value) => value is String ? value : '';

String? _stringOrNull(dynamic value) {
  if (value is! String || value.isEmpty) return null;
  return value;
}

int _int(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return 0;
}

double _double(dynamic value) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  return 0;
}

bool _bool(dynamic value) => value is bool ? value : false;

DateTime? _dateTime(dynamic value) {
  if (value is String) return DateTime.tryParse(value);
  return null;
}

List<String> _stringList(dynamic value) {
  if (value is! List) return const <String>[];
  return <String>[
    for (final dynamic item in value)
      if (item is String) item,
  ];
}

/// لو الاسم مش معروف (بيانات قديمة أو عضو اتشال) بيرجع [fallback].
T _enumByName<T extends Enum>(List<T> values, dynamic name, T fallback) {
  if (name is String) {
    for (final T value in values) {
      if (value.name == name) return value;
    }
  }
  return fallback;
}
