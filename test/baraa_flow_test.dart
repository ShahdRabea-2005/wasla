import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/core/router/app_router.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:wasla/core/widgets/w_field.dart';
import 'package:wasla/data/local/local_store.dart';
import 'package:wasla/data/models/offer.dart';
import 'package:wasla/data/repositories/app_repositories.dart';
import 'package:wasla/features/baraa/shared/offer_draft.dart';

/// اختبار تدفق شاشات براء التلاتة: اختيار طلب من الرئيسية ← كتابة السعر
/// والملاحظة ← مراجعة العرض ← تعديل (القيم بتفضل) ← إرسال (بيتخزن العرض).
void main() {
  setUp(() async {
    await LocalStore.instance.reset();
    OfferDraft.instance.clear();
  });

  tearDown(() async {
    await LocalStore.instance.reset();
  });

  Future<void> pumpHome(WidgetTester tester) async {
    // مقاس موبايل عادي (٣٦٠ × ٨٠٠): نفس فكرة phone_width_test عشان
    // أزرار الكروت تكون ظاهرة على الشاشة.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light,
        locale: const Locale('ar', 'EG'),
        routerConfig: AppRouter.createRouter(
          initialLocation: AppRoutes.captainHome,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// الضغط على زر «قدّم عرض سعرك» الأول بعد التمرير لحد ما يظهر.
  Future<void> tapFirstOfferButton(WidgetTester tester) async {
    final Finder button = find.text('قدّم عرض سعرك').first;
    await tester.scrollUntilVisible(
      button,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('الرئيسية بتحمل بيانات الكابتن والطلبات من المستودعات', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    // اسم الكابتن من بيانات المثال المزروعة (أحمد سيد).
    expect(find.text('أهلًا يا كابتن، أحمد سيد'), findsOneWidget);
    // الطلبات المفتوحة المزروعة r3 و r4.
    expect(find.text('قدّم عرض سعرك'), findsNWidgets(2));
    // الرحلة النشطة t1 موجودة في الكروت.
    expect(find.text('تم الاتفاق'), findsOneWidget);
  });

  testWidgets('تدفق كامل: طلب ← سعر ← مراجعة ← إرسال والتخزين', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    // ١. اختيار أول طلب متاح.
    await tapFirstOfferButton(tester);

    // ٢. شاشة تقديم العرض: ملخص الطلب ظاهر ومفيش زر شغال قبل السعر.
    expect(find.text('مراجعة العرض'), findsOneWidget);

    // السعر الفارغ: بيرجع لشاشة التقديم مع رسالة خطأ.
    await tester.tap(find.text('مراجعة العرض'));
    await tester.pumpAndSettle();
    expect(find.text('اكتب سعرك للرحلة الأول'), findsOneWidget);

    // ٣. كتابة سعر وملاحظة.
    final Finder priceField = find.widgetWithText(WField, 'سعرك للرحلة');
    await tester.enterText(priceField, '420');
    await tester.pumpAndSettle();

    final Finder noteField = find.widgetWithText(
      WField,
      'ملاحظة للعميل (اختياري)',
    );
    await tester.enterText(noteField, 'معايا حبال وبطاطين');
    await tester.pumpAndSettle();

    await tester.tap(find.text('مراجعة العرض'));
    await tester.pumpAndSettle();

    // ٤. شاشة التأكيد: القيم زي ما اتكتبت.
    expect(find.text('تأكيد إرسال العرض؟'), findsOneWidget);
    expect(find.text('٤٢٠ ج.م'), findsOneWidget);
    expect(find.text('معايا حبال وبطاطين'), findsOneWidget);

    // ٥. تعديل: القيم بتفضل محفوظة في شاشة التقديم.
    await tester.tap(find.text('تعديل'));
    await tester.pumpAndSettle();
    expect(find.text('مراجعة العرض'), findsOneWidget);
    // نص السعر لسه جوه حقل الإدخال بعد الرجوع للتعديل.
    expect(find.text('420'), findsOneWidget);
    expect(find.text('معايا حبال وبطاطين'), findsOneWidget);

    // ٦. مراجعة تانية ثم إرسال: العرض بيتخزن في المستودع.
    await tester.tap(find.text('مراجعة العرض'));
    await tester.pumpAndSettle();

    final int offersBefore = AppRepositories.offers.mine().length;
    await tester.tap(find.text('إرسال'));
    await tester.pumpAndSettle();

    final List<Offer> mine = AppRepositories.offers.mine();
    expect(mine.length, offersBefore + 1);
    final Offer sent = mine.firstWhere(
      (Offer offer) => offer.price == 420 && offer.note == 'معايا حبال وبطاطين',
    );
    expect(sent.requestId, 'r3');
    expect(sent.status.label, 'بانتظار الرد');
  });

  testWidgets('الملاحظة الفاضية: سطر الملاحظة مش بيظهر في التأكيد', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tapFirstOfferButton(tester);

    await tester.enterText(
      find.widgetWithText(WField, 'سعرك للرحلة'),
      '500',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('مراجعة العرض'));
    await tester.pumpAndSettle();

    // السعر ظاهر والملاحظة مش موجودة (مفيش قيمة وهمية ولا null).
    expect(find.text('٥٠٠ ج.م'), findsOneWidget);
    expect(find.text('معايا حبال وبطاطين'), findsNothing);
    expect(find.text('null'), findsNothing);
  });

  testWidgets('السعر بأرقام عربية-هندية من الكيبورد العربي بيتقبل', (
    WidgetTester tester,
  ) async {
    await pumpHome(tester);

    await tapFirstOfferButton(tester);

    // ٤٢٠ بأرقام عربية-هندية زي ما الكيبورد العربي بيكتبها.
    await tester.enterText(
      find.widgetWithText(WField, 'سعرك للرحلة'),
      '٤٢٠',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('مراجعة العرض'));
    await tester.pumpAndSettle();

    // اتحول صحيح وقبل المراجعة، وظهر بالتنسيق العربي في التأكيد.
    expect(find.text('تأكيد إرسال العرض؟'), findsOneWidget);
    expect(find.text('٤٢٠ ج.م'), findsOneWidget);
  });

  testWidgets('مفيش طلب مختار: شاشة التقديم بتعرض حالة واضحة', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light,
        locale: const Locale('ar', 'EG'),
        routerConfig: AppRouter.createRouter(
          initialLocation: AppRoutes.captainOffer,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('مفيش طلب مختار'), findsOneWidget);
    expect(find.text('مراجعة العرض'), findsNothing);
  });
}
