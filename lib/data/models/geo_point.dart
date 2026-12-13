/// نقطة على الخريطة: نص العنوان + إحداثيات يدوية (مفيش خرائط حقيقية في الـ MVP).
class GeoPoint {
  const GeoPoint({required this.text, required this.lat, required this.lng});

  final String text;
  final double lat;
  final double lng;

  GeoPoint copyWith({String? text, double? lat, double? lng}) {
    return GeoPoint(
      text: text ?? this.text,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
    );
  }
}
