import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../core/widgets/w_field.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../core/widgets/w_stars.dart';
import '../../shared/accept_draft.dart';
import '../../shared/captain_avatar.dart';

/// جسم شاشة «تقييم الكابتن» (٢٫٨ · عميل): نجوم · وسوم · تعليق اختياري ·
/// رابط الإبلاغ عن مشكلة. زرار الإرسال مقفول لحد ما العميل يختار نجمة.
class RateCaptainScreenContent extends StatefulWidget {
  const RateCaptainScreenContent({super.key});

  @override
  State<RateCaptainScreenContent> createState() =>
      _RateCaptainScreenContentState();
}

class _RateCaptainScreenContentState extends State<RateCaptainScreenContent> {
  static const List<String> _tags = <String>[
    'ملتزم بالمواعيد',
    'عربية نظيفة',
    'تعامل محترم',
    'حافظ على العفش',
  ];

  RatingTarget? _target;
  int _stars = 0;
  final Set<String> _selectedTags = <String>{};
  final TextEditingController _comment = TextEditingController();

  @override
  void initState() {
    super.initState();
    _target = AcceptDraft.instance.ratingTarget();
  }

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (!_selectedTags.add(tag)) _selectedTags.remove(tag);
    });
  }

  void _submit() {
    final RatingTarget? target = _target;
    if (target == null || _stars == 0) return;

    AcceptDraft.instance.submitRating(
      target: target,
      stars: _stars,
      tags: <String>[
        for (final String tag in _tags)
          if (_selectedTags.contains(tag)) tag,
      ],
      comment: _comment.text,
    );
    AcceptDraft.instance.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم إرسال تقييمك، شكرًا!')));
    AppNav.reset(context, AppRoutes.clientHome);
  }

  void _reportIssue() {
    // مفيش شاشة إبلاغ في الـ٢٧ شاشة، فبنأكد الاستلام برسالة لحد ما تتحدد.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('وصلنا بلاغك، هنتواصل معاك قريب')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final RatingTarget? target = _target;

    if (target == null) {
      return const Padding(
        padding: EdgeInsets.only(top: 40),
        child: WEmptyState(
          icon: 'star',
          title: 'مفيش رحلة تتقيّم',
          body: 'بعد ما رحلتك تخلص هتقدر تقيّم الكابتن من هنا.',
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const SizedBox(height: 8),
        Center(
          child: CaptainAvatar(
            name: target.captainName,
            size: 76,
            withRing: true,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          target.captainName,
          textAlign: TextAlign.center,
          style: AppText.screenTitle,
        ),
        const SizedBox(height: 2),
        const Text(
          'إزاي كانت الرحلة؟',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        Center(
          child: WStars(
            value: _stars,
            onChanged: (int value) => setState(() => _stars = value),
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final String tag in _tags)
              _ChoiceTag(
                label: tag,
                selected: _selectedTags.contains(tag),
                onTap: () => _toggleTag(tag),
              ),
          ],
        ),
        const SizedBox(height: 22),
        WField(
          label: 'تعليق (اختياري)',
          hint: 'احكيلنا عن الرحلة…',
          controller: _comment,
          maxLines: 3,
        ),
        const SizedBox(height: 10),
        Center(
          child: TextButton.icon(
            onPressed: _reportIssue,
            icon: const WaslaIcon('alert', size: 18, color: AppColors.navy),
            label: Text(
              'الإبلاغ عن مشكلة',
              style: AppText.label.copyWith(
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        WButton(
          label: 'إرسال التقييم',
          onPressed: _stars > 0 ? _submit : null,
        ),
      ],
    );
  }
}

/// وسم قابل للاختيار (ممكن أكتر من واحد).
class _ChoiceTag extends StatelessWidget {
  const _ChoiceTag({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.sky100 : AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.pill),
            border: Border.all(
              color: selected ? AppColors.sky : AppColors.border,
              width: AppSizes.fieldBorder,
            ),
          ),
          child: Text(
            label,
            style: AppText.label.copyWith(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
