import '../local/box_records.dart';
import '../local/hive_boxes.dart';
import '../local/local_box.dart';
import '../local/local_store.dart';
import '../local/model_maps.dart';
import '../models/offer.dart';

/// عروض الكباتن على الطلبات.
abstract class OffersRepository {
  /// العروض على طلب معيّن (شاشة عروض الكباتن).
  List<Offer> forRequest(String requestId);

  /// العروض اللي الكابتن الحالي بعتها (شاشة عروضي).
  List<Offer> mine();

  void add(Offer offer);

  void update(Offer offer);
}

/// نفس الواجهة، بس فوق صندوق Hive: العروض بتفضل محفوظة على الجهاز.
class HiveOffersRepository implements OffersRepository {
  LocalBox get _box => LocalStore.instance.box(HiveBoxes.offers);

  @override
  List<Offer> forRequest(String requestId) {
    final List<Map<dynamic, dynamic>> records = recordsOf(_box)
        .where((Map<dynamic, dynamic> record) => record['requestId'] == requestId)
        .toList(growable: false);
    final List<Offer> offers = <Offer>[
      for (final Map<dynamic, dynamic> record in records) offerFromMap(record),
    ];
    offers.sort((Offer a, Offer b) {
      final int byPrice = a.price.compareTo(b.price);
      return byPrice != 0 ? byPrice : a.id.compareTo(b.id);
    });
    return offers;
  }

  @override
  List<Offer> mine() {
    final List<Map<dynamic, dynamic>> records = recordsOf(_box)
        .where(recordIsMine)
        .toList(growable: false);
    records.sort(
      (Map<dynamic, dynamic> a, Map<dynamic, dynamic> b) =>
          recordSeq(a).compareTo(recordSeq(b)),
    );
    return <Offer>[
      for (final Map<dynamic, dynamic> record in records) offerFromMap(record),
    ];
  }

  @override
  void add(Offer offer) {
    final LocalBox box = _box;
    box.put(offer.id, offerRecord(offer, mine: true, seq: nextSeqAtBack(box)));
  }

  @override
  void update(Offer offer) {
    final LocalBox box = _box;
    final dynamic existing = box.get(offer.id);
    if (existing is! Map) return;
    box.put(
      offer.id,
      offerRecord(
        offer,
        mine: recordIsMine(existing),
        seq: recordSeq(existing),
      ),
    );
  }
}
