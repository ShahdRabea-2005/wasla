import '../local/box_records.dart';
import '../local/hive_boxes.dart';
import '../local/local_store.dart';
import '../local/model_maps.dart';
import '../models/trip.dart';

/// الرحلات المؤكدة.
abstract class TripsRepository {
  List<Trip> all();

  /// الرحلات الجارية (اللي لسه ما اتسلمتش).
  List<Trip> active();

  Trip? byId(String id);

  void update(Trip trip);
}

/// نفس الواجهة، بس فوق صندوق Hive: الرحلات بتفضل محفوظة على الجهاز.
class HiveTripsRepository implements TripsRepository {
  @override
  List<Trip> all() => <Trip>[
    for (final Map<dynamic, dynamic> record
        in recordsOf(LocalStore.instance.box(HiveBoxes.trips)))
      tripFromMap(record),
  ];

  @override
  List<Trip> active() => all()
      .where((Trip trip) => trip.step != TripStep.delivered)
      .toList(growable: false);

  @override
  Trip? byId(String id) {
    final dynamic record = LocalStore.instance.box(HiveBoxes.trips).get(id);
    return record is Map ? tripFromMap(record) : null;
  }

  @override
  void update(Trip trip) {
    LocalStore.instance.box(HiveBoxes.trips).put(trip.id, trip.toMap());
  }
}
