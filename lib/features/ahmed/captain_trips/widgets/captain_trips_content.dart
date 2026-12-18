import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_empty_state.dart';

/// جسم شاشة «رحلاتي» (٣٫٥ • كابتن): تبويب الجاية / السابقة • كروت الرحلات
class MyTripsScreenContent extends StatefulWidget {
  const MyTripsScreenContent({super.key});

  @override
  State<MyTripsScreenContent> createState() => _MyTripsScreenContentState();
}

class _MyTripsScreenContentState extends State<MyTripsScreenContent> {
  static const List<String> _tabs = ['الجاية', 'السابقة'];

  // 0: الجاية, 1: السابقة
  int _selectedTabIndex = 0;

  // بيانات تجريبية مطابقة للتصميم — نربطها بـ AppRepositories.trips بعد ما نشوف الموديل
  final List<_TripItem> _trips = const [
    _TripItem(
      isUpcoming: true,
      statusLabel: 'تم الاتفاق',
      dateLabel: 'بكرة ٩:٠٠ ص',
      from: 'مدينة السادات - الحي السابع',
      to: 'منوف',
      clientName: 'سارة محمد',
      price: '٦٥٠ ج.م',
    ),
  ];

  List<_TripItem> get _filteredTrips => _trips
      .where((trip) =>
          _selectedTabIndex == 0 ? trip.isUpcoming : !trip.isUpcoming)
      .toList();

  @override
  Widget build(BuildContext context) {
    final trips = _filteredTrips;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildTabs(),
        const SizedBox(height: 16),
        if (trips.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: WEmptyState(
              icon: 'truck',
              title: 'مفيش رحلات هنا',
              body: 'رحلاتك هتظهر هنا أول ما تتفق عليها.',
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: trips.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => _TripCard(trip: trips[index]),
          ),
      ],
    );
  }

  Widget _buildTabs() {
    return Row(
      children: List.generate(_tabs.length, (index) {
        final selected = index == _selectedTabIndex;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: index == 0 ? 8 : 0),
            child: GestureDetector(
              onTap: () => setState(() => _selectedTabIndex = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.sky.withValues(alpha: 0.14)
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected ? AppColors.sky : AppColors.border,
                    width: AppSizes.fieldBorder,
                  ),
                ),
                child: Text(
                  _tabs[index],
                  style: AppText.label.copyWith(
                    color: AppColors.navy,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _TripItem {
  const _TripItem({
    required this.isUpcoming,
    required this.statusLabel,
    required this.dateLabel,
    required this.from,
    required this.to,
    required this.clientName,
    required this.price,
  });

  final bool isUpcoming;
  final String statusLabel;
  final String dateLabel;
  final String from;
  final String to;
  final String clientName;
  final String price;
}

class _TripCard extends StatelessWidget {
  const _TripCard({required this.trip});

  final _TripItem trip;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
          width: AppSizes.fieldBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.sky.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.navy,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      trip.statusLabel,
                      style: AppText.label.copyWith(color: AppColors.navy),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                trip.dateLabel,
                style: AppText.label.copyWith(
                  color: AppColors.navy.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.navy, width: 2),
                      ),
                    ),
                    Container(
                      width: 1.5,
                      height: 22,
                      color: AppColors.border,
                    ),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.sky,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.from,
                      style: AppText.label.copyWith(
                        color: AppColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      trip.to,
                      style: AppText.label.copyWith(
                        color: AppColors.navy,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Icon(
                Icons.person_outline,
                size: 16,
                color: AppColors.navy.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 4),
              Text(
                trip.clientName,
                style: AppText.label.copyWith(
                  color: AppColors.navy.withValues(alpha: 0.65),
                ),
              ),
              const Spacer(),
              Text(
                trip.price,
                style: AppText.label.copyWith(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}