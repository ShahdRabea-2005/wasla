import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/nav/app_nav.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/w_screen.dart';
import 'widgets/client_signup_content.dart';

class ClientSignupScreen extends StatelessWidget {
  const ClientSignupScreen({super.key, this.onSubmitted});

  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WScreen(
        title: 'تسجيل مستخدم',
        scroll: false,
        showBack: false,
        child: ClientSignupContent(
          onSubmit: (draft) async {
            final dynamic data = draft;
            final String name = (data.name as String?)?.trim() ?? '';
            final String phone = (data.phone as String?)?.trim() ?? '';
            final String address = (data.address as String?)?.trim() ?? '';
            final String email = (data.email as String?)?.trim() ?? '';

            if (Hive.isBoxOpen('client_box')) {
              await Hive.box('client_box').putAll({
                'name': name,
                'phone': phone,
                'address': address,
                'email': email,
                'role': 'client',
                'is_logged_in': true,
              });
            }

            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم إنشاء الحساب بنجاح')),
            );

            if (onSubmitted != null) {
              onSubmitted!();
            } else {
              AppNav.replaceAll(context, AppRoutes.clientHome);
            }
          },
        ),
      ),
    );
  }
}
