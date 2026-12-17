import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/core/router/app_router.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:wasla/data/local/local_store.dart';
import 'package:wasla/data/models/transport_request.dart';
import 'package:wasla/data/repositories/app_repositories.dart';
import 'package:wasla/features/baraa/shared/offer_draft.dart';

/// توليد لقطات شاشة لشاشات براء التلاتة من التطبيق الفعلي، بنفس مقاس
/// لقطات باقي أعضاء التيم: ٣٩٠×٨٤٤ منطقي × دقة ٣ = ١١٧٠×٢٥٣٢ بكسل.
///
/// بتتنفذ بـ:
///   flutter test test/baraa_screenshots_test.dart
/// وبتكتب الملفات مباشرة في docs/screenshots/ — ملفات نهائية بتتسلم
/// مع المشروع مش gitgoldens للمقارنة.
///
/// الخطوط بتتحمل من ملفات المشروع + خطوط النظام من كاش الـ SDK عشان
/// النص العربي والأيقونات يظهروا بشكلهم الحقيقي مش مربعات Ahem.
void main() {
  const Size surface = Size(1170, 2532);
  const double dpr = 3;

  setUp(() async {
    await LocalStore.instance.reset();
    OfferDraft.instance.clear();
  });

  tearDown(() async {
    await LocalStore.instance.reset();
  });

  /// تحميل خط Cairo بوزانه الأربعة + خطوط النظام (Roboto والماتيريال
  /// للأيقونات) — مرة واحدة لكل اختبار قبل أول pump.
  Future<void> loadFonts() async {
    Future<ByteData> fromFile(String path) async {
      final Uint8List bytes = File(path).readAsBytesSync();
      return ByteData.view(bytes.buffer);
    }

    const List<(String, int)> cairo = <(String, int)>[
      ('assets/fonts/Cairo-400.ttf', 400),
      ('assets/fonts/Cairo-600.ttf', 600),
      ('assets/fonts/Cairo-700.ttf', 700),
      ('assets/fonts/Cairo-800.ttf', 800),
    ];
    for (final (String path, int _) in cairo) {
      final FontLoader loader = FontLoader('Cairo')..addFont(fromFile(path));
      await loader.load();
    }

    final String? flutterRoot = Platform.environment['FLUTTER_ROOT'];
    final Directory systemFonts = Directory(
      '$flutterRoot/bin/cache/artifacts/material_fonts',
    );
    if (systemFonts.existsSync()) {
      for (final File file in systemFonts.listSync().whereType<File>()) {
        final String name = file.path.split(Platform.pathSeparator).last;
        // الروبوتو بكل أوزانه + أيقونات الماتيريال (مطلوبة لنقطة وسم WTag).
        if (name.startsWith('Roboto') && name.endsWith('.ttf')) {
          final FontLoader loader = FontLoader('Roboto')
            ..addFont(fromFile(file.path));
          await loader.load();
        } else if (name == 'MaterialIcons-Regular.otf') {
          final FontLoader loader = FontLoader('MaterialIcons')
            ..addFont(fromFile(file.path));
          await loader.load();
        }
      }
    }
  }

  Future<void> capture(
    WidgetTester tester,
    String route,
    String fileName, {
    void Function()? prepare,
  }) async {
    tester.view.physicalSize = surface;
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);

    await loadFonts();
    prepare?.call();

    await tester.pumpWidget(
      RepaintBoundary(
        child: MaterialApp.router(
          theme: AppTheme.light,
          locale: const Locale('ar', 'EG'),
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.createRouter(initialLocation: route),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final RenderRepaintBoundary boundary =
        tester.renderObject<RenderRepaintBoundary>(
            find.byType(RepaintBoundary).first);

    // toImage بيرجع Future حقيقي فلازم runAsync عشان الاختبار ما يعلقش.
    await tester.runAsync(() async {
      final ui.Image image = await boundary.toImage(pixelRatio: dpr);
      final ByteData? data = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      final File file = File('docs/screenshots/$fileName')
        ..createSync(recursive: true);
      file.writeAsBytesSync(data!.buffer.asUint8List());
    });
  }

  testWidgets('لقطة الرئيسية · كابتن (٣٫١)', (WidgetTester tester) async {
    await capture(tester, AppRoutes.captainHome, 'baraa_home.png');
  });

  testWidgets('لقطة تقديم عرض سعر (٣٫٢)', (WidgetTester tester) async {
    await capture(
      tester,
      AppRoutes.captainOffer,
      'baraa_offer_form.png',
      prepare: () {
        // مسودة بطلب حقيقي من الـ seed وسعر وملاحظة عشان الفورم يظهر
        // مليان مش الحالة الفاضية.
        final List<TransportRequest> open = AppRepositories.requests.open();
        OfferDraft.instance.setRequest(open.first);
        OfferDraft.instance.setPrice('420');
        OfferDraft.instance.setNote('معايا حبال وبطاطين للرحلة دي');
      },
    );
  });

  testWidgets('لقطة تأكيد إرسال العرض (٣٫٣)', (WidgetTester tester) async {
    await capture(
      tester,
      AppRoutes.captainOfferSent,
      'baraa_offer_sent.png',
      prepare: () {
        final List<TransportRequest> open = AppRepositories.requests.open();
        OfferDraft.instance.setRequest(open.first);
        OfferDraft.instance.setPrice('420');
        OfferDraft.instance.setNote('معايا حبال وبطاطين للرحلة دي');
      },
    );
  });
}
