import 'package:flutter/material.dart';

import 'app.dart';
import 'data/local/local_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // التخزين المحلي قبل أي شاشة: بيفتح صناديق Hive وبيزرع البيانات أول مرة.
  // لو فشل لأي سبب، التطبيق بيفتح ويكمّل من غير حفظ بدل ما يقف.
  try {
    await LocalStore.instance.open();
  } catch (error, stack) {
    debugPrint('تعذر فتح التخزين المحلي، التطبيق هيشتغل من غير حفظ: $error');
    debugPrint('$stack');
  }

  runApp(const WaslaApp());
}
