import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_stars.dart';
import '../../../../core/widgets/w_tag.dart';

class CaptainAccountContent extends StatelessWidget {
  const CaptainAccountContent({
    super.key,
    this.name = 'محمود السيد',
    this.phone = '01112223344',
    this.rating = 4.8,
    this.ratingCount = 54,
    this.isVerified = true,
    this.vehicleType = 'جامبو نص نقل',
    this.vehicleModel = 'جامبو ٢٠١٨',
    this.nationalIdMasked = '٣٠٥••••••••١٨٩',
    this.onOpenVehicleDocs,
    this.onEditProfile,
    this.onOpenRatings,
    this.onLogout,
  });

  final String name;
  final String phone;
  final double rating;
  final int ratingCount;
  final bool isVerified;
  final String vehicleType;
  final String vehicleModel;
  final String nationalIdMasked;
  final VoidCallback? onOpenVehicleDocs;
  final VoidCallback? onEditProfile;
  final VoidCallback? onOpenRatings;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isNotEmpty ? name.trim().characters.first : 'م';

    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.cardPaddingV),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: AppColors.navy,
                  child: Text(
                    initial,
                    style: AppText.hero.copyWith(color: AppColors.white),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  name,
                  style: AppText.screenTitle.copyWith(color: AppColors.navy),
                ),
                const SizedBox(height: 4),
                Text(phone, style: AppText.body),
                const SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const WTag(label: 'كابتن'),
                    const SizedBox(width: 8),
                    WStars(value: rating.round(), size: 14),
                    const SizedBox(width: 6),
                    Text('($ratingCount)', style: AppText.hint),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          WCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'بيانات العربية والتوثيق',
                        style: AppText.section,
                      ),
                    ),
                    isVerified
                        ? const WTag.success(label: 'موثق')
                        : const WTag.warning(label: 'قيد المراجعة'),
                  ],
                ),
                const SizedBox(height: 12),
                _InfoRow(label: 'نوع العربية', value: vehicleType),
                _InfoRow(label: 'الموديل', value: vehicleModel),
                _InfoRow(label: 'الرقم القومي', value: nationalIdMasked),
                const SizedBox(height: 8),
                Text(
                  'بيانات الوثائق مش بتظهر لأي عميل',
                  style: AppText.hint,
                ),
                const SizedBox(height: 12),
                WButton(
                  label: 'بيانات العربية والتوثيق',
                  onPressed: onOpenVehicleDocs ?? () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          WCard(
            child: Column(
              children: [
                _NavTile(
                  icon: Icons.edit_outlined,
                  title: 'تعديل البيانات',
                  onTap: onEditProfile ?? () {},
                ),
                const Divider(height: 1, color: AppColors.hair),
                _NavTile(
                  icon: Icons.star_border,
                  title: 'تقييماتي',
                  onTap: onOpenRatings ?? () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onLogout ?? () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red.shade700,
                side: BorderSide(color: Colors.red.shade700),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.cardRadius),
                ),
              ),
              child: Text('تسجيل الخروج', style: AppText.row),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppText.body)),
          Text(value, style: AppText.row),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: AppColors.navy),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: AppText.row)),
            const Icon(Icons.chevron_left, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
