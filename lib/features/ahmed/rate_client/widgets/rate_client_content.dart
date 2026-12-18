import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';

/// جسم شاشة «تقييم العميل» (٣٫٧ • كابتن): نجوم • وسوم • تعليق اختياري
class RateClientScreenContent extends StatefulWidget {
  const RateClientScreenContent({super.key});

  @override
  State<RateClientScreenContent> createState() =>
      _RateClientScreenContentState();
}

class _RateClientScreenContentState extends State<RateClientScreenContent> {
  static const List<String> _tags = [
    'ملتزم بالمواعيد',
    'تعامل محترم',
    'العنوان واضح',
    'الدفع سريع',
  ];

  int _selectedStars = 0;
  final Set<String> _selectedTags = {};
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags.remove(tag);
      } else {
        _selectedTags.add(tag);
      }
    });
  }

  void _submitRating() {
    if (_selectedStars == 0) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم إرسال تقييمك بنجاح')),
    );
  }

  void _reportIssue() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم استلام بلاغك، هنتواصل معاك قريب')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canSubmit = _selectedStars > 0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 8),
        Center(
          child: Container(
            width: 78,
            height: 78,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.navy, width: 1.5),
            ),
            child: Container(
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.navy,
                shape: BoxShape.circle,
              ),
              child: Text(
                'م',
                style: AppText.label.copyWith(
                  color: AppColors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'منى حسن',
          textAlign: TextAlign.center,
          style: AppText.label.copyWith(
            color: AppColors.navy,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'إزاي كانت الرحلة؟',
          textAlign: TextAlign.center,
          style: AppText.label.copyWith(
            color: AppColors.navy.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            final starNumber = index + 1;
            final isFilled = starNumber <= _selectedStars;
            return IconButton(
              onPressed: () => setState(() => _selectedStars = starNumber),
              iconSize: 38,
              padding: const EdgeInsets.symmetric(horizontal: 4),
              constraints: const BoxConstraints(),
              icon: Icon(
                isFilled ? Icons.star_rounded : Icons.star_border_rounded,
                color: isFilled ? AppColors.sky : AppColors.border,
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: _tags.map((tag) {
            final selected = _selectedTags.contains(tag);
            return GestureDetector(
              onTap: () => _toggleTag(tag),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.sky.withValues(alpha: 0.14)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: selected ? AppColors.sky : AppColors.border,
                    width: AppSizes.fieldBorder,
                  ),
                ),
                child: Text(
                  tag,
                  style: AppText.label.copyWith(
                    color: AppColors.navy,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _commentController,
          maxLines: 3,
          textDirection: TextDirection.rtl,
          style: AppText.label.copyWith(color: AppColors.navy),
          decoration: InputDecoration(
            hintText: 'تعليق (اختياري)',
            hintStyle: AppText.label.copyWith(
              color: AppColors.navy.withValues(alpha: 0.45),
            ),
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.all(14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: AppColors.border,
                width: AppSizes.fieldBorder,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: AppColors.sky,
                width: AppSizes.fieldBorder,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: TextButton.icon(
            onPressed: _reportIssue,
            icon: const Icon(
              Icons.warning_amber_rounded,
              size: 18,
              color: AppColors.navy,
            ),
            label: Text(
              'الإبلاغ عن مشكلة',
              style: AppText.label.copyWith(
                color: AppColors.navy,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: canSubmit ? _submitRating : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.navy,
              disabledBackgroundColor: AppColors.border,
              foregroundColor: AppColors.white,
              disabledForegroundColor: AppColors.navy.withValues(alpha: 0.45),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'إرسال التقييم',
              style: AppText.label.copyWith(
                color: canSubmit
                    ? AppColors.white
                    : AppColors.navy.withValues(alpha: 0.45),
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}