/// أنواع العربيات اللي الكابتن بيشتغل بيها (من شاشة طلب نقل جديد).
enum VehicleType {
  jumbo('جامبو'),
  dababa('دبابة');

  const VehicleType(this.label);

  final String label;
}
