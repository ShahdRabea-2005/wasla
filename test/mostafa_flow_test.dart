import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wasla/core/router/app_router.dart';
import 'package:wasla/core/router/app_routes.dart';
import 'package:wasla/core/theme/app_theme.dart';
import 'package:wasla/core/widgets/w_field.dart';
import 'package:wasla/core/widgets/w_icon.dart';
import 'package:wasla/core/widgets/w_stars.dart';
import 'package:wasla/data/local/local_store.dart';
import 'package:wasla/data/models/offer.dart';
import 'package:wasla/data/models/rating.dart';
import 'package:wasla/data/models/transport_request.dart';
import 'package:wasla/data/repositories/app_repositories.dart';
import 'package:wasla/features/mostafa/rate_captain/widgets/rate_captain_content.dart';
import 'package:wasla/features/mostafa/shared/accept_draft.dart';

/// اختبار تدفق شاشات مصطفى التلاتة: عروض الكباتن ← ورقة تأكيد القبول ←
/// تقييم الكابتن، والتأكد إن كل خطوة بتكتب في المستودعات صح.
void main() {
  setUp(() async {
    await LocalStore.instance.reset();
    AcceptDraft.instance.clear();
  });

  tearDown(() async {
    await LocalStore.instance.reset();
  });

  Future<void> pumpAt(WidgetTester tester, String route) async {
    // موبايل عادي ٣٦٠ × ٨٠٠ زي phone_width_test.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light,
        locale: const Locale('ar', 'EG'),
        routerConfig: AppRouter.createRouter(initialLocation: route),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  testWidgets('عروض الكباتن بتقرأ الطلب الحالي وعروضه من المستودعات', (
    WidgetTester tester,
  ) async {
    await pumpAt(tester, AppRoutes.clientOffers);

    // الطلب r1 المزروع وعليه ٣ عروض.
    expect(find.text('٣ عروض'), findsOneWidget);
    expect(find.text('أحمد سيد'), findsOneWidget);
    expect(find.text('مصطفى حسن'), findsOneWidget);
    expect(find.text('إبراهيم صابر'), findsOneWidget);
    expect(find.text('قبول العرض'), findsNWidgets(3));
    // وسم الأقرب بيظهر على عرض واحد بس.
    expect(find.text('الأقرب لمكان التحميل'), findsOneWidget);
    // r1 طلب حالي، فزمن الوصول ظاهر.
    expect(find.textContaining('يوصل خلال'), findsWidgets);
  });

  testWidgets('رجوع من ورقة التأكيد مبيغيّرش حاجة', (
    WidgetTester tester,
  ) async {
    await pumpAt(tester, AppRoutes.clientOffers);

    await tapVisible(tester, find.text('قبول العرض').first);
    expect(find.text('تأكيد قبول العرض؟'), findsOneWidget);

    await tester.tap(find.text('رجوع'));
    await tester.pumpAndSettle();

    expect(find.text('تأكيد قبول العرض؟'), findsNothing);
    expect(find.text('قبول العرض'), findsNWidgets(3));
    for (final Offer offer in AppRepositories.offers.forRequest('r1')) {
      expect(offer.status, OfferStatus.pending);
    }
    expect(AppRepositories.requests.byId('r1')!.status, RequestStatus.open);
  });

  testWidgets('تدفق كامل: قبول العرض ← تقييم الكابتن ← حفظ التقييم', (
    WidgetTester tester,
  ) async {
    await pumpAt(tester, AppRoutes.clientOffers);

    // العروض مترتبة بالسعر، فالأول عرض مصطفى حسن (٦٩٠ ج.م).
    await tapVisible(tester, find.text('قبول العرض').first);
    expect(find.text('تأكيد قبول العرض؟'), findsOneWidget);
    expect(find.text('٦٩٠ ج.م'), findsWidgets);

    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();

    // العرض اتقبل وباقي العروض اترفضت والطلب بقى مؤكد.
    final List<Offer> offers = AppRepositories.offers.forRequest('r1');
    expect(
      offers.firstWhere((Offer o) => o.id == 'o2').status,
      OfferStatus.accepted,
    );
    expect(
      offers.where((Offer o) => o.status == OfferStatus.lost).length,
      2,
    );
    expect(
      AppRepositories.requests.byId('r1')!.status,
      RequestStatus.confirmed,
    );

    // نشيل رسالة «تم قبول العرض» عشان متغطيش على زرار الإرسال تحت.
    tester
        .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
        .removeCurrentSnackBar();
    await tester.pumpAndSettle();

    // وصلنا لشاشة التقييم على نفس الكابتن.
    expect(find.byType(RateCaptainScreenContent), findsOneWidget);
    expect(find.text('مصطفى حسن'), findsOneWidget);
    expect(find.text('إزاي كانت الرحلة؟'), findsOneWidget);

    // الإرسال مقفول من غير نجوم: الضغط مبيحفظش حاجة.
    final int before = AppRepositories.ratings.all().length;
    await tapVisible(tester, find.text('إرسال التقييم'));
    expect(AppRepositories.ratings.all().length, before);

    // ٤ نجوم + وسم + تعليق.
    final Finder stars = find.descendant(
      of: find.byType(WStars),
      matching: find.byType(GestureDetector),
    );
    await tester.tap(stars.at(3));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('عربية نظيفة'));
    await tester.enterText(
      find.widgetWithText(WField, 'تعليق (اختياري)'),
      'وصل بدري',
    );
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('إرسال التقييم'));

    final List<Rating> ratings = AppRepositories.ratings.all();
    expect(ratings.length, before + 1);
    final Rating saved = ratings.first;
    expect(saved.stars, 4);
    expect(saved.fromRole, RatingRole.client);
    expect(saved.tags, <String>['عربية نظيفة']);
    expect(saved.comment, 'وصل بدري');

    // بعد الإرسال بيرجع على رئيسية العميل.
    expect(find.byType(RateCaptainScreenContent), findsNothing);
  });

  testWidgets('بعد القبول: عروض الكباتن بتعرض العرض المقبول بس', (
    WidgetTester tester,
  ) async {
    await pumpAt(tester, AppRoutes.clientOffers);
    await tapVisible(tester, find.text('قبول العرض').first);
    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();

    // رجوع من التقييم لشاشة العروض بزرار الهيدر.
    await tester.tap(
      find.byWidgetPredicate(
        (Widget widget) => widget is WaslaIcon && widget.name == 'back',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('العرض المقبول'), findsOneWidget);
    expect(find.text('تم قبول العرض'), findsWidgets);
    expect(find.text('قبول العرض'), findsNothing);
    expect(find.text('قيّم الكابتن'), findsOneWidget);
  });

  testWidgets('تقييم الكابتن لوحده: بيجيب آخر رحلة اتسلمت', (
    WidgetTester tester,
  ) async {
    await pumpAt(tester, AppRoutes.clientRate);

    // الرحلة t2 المزروعة (الطلب r2) مع الكابتن أحمد سيد.
    expect(find.text('أحمد سيد'), findsOneWidget);
    expect(find.text('إرسال التقييم'), findsOneWidget);
  });

  testWidgets('تأكيد القبول لوحده من غير عرض مختار: حالة واضحة', (
    WidgetTester tester,
  ) async {
    await pumpAt(tester, AppRoutes.clientAccept);

    expect(find.text('مفيش عرض مختار'), findsOneWidget);
    expect(find.text('تأكيد'), findsNothing);
  });
}
