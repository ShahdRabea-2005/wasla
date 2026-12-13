/// حالة العرض.
enum OfferStatus {
  pending('بانتظار الرد'),
  accepted('مقبول'),
  lost('مرفوض');

  const OfferStatus(this.label);

  final String label;
}

/// عرض سعر من كابتن على طلب.
class Offer {
  const Offer({
    required this.id,
    required this.requestId,
    required this.captainId,
    required this.captainName,
    required this.captainRating,
    required this.price,
    required this.distanceKm,
    required this.etaMinutes,
    this.note,
    this.status = OfferStatus.pending,
  });

  final String id;
  final String requestId;
  final String captainId;
  final String captainName;
  final double captainRating;

  /// السعر بالجنيه (رقم صحيح).
  final int price;
  final double distanceKm;
  final int etaMinutes;
  final String? note;
  final OfferStatus status;

  Offer copyWith({OfferStatus? status}) {
    return Offer(
      id: id,
      requestId: requestId,
      captainId: captainId,
      captainName: captainName,
      captainRating: captainRating,
      price: price,
      distanceKm: distanceKm,
      etaMinutes: etaMinutes,
      note: note,
      status: status ?? this.status,
    );
  }
}
