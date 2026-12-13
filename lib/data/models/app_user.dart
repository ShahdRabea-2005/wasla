/// حساب العميل (مستخدم).
class AppUser {
  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.address,
    this.email,
  });

  final String id;
  final String name;

  /// الموبايل لاتيني زي ما هو.
  final String phone;

  /// عنوان مكتوب بالإيد، مفيش عناوين محفوظة.
  final String address;
  final String? email;

  AppUser copyWith({
    String? name,
    String? phone,
    String? address,
    String? email,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      email: email ?? this.email,
    );
  }
}
