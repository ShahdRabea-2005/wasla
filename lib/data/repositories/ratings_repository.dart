import '../local/box_records.dart';
import '../local/hive_boxes.dart';
import '../local/local_store.dart';
import '../local/model_maps.dart';
import '../models/rating.dart';

/// التقييمات بعد الرحلات.
abstract class RatingsRepository {
  List<Rating> all();

  List<Rating> forRole(RatingRole role);

  void add(Rating rating);
}

/// نفس الواجهة، بس فوق صندوق Hive: التقييمات بتفضل محفوظة على الجهاز.
class HiveRatingsRepository implements RatingsRepository {
  @override
  List<Rating> all() {
    final List<Rating> items = <Rating>[
      for (final Map<dynamic, dynamic> record
          in recordsOf(LocalStore.instance.box(HiveBoxes.ratings)))
        ratingFromMap(record),
    ];
    // الأحدث الأول.
    items.sort((Rating a, Rating b) {
      final DateTime left = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final DateTime right =
          b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return right.compareTo(left);
    });
    return items;
  }

  @override
  List<Rating> forRole(RatingRole role) =>
      all().where((Rating rating) => rating.fromRole == role).toList();

  @override
  void add(Rating rating) {
    LocalStore.instance.box(HiveBoxes.ratings).put(rating.id, rating.toMap());
  }
}
