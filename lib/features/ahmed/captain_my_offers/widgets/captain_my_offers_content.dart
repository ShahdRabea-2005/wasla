import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «عروضي»: تابات الحالة + كروت العروض + الحالة الفاضية.
class MyOffersScreenContent extends StatefulWidget {
  const MyOffersScreenContent({super.key});

  @override
  State<MyOffersScreenContent> createState() => _MyOffersScreenContentState();
}

class _Offer {
  const _Offer({
    required this.status,
    required this.from,
    required this.to,
    required this.time,
    required this.price,
  });

  final int status; // 0 بانتظار الرد، 1 مقبولة، 2 اتلغت
  final String from;
  final String to;
  final String time;
  final String price;
}

class _MyOffersScreenContentState extends State<MyOffersScreenContent> {
  static const List<String> _tabs = ['بانتظار الرد', 'مقبولة', 'اتلغت'];

  // بيانات تجريبية مؤقتة لحد ما نربط البيانات الحقيقية.
  static const List<_Offer> _offers = [
    _Offer(
      status: 1,
      from: 'مدينة السادات - الحي السابع',
      to: 'منوف',
      time: 'بكرة ٩:٠٠ ص',
      price: '١٥٠ ج.م',
    ),
  ];

  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    final List<_Offer> visible =
        _offers.where((o) => o.status == _selected).toList();

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              for (int i = 0; i < _tabs.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: _TabChip(
                    label: _tabs[i],
                    selected: i == _selected,
                    onTap: () => setState(() => _selected = i),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 20),
          if (visible.isEmpty)
            const SizedBox(
              height: 360,
              child: WEmptyState(
                icon: 'list',
                title: 'مفيش عروض هنا',
                body: 'قدم عرض من الرئيسية وهيظهر هنا.',
              ),
            )
          else
            for (final _Offer offer in visible) ...[
              _OfferCard(offer: offer),
              const SizedBox(height: 12),
            ],
        ],
      ),
    );
  }
}

class _TabChip extends StatelessWidget {
  const _TabChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: AppSizes.minTouch,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.sky100 : AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.r14),
          border: Border.all(
            color: selected ? AppColors.sky : AppColors.border,
            width: AppSizes.fieldBorder,
          ),
        ),
        child: Text(label, style: AppText.label),
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({required this.offer});

  final _Offer offer;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardPaddingH,
        vertical: AppSizes.cardPaddingV,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(offer.time, style: AppText.hint),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.successBg,
                  borderRadius: BorderRadius.circular(AppSizes.pill),
                ),
                child: Text(
                  'مقبول',
                  style: AppText.tag.copyWith(color: AppColors.success),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(offer.from, style: AppText.row),
          const SizedBox(height: 4),
          Text(offer.to, style: AppText.row),
          const SizedBox(height: 10),
          Text(offer.price, style: AppText.section),
        ],
      ),
    );
  }
}