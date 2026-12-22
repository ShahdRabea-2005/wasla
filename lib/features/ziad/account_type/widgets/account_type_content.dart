import 'package:flutter/material.dart';
import 'package:wasla/core/theme/app_colors.dart';
import 'package:wasla/core/theme/app_sizes.dart';
import 'package:wasla/core/theme/app_typography.dart';

class AccountTypeContent extends StatefulWidget {
  const AccountTypeContent({
    super.key,
    this.initialRole,
    this.onContinue,
    this.onLoginTap,
  });

  /// 'client' أو 'captain'
  final String? initialRole;
  final ValueChanged<String>? onContinue;
  final ValueChanged<String?>? onLoginTap;

  @override
  State<AccountTypeContent> createState() => _AccountTypeContentState();
}

class _AccountTypeContentState extends State<AccountTypeContent> {
  late String? _selectedRole = widget.initialRole;

  @override
  Widget build(BuildContext context) {
    final canContinue = _selectedRole != null;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.cardPaddingH,
            16,
            AppSizes.cardPaddingH,
            20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'وصلة',
                    style: AppText.screenTitle.copyWith(
                      color: AppColors.navy,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.local_shipping_rounded,
                    color: AppColors.navy,
                    size: 34,
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'أهلاً بيك في وصلة',
                textAlign: TextAlign.center,
                style: AppText.screenTitle.copyWith(color: AppColors.navy),
              ),
              const SizedBox(height: 6),
              Text(
                'اختار نوع حسابك عشان نكمل.',
                textAlign: TextAlign.center,
                style: AppText.hint.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: _RoleCard(
                      title: 'مستخدم',
                      subtitle: 'عايز أنقل عفشي',
                      icon: Icons.person_outline_rounded,
                      selected: _selectedRole == 'client',
                      onTap: () => setState(() => _selectedRole = 'client'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _RoleCard(
                      title: 'كابتن',
                      subtitle: 'معايا عربية نقل',
                      icon: Icons.local_shipping_outlined,
                      selected: _selectedRole == 'captain',
                      onTap: () => setState(() => _selectedRole = 'captain'),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: canContinue
                      ? () => widget.onContinue?.call(_selectedRole!)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.navy,
                    foregroundColor: AppColors.white,
                    disabledBackgroundColor: const Color(0xFFE2E8F0),
                    disabledForegroundColor: AppColors.muted,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'متابعة',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => widget.onLoginTap?.call(_selectedRole),
                child: Text(
                  'عندي حساب بالفعل',
                  style: AppText.label.copyWith(
                    color: AppColors.navy,
                    decoration: TextDecoration.underline,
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

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected ? AppColors.sky : AppColors.hair;
    final boxBg = selected ? const Color(0xFFE6F6FC) : const Color(0xFFF1F5F9);

    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: borderColor,
              width: selected ? 2 : 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0F0B192C),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: boxBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppColors.navy, size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: AppText.section.copyWith(color: AppColors.navy),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: AppText.hint.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
