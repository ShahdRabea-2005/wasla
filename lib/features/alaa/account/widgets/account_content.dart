import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../core/widgets/w_stars.dart';
import '../../../../core/widgets/w_tag.dart';
import '../../../../data/models/app_user.dart';
import '../../../../data/models/rating.dart';
import '../../../../data/repositories/app_repositories.dart';

/// جسم شاشة «حسابي»: بطاقة العميل + صفوف تعديل البيانات وتقييماتي + تسجيل الخروج.
///
/// بيانات العميل بتقرأ من [AppRepositories.auth] بالجلسة الحالية (ومن غيرها
/// الملف المحفوظ على الجهاز)، والتقييم من تقييمات الكباتن المحفوظة — لو مفيش
/// تقييمات، السطر بيتخفى بدل ما نعرض رقم من عندنا. شاشات التعديل والتقييمات
/// وتأكيد الخروج بتاعت بسنت، وبتفتح بالـ routes الموجودة.
class AccountScreenContent extends StatefulWidget {
  const AccountScreenContent({super.key});

  @override
  State<AccountScreenContent> createState() => _AccountScreenContentState();
}

class _AccountScreenContentState extends State<AccountScreenContent> {
  /// العميل اللي داخل دلوقتي (null يعني مفيش جلسة ولا ملف محفوظ).
  AppUser? _user;

  /// متوسط تقييمات العميل اللي كتبها الكباتن — null يعني مفيش تقييمات.
  double? _rating;

  @override
  void initState() {
    super.initState();
    final Object? account = AppRepositories.auth.currentAccount;
    _user = account is AppUser ? account : AppRepositories.auth.clientProfile;

    final List<Rating> received =
        AppRepositories.ratings.forRole(RatingRole.captain);
    if (received.isNotEmpty) {
      final double total = received.fold<double>(
        0,
        (double sum, Rating rating) => sum + rating.stars,
      );
      _rating = total / received.length;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppUser? user = _user;
    if (user == null) {
      return const WEmptyState(
        icon: 'user',
        title: 'مفيش حساب مسجّل',
        body: 'سجّل الدخول الأول عشان تشوف بيانات حسابك.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildProfileCard(user),
        const SizedBox(height: 16),
        _buildRowsCard(),
        const SizedBox(height: 24),
        WButton(
          label: 'تسجيل الخروج',
          icon: 'logout',
          kind: WButtonKind.danger,
          onPressed: () => AppNav.push(context, AppRoutes.clientLogout),
        ),
      ],
    );
  }

  /// بطاقة البروفايل: أفاتور بأول حرف من الاسم + الاسم + الموبايل + النوع والتقييم.
  Widget _buildProfileCard(AppUser user) {
    return WCard(
      child: Row(
        children: <Widget>[
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.sky100,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: user.name.isEmpty
                ? const WaslaIcon('user', size: 24, color: AppColors.sky)
                : Text(
                    user.name.characters.first,
                    style: AppText.hero,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  user.name,
                  style: AppText.section,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  arPhone(user.phone),
                  style: AppText.rowSoft,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    const WTag(label: 'عميل'),
                    if (_rating != null) ...<Widget>[
                      const SizedBox(width: 8),
                      WStars(value: _rating!.round(), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        ar(_rating!.toStringAsFixed(1)),
                        style: AppText.tag,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// صفوف الحساب: تعديل البيانات وتقييماتي — شاشاتهم موجودة ومش متكررة هنا.
  Widget _buildRowsCard() {
    return WCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          _buildRow(
            icon: 'edit',
            label: 'تعديل البيانات',
            route: AppRoutes.clientEdit,
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(
              horizontal: AppSizes.cardPaddingH,
            ),
            color: AppColors.hair,
          ),
          _buildRow(
            icon: 'star',
            label: 'تقييماتي',
            route: AppRoutes.clientRatings,
          ),
        ],
      ),
    );
  }

  Widget _buildRow({
    required String icon,
    required String label,
    required String route,
  }) {
    return InkWell(
      onTap: () => AppNav.push(context, route),
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSizes.minTouch),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.cardPaddingH + 4,
          vertical: 12,
        ),
        child: Row(
          children: <Widget>[
            WaslaIcon(icon, size: 20, color: AppColors.navy),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: AppText.row)),
            const WaslaIcon('fwd', size: 16, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}
