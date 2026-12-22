import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'core/router/app_routes.dart';
import 'data/local/local_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await LocalStore.instance.open();
  } catch (error, stack) {
    debugPrint('تعذر فتح التخزين المحلي، التطبيق هيشتغل من غير حفظ: $error');
    debugPrint('$stack');
  }

  // ضمان فتح صناديق الدور لو LocalStore لم يفتحها
  try {
    if (!Hive.isBoxOpen('client_box')) {
      await Hive.openBox('client_box');
    }
    if (!Hive.isBoxOpen('captain_box')) {
      await Hive.openBox('captain_box');
    }
  } catch (error, stack) {
    debugPrint('تعذر فتح صناديق Hive الإضافية: $error');
    debugPrint('$stack');
  }

  // تأكيد وجود كل الـ 27 مسار في AppRoutes.all
  assert(AppRoutes.all.length == 27, 'يجب أن يحتوي AppRoutes.all على 27 مسار');

  runApp(const WaslaApp());
}
