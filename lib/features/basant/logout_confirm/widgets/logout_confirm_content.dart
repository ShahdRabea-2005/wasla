import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../data/repositories/app_repositories.dart';

/// جسم شاشة «تأكيد تسجيل الخروج» · عميل
class LogoutScreenContent extends StatelessWidget {
  const LogoutScreenContent({
    super.key,
    this.onConfirmLogout,
    this.onCancel,
  });

  final VoidCallback? onConfirmLogout;
  final VoidCallback? onCancel;

  Future<void> _defaultLogout(BuildContext context) async {
    try {
      await AppRepositories.auth.signOut();
    } catch (_) {}

    for (final String boxName in const <String>['captain_box', 'client_box']) {
      if (Hive.isBoxOpen(boxName)) {
        final Box<dynamic> box = Hive.box<dynamic>(boxName);
        await box.deleteAll(<String>[
          'name',
          'captain_name',
          'full_name',
          'user_name',
          'role',
          'logged_in',
          'pending_request',
        ]);
      }
    }

    if (!context.mounted) return;
    context.go(AppRoutes.accountType);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.6),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: colorScheme.errorContainer.withValues(alpha: 0.65),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.logout_rounded,
                    size: 32,
                    color: colorScheme.error,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'تأكيد تسجيل الخروج',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'هل أنتِ متأكدة من تسجيل الخروج من حسابك في وصلة؟ ستحتاجين لتسجيل الدخول مرة أخرى للوصول لطلباتك.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed:
                            onCancel ?? () => Navigator.of(context).maybePop(),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text('إلغاء'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed:
                            onConfirmLogout ?? () => _defaultLogout(context),
                        style: FilledButton.styleFrom(
                          backgroundColor: colorScheme.error,
                          foregroundColor: colorScheme.onError,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text('تسجيل الخروج'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
