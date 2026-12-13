/// مين اللي بيقيّم.
enum RatingRole {
  client('العميل'),
  captain('الكابتن');

  const RatingRole(this.label);

  final String label;
}

/// تقييم بعد الرحلة (العميل يقيّم الكابتن والكابتن يقيّم العميل).
class Rating {
  const Rating({
    required this.id,
    required this.tripId,
    required this.fromRole,
    required this.stars,
    this.tags = const <String>[],
    this.comment,
    this.createdAt,
  });

  final String id;
  final String tripId;
  final RatingRole fromRole;
  final int stars;
  final List<String> tags;
  final String? comment;
  final DateTime? createdAt;
}
