import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/nav/app_nav.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/w_screen.dart';
import 'widgets/splash_content.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _decideNextRoute();
  }

  Future<void> _decideNextRoute() async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted || _navigated) return;
    _navigated = true;

    final Box<dynamic>? captainBox =
        Hive.isBoxOpen('captain_box') ? Hive.box<dynamic>('captain_box') : null;
    final Box<dynamic>? clientBox =
        Hive.isBoxOpen('client_box') ? Hive.box<dynamic>('client_box') : null;

    final bool captainLoggedIn =
        (captainBox?.get('is_logged_in') as bool?) ?? false;
    final bool clientLoggedIn =
        (clientBox?.get('is_logged_in') as bool?) ?? false;

    if (!mounted) return;

    if (captainLoggedIn) {
      final bool isVerified =
          (captainBox?.get('is_verified') as bool?) ?? false;
      final String reviewDecision =
          (captainBox?.get('review_decision') as String?) ?? 'pending';

      if (isVerified) {
        AppNav.replaceAll(context, AppRoutes.captainHome);
      } else if (reviewDecision == 'needsChanges') {
        AppNav.replaceAll(context, AppRoutes.captainSignup);
      } else {
        AppNav.replaceAll(context, AppRoutes.captainHome);
      }
      return;
    }

    if (clientLoggedIn) {
      AppNav.replaceAll(context, AppRoutes.clientHome);
      return;
    }

    AppNav.replaceAll(context, AppRoutes.accountType);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: WScreen(
        title: 'وصلة',
        scroll: false,
        showBack: false,
        child: SplashContent(),
      ),
    );
  }
}
