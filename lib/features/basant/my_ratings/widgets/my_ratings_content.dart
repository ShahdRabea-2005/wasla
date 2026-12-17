import 'package:flutter/material.dart';

class MyRatingsScreenContent extends StatelessWidget {
  const MyRatingsScreenContent({super.key});

  static const Color navyColor = Color(0xFF142B4A);
  static const Color skyBlueColor = Color(0xFF36B7E9);
  static const Color cardColor = Colors.white;
  static const Color mutedTextColor = Color(0xFF6B7280);
  static const Color borderColor = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context) {
    final topTags = [
      ('العنوان واضح', 7),
      ('تعامل محترم', 6),
      ('الدفع سريع', 4),
    ];

    final recentRatings = [
      (
        timeAgo: 'منذ ٣ أيام',
        stars: 5,
        tags: ['العنوان واضح', 'تعامل محترم'],
      ),
      (
        timeAgo: 'منذ ١٢ يوم',
        stars: 4,
        tags: ['الدفع سريع'],
      ),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: borderColor),
            ),
            child: Column(
              children: const [
                Text(
                  '٤,٨',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: navyColor,
                    height: 1.1,
                  ),
                ),
                SizedBox(height: 8),
                _RatingStarsRow(rating: 4.8, size: 20),
                SizedBox(height: 6),
                Text(
                  'من ١٢ تقييم',
                  style: TextStyle(
                    fontSize: 13,
                    color: mutedTextColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: borderColor, height: 1),
          const SizedBox(height: 16),
          const Text(
            'أكثر الوسوم',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: navyColor,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: topTags
                .map(
                  (item) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: borderColor),
                    ),
                    child: Text(
                      '${item.$1} · ${item.$2}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: navyColor,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          const Divider(color: borderColor, height: 1),
          const SizedBox(height: 16),
          const Text(
            'آخر التقييمات',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: navyColor,
            ),
          ),
          const SizedBox(height: 10),
          ...recentRatings.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.timeAgo,
                        style: const TextStyle(
                          fontSize: 12,
                          color: mutedTextColor,
                        ),
                      ),
                      _RatingStarsRow(rating: item.stars.toDouble(), size: 16),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.tags.join(' · '),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: navyColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 2, left: 6),
                child: Icon(
                  Icons.info_outline,
                  size: 15,
                  color: mutedTextColor,
                ),
              ),
              Expanded(
                child: Text(
                  'التعليق النصي اختياري عند التقييم، ظهوره للعامة قرار مفتوح (هنا بيتعرض الوسوم بس).',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: mutedTextColor,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RatingStarsRow extends StatelessWidget {
  final double rating;
  final double size;

  const _RatingStarsRow({required this.rating, required this.size});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starNumber = index + 1;
        final isFilled = rating >= starNumber - 0.3;
        return Icon(
          isFilled ? Icons.star_rounded : Icons.star_border_rounded,
          size: size,
          color: isFilled
              ? MyRatingsScreenContent.skyBlueColor
              : const Color(0xFFCBD5E1),
        );
      }),
    );
  }
}
