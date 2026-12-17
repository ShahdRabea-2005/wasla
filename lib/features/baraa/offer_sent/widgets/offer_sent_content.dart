import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../data/models/captain.dart';
import '../../../../data/models/offer.dart';
import '../../../../data/models/transport_request.dart';
import '../../../../data/repositories/app_repositories.dart';
import '../../captain_home/widgets/captain_home_content.dart' show formatWhen;
import '../../shared/offer_draft.dart';

/// جسم شاشة «تأكيد إرسال العرض»: ملخص العرض زي ما المستخدم كتبه بالظبط،
/// مع زر «تعديل» بيرجّع لشاشة التقديم بالقيم زي ما هي، وزر «إرسال» هو
/// نقطة الحفظ الفعلية — العرض ما بيتخزنش غير هنا، وعن طريق
/// `AppRepositories.offers.add` بس (مش Hive على طول).
class OfferSentScreenContent extends StatefulWidget {
  const OfferSentScreenContent({super.key});

  @override
  State<OfferSentScreenContent> createState() => _OfferSentScreenContentState();
}

class _OfferSentScreenContentState extends State<OfferSentScreenContent> {
  final OfferDraft draft = OfferDraft.instance;

  /// بيقفل زر الإرسال أثناء الحفظ عشان مفيش عرضين من الضغط السريع.
  bool _sending = false;

  /// رسالة عربية لو الحفظ فشل، مع احتفاظ بالمدخلات لإعادة المحاولة.
  String? _sendError;

  @override
  void initState() {
    super.initState();
    draft.addListener(_onDraftChanged);
  }

  @override
  void dispose() {
    draft.removeListener(_onDraftChanged);
    super.dispose();
  }

  void _onDraftChanged() {
    if (mounted) setState(() {});
  }

  /// رجوع لشاشة التقديم ٣٫٢ مع الاحتفاظ بالمدخلات: المسودة المشتركة
  /// لسه شايلة نفس الطلب والسعر والملاحظة، فشاشة التقديم بتلاقيها جاهزة.
  void _edit() {
    AppNav.back(context);
  }

  /// الإرسال: التحقق الأول، وبعدين الحفظ عن طريق الـ repository.
  Future<void> _send() async {
    if (_sending) return;

    final Captain? captain = AppRepositories.auth.captainProfile;
    final Offer? offer = draft.toOffer(
      captainId: captain?.id ?? '',
      captainName: captain?.name ?? 'كابتن وصلة',
      captainRating: captain?.rating ?? 0,
      // المسافة والوقت المتوقع مش مدخلات من الشاشة: بنحسبوها من بيانات
      // الطلب المختار بنفس طريقة العروض المزروعة في البيانات الوهمية.
      distanceKm: _distanceKm,
      etaMinutes: _etaMinutes,
    );

    // مفيش طلب أو السعر مش صالح: مش بنكمل، والمستخدم يرجع يعدّل.
    if (offer == null) {
      setState(() => _sendError = 'فيه مشكلة في بيانات العرض، راجعها الأول.');
      return;
    }

    setState(() {
      _sending = true;
      _sendError = null;
    });

    try {
      AppRepositories.offers.add(offer);
      if (!mounted) return;
      // الحفظ نجح: بنمسح المسودة وبنرجّع الكابتن لوجهة النجاح المعتمدة —
      // «عروضي» بتعرض العرض الجديد أول القايمة.
      draft.clear();
      AppNav.go(context, AppRoutes.captainOffers);
    } catch (error) {
      debugPrint('تعذر حفظ العرض: $error');
      if (!mounted) return;
      setState(() {
        _sending = false;
        _sendError = 'تعذر إرسال العرض، جرّب تاني.';
      });
    }
  }

  /// المسافة من نقطة التحميل للوجهة بالكيلومتر (تقريب مستقيم).
  double get _distanceKm {
    final TransportRequest? request = draft.request;
    if (request == null) return 0;
    return _haversineKm(
      request.pickup.lat,
      request.pickup.lng,
      request.dropoff.lat,
      request.dropoff.lng,
    );
  }

  /// الوقت المتوقع بالدقايق: تقدير بسيط بسرعة ٣٠ كم/س في حدود المدينة.
  int get _etaMinutes {
    if (_distanceKm <= 0) return 0;
    return (_distanceKm / 30 * 60).round().clamp(1, 999);
  }

  @override
  Widget build(BuildContext context) {
    if (!draft.isReviewable) {
      // مفيش مسودة صالحة للمراجعة (فتح الـ route مباشرة مثلًا).
      return const _NoDraftView();
    }

    final TransportRequest request = draft.request!;
    final int price = draft.priceOrNull!;
    final String? note = draft.noteOrNull;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const Text('تأكيد إرسال العرض؟', style: AppText.hero),
        const SizedBox(height: 6),
        const Text(
          'العميل هيشوف عرضك مع باقي العروض.',
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        _ReviewCard(request: request, price: price, note: note),
        const SizedBox(height: 24),
        if (_sendError != null) ...<Widget>[
          Text(_sendError!,
              style: AppText.tag.copyWith(color: AppColors.error)),
          const SizedBox(height: 12),
        ],
        Row(
          children: <Widget>[
            Expanded(
              child: WButton(
                label: 'تعديل',
                kind: WButtonKind.secondary,
                onPressed: _sending ? null : _edit,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SendButton(sending: _sending, onPressed: _send),
            ),
          ],
        ),
      ],
    );
  }
}

/// زر «إرسال» بحالة تحميل أثناء الحفظ.
class _SendButton extends StatelessWidget {
  const _SendButton({required this.sending, required this.onPressed});

  final bool sending;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return WButton(
      label: sending ? 'جاري الإرسال…' : 'إرسال',
      icon: 'check',
      // onPressed بـ null أثناء الحفظ بيعطّل الزر ويمنع النقر المتكرر.
      onPressed: sending ? null : onPressed,
    );
  }
}

/// كارت مراجعة العرض: الطلب + السعر + الملاحظة زي ما المستخدم كتبها.
class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.request,
    required this.price,
    this.note,
  });

  final TransportRequest request;
  final int price;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return WCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardPaddingH,
        vertical: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _ReviewRow(icon: 'clock', text: formatWhen(request.when)),
          const SizedBox(height: 8),
          _ReviewRow(icon: 'pin', text: request.pickup.text),
          const SizedBox(height: 8),
          _ReviewRow(icon: 'flag', text: request.dropoff.text),
          const SizedBox(height: 8),
          _ReviewRow(icon: 'car', text: request.vehicle.label),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              const Expanded(
                child: Text('سعرك للرحلة', style: AppText.label),
              ),
              Text(egp(price), style: AppText.sheetPrice),
            ],
          ),
          // الملاحظة بتظهر بس لو مكتوبة — مفيش null ولا قيمة وهمية.
          if (note != null) ...<Widget>[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const WaslaIcon('chat', size: 18, color: AppColors.muted),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(note!, style: AppText.rowSoft),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.icon, required this.text});

  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        WaslaIcon(icon, size: 18, color: AppColors.muted),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: AppText.rowSoft,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// حالة «مفيش مسودة»: بتظهر لو الشاشة اتفتحت من غير مراجعة عرض صالحة.
class _NoDraftView extends StatelessWidget {
  const _NoDraftView();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        const SizedBox(height: 24),
        const WEmptyState(
          icon: 'check',
          title: 'مفيش عرض للمراجعة',
          body: 'اختار طلب من الرئيسية واكتب سعرك الأول.',
        ),
        const SizedBox(height: 16),
        WButton(
          label: 'روح للرئيسية',
          icon: 'home',
          onPressed: () => AppNav.go(context, AppRoutes.captainHome),
        ),
      ],
    );
  }
}

/// مسافة الخط المستقيم بين نقطتين بالكيلومتر (صيغة haversine) — نفس
/// أسلوب حساب المسافات في باقي الشاشات بدون أي مكتبة خارجية.
double _haversineKm(double lat1, double lng1, double lat2, double lng2) {
  const double earthRadiusKm = 6371;
  final double dLat = _rad(lat2 - lat1);
  final double dLng = _rad(lng2 - lng1);
  final double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_rad(lat1)) *
          math.cos(_rad(lat2)) *
          math.sin(dLng / 2) *
          math.sin(dLng / 2);
  return 2 * earthRadiusKm * math.asin(math.sqrt(a));
}

double _rad(double degrees) => degrees * math.pi / 180;
