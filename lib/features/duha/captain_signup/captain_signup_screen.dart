import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/nav/app_nav.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/w_screen.dart';
import 'widgets/captain_signup_content.dart';

class CaptainSignupScreen extends StatelessWidget {
  const CaptainSignupScreen({super.key, this.onSubmitted});

  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WScreen(
        title: 'تسجيل كابتن',
        scroll: false,
        showBack: false,
        child: CaptainSignupContent(
          onSubmit: (CaptainSignupDraft draft) async {
            if (Hive.isBoxOpen('captain_box')) {
              await Hive.box('captain_box').putAll({
                'name': draft.name,
                'phone': draft.phone,
                'address': draft.address,
                'email': draft.email,
                'national_id': draft.nationalId,
                'role': 'captain',
                'is_logged_in': true,
                'is_verified': false,
                'review_decision': 'pending',
              });
            }
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم إرسال البيانات للمراجعة')),
            );
            if (onSubmitted != null) {
              onSubmitted!();
            } else {
              AppNav.replaceAll(context, AppRoutes.captainHome);
            }
          },
        ),
      ),
    );
  }
}
