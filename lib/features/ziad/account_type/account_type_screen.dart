import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wasla/core/nav/app_nav.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/widgets/w_screen.dart';
import 'widgets/account_type_content.dart';

class AccountTypeScreen extends StatelessWidget {
  const AccountTypeScreen({super.key});

  Future<void> _saveRole(String role) async {
    if (Hive.isBoxOpen('client_box')) {
      await Hive.box('client_box').put('role', role);
    }
    if (Hive.isBoxOpen('captain_box')) {
      await Hive.box('captain_box').put('role', role);
    }
  }

  Future<void> _handleContinue(BuildContext context, String role) async {
    await _saveRole(role);
    if (!context.mounted) return;

    final targetRoute =
        role == 'captain' ? AppRoutes.captainSignup : AppRoutes.clientSignup;
    AppNav.push(context, targetRoute, arguments: role);
  }

  Future<void> _handleLoginTap(BuildContext context, String? role) async {
    if (role != null) {
      await _saveRole(role);
    }
    if (!context.mounted) return;
    AppNav.push(context, AppRoutes.login, arguments: role ?? 'client');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WScreen(
        title: 'اختر نوع الحساب',
        scroll: false,
        showBack: false,
        child: AccountTypeContent(
          onContinue: (role) => _handleContinue(context, role),
          onLoginTap: (role) => _handleLoginTap(context, role),
        ),
      ),
    );
  }
}
