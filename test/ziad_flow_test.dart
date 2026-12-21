import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/core/router/app_router.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:wasla/data/local/local_store.dart';
import 'package:wasla/data/repositories/app_repositories.dart';

/// اختبار تدفق شاشات زياد التلاتة: الشريط في الافتتاحية ← اضغط للمتابعة ←
/// اختيار نوع الحساب (مستخدم/كابتن) ← تسجيل الدخول بالتحقق المحلي والجلسة.
///
/// نفس أسلوب baraa_flow_test: مقاس موبايل ٣٦٠ × ٨٠٠، والبيانات من
/// المستودعات المحلية (صناديق في الذاكرة أول ما الاختبار يفتح).
void main() {
  setUp(() async {
    await LocalStore.instance.reset();
  });

  tearDown(() async {
    await LocalStore.instance.reset();
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    String initialLocation = AppRoutes.splash,
    bool settle = true,
  }) async {
    // ٣٦٠ × ٨٠٠ منطقي (١٠٨٠ × ٢٤٠٠ ÷ دقة ٣): نفس مقاس الاختبارات التانية.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light,
        locale: const Locale('ar', 'EG'),
        routerConfig: AppRouter.createRouter(initialLocation: initialLocation),
      ),
    );
    // pumpAndSettle بيكمل شريط الـ ٥ ثواني كله — بيتعطل لما بنختبر حالة
    // «جارِ التحميل» نفسها.
    if (settle) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
    }
  }

  testWidgets('الافتتاحية: الشعار والوصف وشريط التحميل ظاهرين', (
    WidgetTester tester,
  ) async {
    // settle=false: بنشوف حالة «جارِ التحميل» قبل ما شريط الـ ٥ ثواني يخلص.
    await pumpApp(tester, settle: false);
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('وصلة'), findsOneWidget);
    expect(find.text('Wasla'), findsOneWidget);
    expect(find.text('وصلة.. نقل أسهل، أمان أكبر، وتكلفة أقل.'), findsOneWidget);
    expect(find.text('الشروط والأحكام'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    // أول ما تفتح: لسه «جارِ التحميل…» مش «اضغط للمتابعة».
    expect(find.text('جارِ التحميل…'), findsOneWidget);
    expect(find.text('اضغط للمتابعة'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('الافتتاحية: بعد ٥ ثواني بتتحول لاضغط للمتابعة وبتفتح اختيار النوع', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester);

    // تسريع الزمن لحد ما الشريط يخلص (٥ ثواني من AppConstants).
    await tester.pumpAndSettle(const Duration(seconds: 6));
    expect(find.text('اضغط للمتابعة'), findsOneWidget);

    // ضغطة في نص الشاشة بتفتح اختيار نوع الحساب.
    await tester.tap(find.text('اضغط للمتابعة'));
    await tester.pumpAndSettle();
    expect(find.text('أهلاً بيك في وصلة'), findsOneWidget);
    expect(find.text('مستخدم'), findsOneWidget);
    expect(find.text('كابتن'), findsOneWidget);
  });

  testWidgets('اختيار النوع: مفيش متابعة قبل الاختيار، وكابتن بيفتح تسجيل كابتن', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.accountType);

    // قبل الاختيار: ضغط «متابعة» مش بينقل لأي شاشة (الزر متعطل).
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل كابتن'), findsNothing);
    expect(find.text('تسجيل مستخدم'), findsNothing);
    // لسه على نفس الشاشة.
    expect(find.text('عندي حساب بالفعل'), findsOneWidget);

    // اختيار «كابتن» بيفعّل الزر.
    await tester.tap(find.text('كابتن'));
    await tester.pumpAndSettle();

    // المتابعة بتفتح تسجيل كابتن.
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل كابتن'), findsOneWidget);
  });

  testWidgets('اختيار النوع: مستخدم بيفتح تسجيل مستخدم، ولينك الدخول شغال', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.accountType);

    await tester.tap(find.text('مستخدم'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل مستخدم'), findsOneWidget);

    // رجوع بزرار الهيدر الدائري بتاع WScreen (أول InkWell في الشاشة)،
    // وبعدين لينك «عندي حساب بالفعل» بيفتح تسجيل الدخول.
    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('عندي حساب بالفعل'));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل الدخول'), findsOneWidget);
  });

  testWidgets('الدخول: تحقق محلي — رقم غلط أو كلمة سر قصيرة بيرفض', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.login);

    // رقم مش ١١ رقم.
    await tester.enterText(find.byType(TextField).first, '0101');
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();
    expect(find.text('رقم الموبايل ١١ رقم بالظبط'), findsOneWidget);

    // كلمة سر قصيرة.
    await tester.enterText(find.byType(TextField).first, '01012345678');
    await tester.enterText(find.byType(TextField).last, '123');
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();
    expect(find.text('كلمة السر ٦ حروف على الأقل'), findsOneWidget);
    // لسه في تسجيل الدخول — مفيش تحويل للرئيسية.
    expect(find.text('تسجيل الدخول'), findsOneWidget);
  });

  testWidgets('الدخول: بيانات صح بتفتح جلسة عميل وتروح للرئيسية', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.login);

    // البروفايل المزروع (سارة منصور) موجود على الجهاز، فالدخول بينجح.
    await tester.enterText(find.byType(TextField).first, '01012345678');
    await tester.enterText(find.byType(TextField).last, '123456');
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();

    expect(find.text('الرئيسية'), findsWidgets);
    // الجلسة اتبدأت فعلاً في المستودع.
    expect(AppRepositories.auth.currentAccount, isNotNull);
  });

  testWidgets('الدخول: إظهار كلمة السر بيمسك، ونسيت كلمة السر بتعرض رسالة', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, initialLocation: AppRoutes.login);

    // زرار العين: مرة تكشف ومرة تخفي.
    await tester.enterText(find.byType(TextField).last, '123456');
    final TextField field = tester.widget<TextField>(
      find.byType(TextField).last,
    );
    expect(field.obscureText, isTrue);

    // زر العين هو IconButton الوحيد في الحقل التاني.
    await tester.tap(find.byType(IconButton).first);
    await tester.pumpAndSettle();
    final TextField shown = tester.widget<TextField>(
      find.byType(TextField).last,
    );
    expect(shown.obscureText, isFalse);

    await tester.tap(find.text('نسيت كلمة السر؟'));
    await tester.pumpAndSettle();
    expect(find.text('هنتواصل معاك على رقم الموبايل لتأكيد استرجاع كلمة السر'), findsOneWidget);
  });
}
