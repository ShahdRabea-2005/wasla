import 'vehicle_type.dart';

/// حالة حساب الكابتن عند الإدارة.
enum CaptainStatus {
  pending('قيد المراجعة'),
  verified('موثّق');

  const CaptainStatus(this.label);

  final String label;
}

/// حساب الكابتن. بيانات التوثيق حساسة وبتراجع من الإدارة فقط.
class Captain {
  const Captain({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    required this.vehicle,
    this.email,
    this.nationalId,
    this.vehicleLicenseNo,
    this.vehicleModel,
    this.plateImagePath,
    this.status = CaptainStatus.pending,
    this.rating = 0,
    this.tripsCount = 0,
    this.online = false,
  });

  final String id;
  final String name;
  final String phone;
  final String address;
  final VehicleType vehicle;
  final String? email;

  /// الرقم القومي — للإدارة فقط، مبيظهرش للعميل.
  final String? nationalId;

  /// رقم الرخصة.
  final String? vehicleLicenseNo;

  /// موديل العربية.
  final String? vehicleModel;

  /// مسار صورة اللوحة (ملف محلي).
  final String? plateImagePath;

  final CaptainStatus status;
  final double rating;
  final int tripsCount;

  /// مفتاح الاستعداد في الرئيسية.
  final bool online;

  Captain copyWith({
    String? name,
    String? phone,
    String? address,
    String? email,
    VehicleType? vehicle,
    CaptainStatus? status,
    double? rating,
    int? tripsCount,
    bool? online,
  }) {
    return Captain(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      vehicle: vehicle ?? this.vehicle,
      email: email ?? this.email,
      nationalId: nationalId,
      vehicleLicenseNo: vehicleLicenseNo,
      vehicleModel: vehicleModel,
      plateImagePath: plateImagePath,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      tripsCount: tripsCount ?? this.tripsCount,
      online: online ?? this.online,
    );
  }
}
