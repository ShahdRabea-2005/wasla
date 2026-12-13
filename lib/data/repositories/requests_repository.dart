import '../local/box_records.dart';
import '../local/hive_boxes.dart';
import '../local/local_box.dart';
import '../local/local_store.dart';
import '../local/model_maps.dart';
import '../models/transport_request.dart';

/// طلبات النقل. في التطبيق الحقيقي بتبقى هي نفسها نداءات الـ API.
abstract class RequestsRepository {
  List<TransportRequest> all();

  /// طلبات العميل الحالي.
  List<TransportRequest> mine();

  /// الطلبات المفتوحة اللي الكابتن بيشوفها.
  List<TransportRequest> open();

  TransportRequest? byId(String id);

  TransportRequest? active();

  void add(TransportRequest request);

  void update(TransportRequest request);
}

/// نفس الواجهة، بس فوق صندوق Hive: الطلبات بتفضل محفوظة على الجهاز.
class HiveRequestsRepository implements RequestsRepository {
  LocalBox get _box => LocalStore.instance.box(HiveBoxes.requests);

  @override
  List<TransportRequest> all() => _read(_sorted());

  @override
  List<TransportRequest> mine() => _read(
    _sorted().where(recordIsMine).toList(growable: false),
  );

  @override
  List<TransportRequest> open() => _read(
    _sorted()
        .where((Map<dynamic, dynamic> record) => !recordIsMine(record))
        .toList(growable: false),
  );

  @override
  TransportRequest? byId(String id) {
    final dynamic record = _box.get(id);
    return record is Map ? transportRequestFromMap(record) : null;
  }

  @override
  TransportRequest? active() {
    for (final TransportRequest request in mine()) {
      if (request.status == RequestStatus.open ||
          request.status == RequestStatus.confirmed ||
          request.status == RequestStatus.inProgress) {
        return request;
      }
    }
    return null;
  }

  @override
  void add(TransportRequest request) {
    final LocalBox box = _box;
    box.put(
      request.id,
      transportRequestRecord(
        request,
        mine: true,
        seq: nextSeqAtFront(box),
      ),
    );
  }

  @override
  void update(TransportRequest request) {
    final LocalBox box = _box;
    final dynamic existing = box.get(request.id);
    if (existing is! Map) return;
    box.put(
      request.id,
      transportRequestRecord(
        request,
        mine: recordIsMine(existing),
        seq: recordSeq(existing),
      ),
    );
  }

  /// السجلات بترتيب القايمة ([recordSeq])، مش بترتيب المفاتيح.
  List<Map<dynamic, dynamic>> _sorted() {
    final List<Map<dynamic, dynamic>> records = recordsOf(_box);
    records.sort(
      (Map<dynamic, dynamic> a, Map<dynamic, dynamic> b) =>
          recordSeq(a).compareTo(recordSeq(b)),
    );
    return records;
  }

  List<TransportRequest> _read(List<Map<dynamic, dynamic>> records) =>
      <TransportRequest>[
        for (final Map<dynamic, dynamic> record in records)
          transportRequestFromMap(record),
      ];
}
