import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:wasla/core/theme/app_colors.dart';
import 'package:wasla/features/shahd/admin_captain_review/admin_captain_review_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  try {
    await Hive.openBox('captain_box');
  } catch (e) {
    debugPrint('Hive open error: $e');
  }

  runApp(const WaslaAdminReviewApp());
}

class WaslaAdminReviewApp extends StatelessWidget {
  const WaslaAdminReviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.white,
        useMaterial3: true,
      ),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: const _AdminReviewHost(),
    );
  }
}

class _AdminReviewHost extends StatelessWidget {
  const _AdminReviewHost();

  @override
  Widget build(BuildContext context) {
    return AdminCaptainReviewScreen(
      onDecision: (decision, note) {
        final msg = switch (decision) {
          ReviewDecision.approved => 'تم اعتماد الكابتن وحفظ الحالة في Hive',
          ReviewDecision.needsChanges => 'تم إرسال طلب التعديل: $note',
          ReviewDecision.rejected => 'تم رفض الطلب: $note',
        };
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(msg)));
      },
    );
  }
}
