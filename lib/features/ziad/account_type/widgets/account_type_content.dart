import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_icon.dart';

/// جسم شاشة «اختيار نوع الحساب»: الترحيب + بطاقتين اختيار (مستخدم / كابتن)
/// + زر «متابعة» متعطل لحد ما يتاختر نوع + لينك «عندي حساب بالفعل» بيودي
/// لشاشة تسجيل الدخول.
///
/// الاختيار بيتخزن في حالة الشاشة بس (setState) زي ما الـ README بيحدد:
/// أول ما المستخدم يكمل التسجيل، شاشة التسجيل بتاخد النوع من الـ route
/// نفسه (`/client-signup` أو `/captain-signup`).
class AccountTypeScreenContent extends StatefulWidget {
  const AccountTypeScreenContent({super.key});

  @override
  State<AccountTypeScreenContent> createState() =>
      _AccountTypeScreenContentState();
}

class _AccountTypeScreenContentState extends State<AccountTypeScreenContent> {
  /// null يعني لسه محدش اختار — وزر «متابعة» متعطل.
  bool? _isCaptain;

  void _select(bool isCaptain) {
    setState(() => _isCaptain = isCaptain);
  }

  void _continue() {
    if (_isCaptain == null) return;
    AppNav.push(
      context,
      _isCaptain! ? AppRoutes.captainSignup : AppRoutes.clientSignup,
    );
  }

  void _openLogin() {
    AppNav.push(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const SizedBox(height: 8),
        Center(child: _BrandMark()),
        const SizedBox(height: 16),
        const Text(
          AppConstants.welcomeNew,
          textAlign: TextAlign.center,
          style: AppText.screenTitle,
        ),
        const SizedBox(height: 6),
        const Text(
          'اختار نوع الحساب اللي يناسبك عشان نكمّل مع بعض',
          textAlign: TextAlign.center,
          style: AppText.body,
        ),
        const SizedBox(height: 18),
        _TypeCard(
          selected: _isCaptain == false,
          icon: 'user',
          // التصميم بيسمّي البطاقة «مستخدم» (زي الـ PDF)، مش «عميل» —
          // عكس صفوف الحسابات اللي بتستخدم AppConstants.clientRole.
          title: 'مستخدم',
          subtitle: 'بطلب نقل عفش ومتابعة الطلبات بتاعتي',
          onTap: () => _select(false),
        ),
        const SizedBox(height: 12),
        _TypeCard(
          selected: _isCaptain == true,
          icon: 'truck',
          title: AppConstants.captainRole,
          subtitle: 'بستقبل الطلبات وبقدّم عروض سعر',
          onTap: () => _select(true),
        ),
        const SizedBox(height: 24),
        WButton(
          label: 'متابعة',
          onPressed: _isCaptain == null ? null : _continue,
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: _openLogin,
            child: Text(
              'عندي حساب بالفعل',
              style: AppText.rowSoft.copyWith(
                color: AppColors.sky,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.sky,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// شعار صغير في أول الشاشة: أيقونة الشاحنة داخل دائرةSky.
class _BrandMark extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 72,
      decoration: const BoxDecoration(
        color: AppColors.sky100,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: WaslaIcon('truck', size: 36, color: AppColors.sky),
      ),
    );
  }
}

/// بطاقة اختيار نوع الحساب: أيقونة + الاسم + وصف قصير.
/// المحدد بيبقى بحدSky وخلفيةSky الفاتحة، والغير محدد أبيض بحد رمادي.
class _TypeCard extends StatelessWidget {
  const _TypeCard({
    required this.selected,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool selected;
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return WCard(
      onTap: onTap,
      color: selected ? AppColors.sky100 : AppColors.white,
      borderColor: selected ? AppColors.sky : AppColors.border,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardPaddingH,
        vertical: 14,
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: selected ? AppColors.white : AppColors.sky100,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: WaslaIcon(
                icon,
                size: 24,
                color: selected ? AppColors.sky : AppColors.muted,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: AppText.row),
                const SizedBox(height: 2),
                Text(subtitle, style: AppText.body),
              ],
            ),
          ),
          // دائرة الاختيار: متعبّايةSky لو محددة، فاضية بحد رمادي لو لأ.
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? AppColors.sky : Colors.transparent,
              border: Border.all(
                color: selected ? AppColors.sky : AppColors.border,
                width: AppSizes.fieldBorder,
              ),
            ),
            child: selected
                ? const Icon(Icons.check, size: 14, color: AppColors.white)
                : null,
          ),
        ],
      ),
    );
  }
}
