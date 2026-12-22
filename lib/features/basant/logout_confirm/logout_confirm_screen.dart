import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/w_screen.dart';
import '../../../data/repositories/app_repositories.dart';
import 'widgets/logout_confirm_content.dart';

/// ٢٫١٧ — تأكيد تسجيل الخروج · عميل
/// المالك: بسنت · الفرع: feature/basant/logout_confirm
///
/// المكوّنات المطلوبة من التصميم:
/// - ورقة تأكيد
class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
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
    return Scaffold(
      backgroundColor: AppColors.sand,
      body: WScreen(
        title: 'تأكيد تسجيل الخروج',
        subtitle: '٢٫١٧ · عميل',
        showBack: true,
        showBell: false,
        child: LogoutScreenContent(
          onConfirmLogout: () => _confirmLogout(context),
          onCancel: () => Navigator.of(context).maybePop(),
        ),
      ),
    );
  }
}
