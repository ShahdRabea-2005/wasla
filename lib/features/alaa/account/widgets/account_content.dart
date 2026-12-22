import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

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

class AccountScreenContent extends StatefulWidget {
  const AccountScreenContent({super.key});

  @override
  State<AccountScreenContent> createState() => _AccountScreenContentState();
}

class _AccountScreenContentState extends State<AccountScreenContent> {
  AppUser? _repoUser;
  double? _rating;

  @override
  void initState() {
    super.initState();
    _loadRepoData();
  }

  void _loadRepoData() {
    final Object? account = AppRepositories.auth.currentAccount;
    _repoUser =
        account is AppUser ? account : AppRepositories.auth.clientProfile;

    final List<Rating> received =
        AppRepositories.ratings.forRole(RatingRole.captain);
    if (received.isNotEmpty) {
      final double total = received.fold<double>(
        0,
        (double sum, Rating rating) => sum + rating.stars,
      );
      _rating = total / received.length;
    } else {
      _rating = null;
    }
  }

  Future<void> _openRoute(String route) async {
    await AppNav.push(context, route);
    if (!mounted) return;
    setState(_loadRepoData);
  }

  @override
  Widget build(BuildContext context) {
    final Box? box =
        Hive.isBoxOpen('client_box') ? Hive.box('client_box') : null;

    if (box == null) {
      return _buildBody(
        name: _repoUser?.name ?? '',
        phone: _repoUser?.phone ?? '',
        hasUser: _repoUser != null,
      );
    }

    return ValueListenableBuilder<Box>(
      valueListenable: box.listenable(keys: const <String>['name', 'phone']),
      builder: (BuildContext context, Box b, _) {
        final String hiveName = ((b.get('name') as String?) ?? '').trim();
        final String hivePhone = ((b.get('phone') as String?) ?? '').trim();

        final String name =
            hiveName.isNotEmpty ? hiveName : (_repoUser?.name ?? '');
        final String phone =
            hivePhone.isNotEmpty ? hivePhone : (_repoUser?.phone ?? '');

        return _buildBody(
          name: name,
          phone: phone,
          hasUser: _repoUser != null || name.isNotEmpty || phone.isNotEmpty,
        );
      },
    );
  }

  Widget _buildBody({
    required String name,
    required String phone,
    required bool hasUser,
  }) {
    if (!hasUser) {
      return const WEmptyState(
        icon: 'user',
        title: 'مفيش حساب مسجّل',
        body: 'سجّل الدخول الأول عشان تشوف بيانات حسابك.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _buildProfileCard(name: name, phone: phone),
        const SizedBox(height: 16),
        _buildRowsCard(),
        const SizedBox(height: 24),
        WButton(
          label: 'تسجيل الخروج',
          icon: 'logout',
          kind: WButtonKind.danger,
          onPressed: () => _openRoute(AppRoutes.clientLogout),
        ),
      ],
    );
  }

  Widget _buildProfileCard({
    required String name,
    required String phone,
  }) {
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
            child: name.isEmpty
                ? const WaslaIcon('user', size: 24, color: AppColors.sky)
                : Text(
                    name.characters.first,
                    style: AppText.hero,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  name.isEmpty ? 'مستخدم' : name,
                  style: AppText.section,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  arPhone(phone),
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
      onTap: () => _openRoute(route),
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
