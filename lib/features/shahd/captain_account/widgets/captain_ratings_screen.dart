import 'package:flutter/material.dart';
import 'package:wasla/core/theme/app_colors.dart';
import 'package:wasla/core/theme/app_sizes.dart';
import 'package:wasla/core/theme/app_typography.dart';
import 'package:wasla/core/widgets/w_card.dart';
import 'package:wasla/core/widgets/w_screen.dart';
import 'package:wasla/core/widgets/w_stars.dart';

class CaptainRatingsScreen extends StatelessWidget {
  const CaptainRatingsScreen({super.key, this.avg = 4.8, this.count = 54});

  final double avg;
  final int count;

  static const _tags = [
    ('ملتزم بالميعاد · ٣٨', Icons.schedule_outlined),
    ('تعامل محترم · ٣١', Icons.thumb_up_outlined),
    ('عربية نضيفة · ٢٢', Icons.cleaning_services_outlined),
    ('حافظ على العفش · ١٩', Icons.verified_user_outlined),
  ];

  static const _reviews = [
    (5, 'منذ يومين', 'ملتزم بالميعاد - تعامل محترم'),
    (5, 'منذ ٥ أيام', 'حافظ على العفش'),
    (4, 'منذ أسبوع', 'عربية نضيفة'),
  ];

  @override
  Widget build(BuildContext context) {
    return WScreen(
      title: 'تقييماتي',
      scroll: false,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: AppSizes.cardPaddingV),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              WCard(
                child: Column(
                  children: [
                    Text(
                      '٤,٨',
                      style: AppText.hero.copyWith(color: AppColors.navy),
                    ),
                    const SizedBox(height: 4),
                    WStars(value: avg.round(), size: 22),
                    const SizedBox(height: 4),
                    Text('من $count تقييم', style: AppText.hint),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('أكثر الوسوم', style: AppText.section),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (label, icon) in _tags)
                    Chip(
                      avatar: Icon(icon, size: 16, color: AppColors.sky),
                      label: Text(label, style: AppText.row),
                      backgroundColor: AppColors.white,
                      side: const BorderSide(color: AppColors.hair),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text('آخر التقييمات', style: AppText.section),
              const SizedBox(height: 8),
              for (final (stars, time, text) in _reviews)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: WCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            WStars(value: stars, size: 16),
                            const Spacer(),
                            Text(time, style: AppText.hint),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(text, style: AppText.body),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
