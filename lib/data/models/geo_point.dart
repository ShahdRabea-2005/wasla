/// نقطة على الخريطة: نص العنوان + إحداثيات يدوية (مفيش خرائط حقيقية في الـ MVP).
class GeoPoint {
  const GeoPoint({
    required this.text,
    required this.lat,
    required this.lng,
    String? label,
  }) : _label = label;

  final String text;
  final double lat;
  final double lng;
  final String? _label;

  String get label {
    final String? value = _label;
    if (value != null && value.trim().isNotEmpty) {
      return value;
    }
    return text;
  }

  GeoPoint copyWith({
    String? text,
    double? lat,
    double? lng,
    String? label,
  }) {
    return GeoPoint(
      text: text ?? this.text,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      label: label ?? _label,
    );
  }
}
