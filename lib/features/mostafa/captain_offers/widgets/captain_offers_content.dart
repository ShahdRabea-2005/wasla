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
import '../../../../core/widgets/w_sheet.dart';
import '../../../../core/widgets/w_tag.dart';
import '../../../../data/models/offer.dart';
import '../../../../data/models/transport_request.dart';
import '../../../../data/repositories/app_repositories.dart';
import '../../accept_offer/widgets/accept_offer_content.dart';
import '../../shared/accept_draft.dart';
import '../../shared/captain_avatar.dart';

/// جسم شاشة «عروض الكباتن» (٢٫٥ · عميل).
///
/// بتعرض الطلب الحالي للعميل (`AppRepositories.requests.active()`) وتحته
/// العروض اللي وصلت عليه. «قبول العرض» بيفتح ورقة التأكيد (٢٫٦) فوق الشاشة،
/// وبعد التأكيد بنروح على تقييم الكابتن (٢٫٨).
class OffersScreenContent extends StatefulWidget {
  const OffersScreenContent({super.key});

  @override
  State<OffersScreenContent> createState() => _OffersScreenContentState();
}

class _OffersScreenContentState extends State<OffersScreenContent> {
  TransportRequest? _request;
  List<Offer> _offers = const <Offer>[];

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _request = AppRepositories.requests.active();
    final TransportRequest? request = _request;
    _offers = request == null
        ? const <Offer>[]
        : AppRepositories.offers.forRequest(request.id);
  }

  bool get _isOpen => _request?.status == RequestStatus.open;

  /// العروض اللي بتظهر: كلها لو الطلب لسه مفتوح، والمقبول بس بعد التأكيد.
  List<Offer> get _visibleOffers => _isOpen
      ? _offers
      : _offers
            .where((Offer offer) => offer.status == OfferStatus.accepted)
            .toList(growable: false);

  /// العرض الأقرب لمكان التحميل (أقل مسافة).
  String? get _nearestId {
    if (!_isOpen || _offers.isEmpty) return null;
    Offer nearest = _offers.first;
    for (final Offer offer in _offers) {
      if (offer.distanceKm < nearest.distanceKm) nearest = offer;
    }
    return nearest.id;
  }

  Future<void> _openConfirmSheet(Offer offer) async {
    final TransportRequest? request = _request;
    if (request == null) return;

    final AcceptDraft draft = AcceptDraft.instance;
    draft.select(request, offer);

    bool confirmed = false;
    await showWSheet<void>(
      context,
      (BuildContext sheetContext) => AcceptOfferPanel(
        request: request,
        offer: offer,
        onCancel: () => AppNav.back(sheetContext),
        onConfirm: () {
          confirmed = draft.acceptSelected();
          AppNav.back(sheetContext);
        },
      ),
    );

    if (!mounted) return;
    setState(_load);
    if (!confirmed) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم قبول العرض')));
    // ملحوظة: في التطبيق الحقيقي التقييم بييجي بعد ما الرحلة تخلص. لحد ما
    // شاشات متابعة الرحلة تتعمل، بنروح على التقييم على طول.
    AppNav.push(context, AppRoutes.clientRate);
  }

  @override
  Widget build(BuildContext context) {
    final TransportRequest? request = _request;

    if (request == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const SizedBox(height: 40),
          const WEmptyState(
            icon: 'list',
            title: 'مفيش طلب حالي',
            body: 'اعمل طلب نقل جديد وهتوصلك عروض الكباتن هنا.',
          ),
          const SizedBox(height: 24),
          WButton(
            label: 'طلب نقل جديد',
            icon: 'plus',
            onPressed: () => AppNav.push(context, AppRoutes.clientRequest),
          ),
        ],
      );
    }

    final List<Offer> offers = _visibleOffers;
    final String? nearestId = _nearestId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _TripSummaryCard(request: request),
        const SizedBox(height: 16),
        _OffersHeader(count: offers.length, open: _isOpen),
        const SizedBox(height: 12),
        if (offers.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 24),
            child: WEmptyState(
              icon: 'clock',
              title: 'لسه مفيش عروض',
              body: 'الكباتن بيشوفوا طلبك دلوقتي، وأول ما يوصل عرض هيظهر هنا.',
            ),
          )
        else
          for (final Offer offer in offers)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _OfferCard(
                offer: offer,
                request: request,
                nearest: offer.id == nearestId,
                onAccept: _isOpen ? () => _openConfirmSheet(offer) : null,
                onRate: offer.status == OfferStatus.accepted
                    ? () => AppNav.push(context, AppRoutes.clientRate)
                    : null,
              ),
            ),
      ],
    );
  }
}

/// كارت ملخص الطلب: نوعه ووقته، ومن فين لفين.
class _TripSummaryCard extends StatelessWidget {
  const _TripSummaryCard({required this.request});

  final TransportRequest request;

  String get _when {
    final DateTime now = DateTime.now();
    final bool today =
        request.when.year == now.year &&
        request.when.month == now.month &&
        request.when.day == now.day;
    final String day = today ? 'النهاردة' : shortDate(request.when);
    return '$day ${clock(request.when)}';
  }

  @override
  Widget build(BuildContext context) {
    return WCard(
      radius: AppSizes.cardRadiusLarge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              WTag(
                label: request.kind.label,
                color: AppColors.navy,
                background: AppColors.sky100,
              ),
              const SizedBox(width: 8),
              WTag(label: request.vehicle.label),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    const WaslaIcon('clock', size: 16, color: AppColors.muted),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        _when,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.tag,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _StopRow(label: request.pickup.text, last: false),
          _StopRow(label: request.dropoff.text, last: true),
        ],
      ),
    );
  }
}

/// سطر في خط الرحلة: نقطة + خط + اسم المكان.
class _StopRow extends StatelessWidget {
  const _StopRow({required this.label, required this.last});

  final String label;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          children: <Widget>[
            // نقطة التحميل مفرغة، ونقطة الوصول مليانة.
            Container(
              width: 12,
              height: 12,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: last ? AppColors.sky : AppColors.white,
                border: Border.all(
                  color: last ? AppColors.sky : AppColors.navy,
                  width: 2,
                ),
              ),
            ),
            if (!last) Container(width: 2, height: 22, color: AppColors.border),
          ],
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: last ? 0 : 10),
            child: Text(label, style: last ? AppText.row : AppText.rowSoft),
          ),
        ),
      ],
    );
  }
}

/// «٣ عروض» + وسم «يوصل عروض جديدة».
class _OffersHeader extends StatelessWidget {
  const _OffersHeader({required this.count, required this.open});

  final int count;
  final bool open;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            open ? '${ar(count)} عروض' : 'العرض المقبول',
            style: AppText.section,
          ),
        ),
        if (open)
          const WTag(
            label: 'يوصل عروض جديدة',
            icon: 'dot',
            color: AppColors.navy,
            background: AppColors.sky100,
          ),
      ],
    );
  }
}

/// كارت عرض كابتن واحد.
class _OfferCard extends StatelessWidget {
  const _OfferCard({
    required this.offer,
    required this.request,
    required this.nearest,
    required this.onAccept,
    required this.onRate,
  });

  final Offer offer;
  final TransportRequest request;
  final bool nearest;
  final VoidCallback? onAccept;
  final VoidCallback? onRate;

  bool get _accepted => offer.status == OfferStatus.accepted;

  @override
  Widget build(BuildContext context) {
    return WCard(
      radius: AppSizes.cardRadiusLarge,
      borderColor: _accepted ? AppColors.success : AppColors.border,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (nearest) ...<Widget>[
            const WTag(
              label: 'الأقرب لمكان التحميل',
              color: AppColors.navy,
              background: AppColors.sky100,
            ),
            const SizedBox(height: 12),
          ],
          if (_accepted) ...<Widget>[
            const WTag.success(label: 'تم قبول العرض'),
            const SizedBox(height: 12),
          ],
          Row(
            children: <Widget>[
              CaptainAvatar(name: offer.captainName),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      offer.captainName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.row,
                    ),
                    Text(request.vehicle.label, style: AppText.body),
                  ],
                ),
              ),
              const WaslaIcon(
                'star',
                size: 14,
                filled: true,
                color: AppColors.sky,
              ),
              const SizedBox(width: 3),
              Text(
                ar(offer.captainRating.toStringAsFixed(1)),
                style: AppText.tag,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 14,
            runSpacing: 6,
            children: <Widget>[
              _Meta(icon: 'pin', text: '${km(offer.distanceKm)} من التحميل'),
              // زمن الوصول للطلب الحالي بس (ملاحظة التصميم).
              if (request.kind == RequestKind.now)
                _Meta(
                  icon: 'clock',
                  text: 'يوصل خلال ${minutes(offer.etaMinutes)}',
                ),
            ],
          ),
          if (offer.note != null && offer.note!.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.canvas,
                borderRadius: BorderRadius.circular(AppSizes.r12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const WaslaIcon('chat', size: 16, color: AppColors.muted),
                  const SizedBox(width: 8),
                  Expanded(child: Text(offer.note!, style: AppText.rowSoft)),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          _PriceBox(offer: offer, onAccept: onAccept, onRate: onRate),
        ],
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});

  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        WaslaIcon(icon, size: 16, color: AppColors.navy700),
        const SizedBox(width: 4),
        Text(text, style: AppText.tag),
      ],
    );
  }
}

/// صندوق السعر وزرار «قبول العرض» (أو «قيّم الكابتن» بعد القبول).
class _PriceBox extends StatelessWidget {
  const _PriceBox({required this.offer, this.onAccept, this.onRate});

  final Offer offer;
  final VoidCallback? onAccept;
  final VoidCallback? onRate;

  @override
  Widget build(BuildContext context) {
    final Widget? action = onAccept != null
        ? WButton(
            label: 'قبول العرض',
            size: WButtonSize.small,
            expand: false,
            onPressed: onAccept,
          )
        : onRate != null
        ? WButton(
            label: 'قيّم الكابتن',
            kind: WButtonKind.action,
            size: WButtonSize.small,
            expand: false,
            onPressed: onRate,
          )
        : null;

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: BoxDecoration(
        color: AppColors.canvas,
        borderRadius: BorderRadius.circular(AppSizes.r16),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text('سعر العرض', style: AppText.hint),
                Text(egp(offer.price), style: AppText.sheetPrice),
              ],
            ),
          ),
          if (action != null) action,
        ],
      ),
    );
  }
}
