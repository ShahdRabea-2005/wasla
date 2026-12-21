import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../data/models/offer.dart';
import '../../../../data/models/transport_request.dart';
import '../../shared/accept_draft.dart';
import '../../shared/captain_avatar.dart';

/// جسم شاشة «تأكيد قبول العرض» (٢٫٦) لما تتفتح من الـ route بتاعها.
///
/// الطبيعي إن ٢٫٦ بتظهر كورقة سفلية فوق «عروض الكباتن» (زي التصميم)، وده
/// بيستخدم نفس [AcceptOfferPanel]. هنا بنعرض نفس الملخص في كارت لو حد فتح
/// `/client/accept` مباشرة.
class AcceptOfferScreenContent extends StatefulWidget {
  const AcceptOfferScreenContent({super.key});

  @override
  State<AcceptOfferScreenContent> createState() =>
      _AcceptOfferScreenContentState();
}

class _AcceptOfferScreenContentState extends State<AcceptOfferScreenContent> {
  final AcceptDraft draft = AcceptDraft.instance;

  void _confirm() {
    if (!draft.acceptSelected()) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم قبول العرض')));
    AppNav.replace(context, AppRoutes.clientRate);
  }

  @override
  Widget build(BuildContext context) {
    final TransportRequest? request = draft.request;
    final Offer? offer = draft.offer;

    if (request == null ||
        offer == null ||
        offer.status != OfferStatus.pending) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const SizedBox(height: 40),
          const WEmptyState(
            icon: 'cash',
            title: 'مفيش عرض مختار',
            body: 'اختار عرض من «عروض الكباتن» الأول.',
          ),
          const SizedBox(height: 24),
          WButton(
            label: 'شوف العروض',
            kind: WButtonKind.secondary,
            onPressed: () => AppNav.replace(context, AppRoutes.clientOffers),
          ),
        ],
      );
    }

    return WCard(
      child: AcceptOfferPanel(
        request: request,
        offer: offer,
        onCancel: () => AppNav.back(context),
        onConfirm: _confirm,
      ),
    );
  }
}

/// ملخص الكابتن والسعر + زرين «رجوع» و«تأكيد».
/// بيتعرض جوه الورقة السفلية من ٢٫٥، وجوه كارت في الـ route بتاع ٢٫٦.
class AcceptOfferPanel extends StatelessWidget {
  const AcceptOfferPanel({
    super.key,
    required this.request,
    required this.offer,
    required this.onCancel,
    required this.onConfirm,
  });

  final TransportRequest request;
  final Offer offer;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const Text('تأكيد قبول العرض؟', style: AppText.screenTitle),
        const SizedBox(height: 4),
        const Text(
          'بعد التأكيد هنبلّغ الكابتن، وباقي العروض هتتقفل.',
          style: AppText.body,
        ),
        const SizedBox(height: 16),
        Row(
          children: <Widget>[
            CaptainAvatar(name: offer.captainName, size: 40),
            const SizedBox(width: 10),
            Expanded(
              child: _InfoRow(label: 'الكابتن', value: offer.captainName),
            ),
          ],
        ),
        const Divider(height: 24, color: AppColors.hair),
        _InfoRow(label: 'المركبة', value: request.vehicle.label),
        const Divider(height: 24, color: AppColors.hair),
        _InfoRow(label: 'السعر', value: egp(offer.price), large: true),
        const SizedBox(height: 22),
        Row(
          children: <Widget>[
            Expanded(
              child: WButton(
                label: 'رجوع',
                kind: WButtonKind.secondary,
                onPressed: onCancel,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WButton(label: 'تأكيد', onPressed: onConfirm),
            ),
          ],
        ),
      ],
    );
  }
}

/// سطر: اسم الحقل على اليمين والقيمة على الشمال.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.large = false,
  });

  final String label;
  final String value;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Text(label, style: AppText.body),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: large ? AppText.sheetPrice : AppText.row,
          ),
        ),
      ],
    );
  }
}
