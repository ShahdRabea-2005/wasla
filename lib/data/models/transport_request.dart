import 'geo_point.dart';
import 'vehicle_type.dart';

/// نوع الطلب: حالي أو مجدول.
enum RequestKind {
  now('حالي'),
  scheduled('آجل');

  const RequestKind(this.label);

  final String label;
}

/// حالات الطلب (٤ حالات في الـ MVP).
enum RequestStatus {
  open('مفتوح'),
  confirmed('مؤكد'),
  inProgress('جاري'),
  completed('مكتمل'),
  cancelled('ملغي');

  const RequestStatus(this.label);

  final String label;
}

/// طلب نقل.
class TransportRequest {
  const TransportRequest({
    required this.id,
    required this.clientName,
    required this.kind,
    required this.vehicle,
    required this.pickup,
    required this.dropoff,
    required this.when,
    this.note,
    this.status = RequestStatus.open,
    this.offersCount = 0,
  });

  final String id;
  final String clientName;
  final RequestKind kind;
  final VehicleType vehicle;
  final GeoPoint pickup;
  final GeoPoint dropoff;
  final DateTime when;
  final String? note;
  final RequestStatus status;

  /// عدد العروض الواصلة (بيتحسب من الـ repository في التطبيق الحقيقي).
  final int offersCount;

  TransportRequest copyWith({
    RequestStatus? status,
    int? offersCount,
    DateTime? when,
    String? note,
  }) {
    return TransportRequest(
      id: id,
      clientName: clientName,
      kind: kind,
      vehicle: vehicle,
      pickup: pickup,
      dropoff: dropoff,
      when: when ?? this.when,
      note: note ?? this.note,
      status: status ?? this.status,
      offersCount: offersCount ?? this.offersCount,
    );
  }
}
