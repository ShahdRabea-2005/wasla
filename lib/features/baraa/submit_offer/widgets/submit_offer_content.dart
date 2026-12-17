import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_empty_state.dart';
import '../../../../core/widgets/w_field.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../core/widgets/w_tag.dart';
import '../../../../data/models/transport_request.dart';
import '../../captain_home/widgets/captain_home_content.dart' show formatWhen;
import '../../shared/offer_draft.dart';

/// جسم شاشة «تقديم عرض سعر»: ملخص الطلب المختار + حقل السعر + الملاحظة
/// الاختيارية + زر «مراجعة العرض» اللي بيفتح شاشة التأكيد.
///
/// القيم محفوظة في [OfferDraft] (مسودة محلية لشاشات براء) عشان لو رجع
/// المستخدم من التأكيد بـ«تعديل» يلاقي سعره وملاحظته زي ما هم. مفيش أي
/// حفظ في المرحلة دي — الحفظ بيحصل من زر «إرسال» في شاشة التأكيد بس.
class SubmitOfferScreenContent extends StatefulWidget {
  const SubmitOfferScreenContent({super.key});

  @override
  State<SubmitOfferScreenContent> createState() =>
      _SubmitOfferScreenContentState();
}

class _SubmitOfferScreenContentState extends State<SubmitOfferScreenContent> {
  final OfferDraft draft = OfferDraft.instance;

  late final TextEditingController _priceController;
  late final TextEditingController _noteController;

  /// رسالة خطأ السعر بعد أول محاولة مراجعة، عشان المستخدم يعرف ناقصه إيه.
  String? _priceError;

  @override
  void initState() {
    super.initState();
    // القيم بتتحمل من المسودة: طلب جديد من الرئيسية، أو نفس القيم بعد
    // «تعديل» من شاشة التأكيد.
    _priceController = TextEditingController(text: draft.priceText);
    _noteController = TextEditingController(text: draft.noteText);
    draft.addListener(_onDraftChanged);
  }

  @override
  void dispose() {
    draft.removeListener(_onDraftChanged);
    _priceController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _onDraftChanged() {
    if (!mounted) return;
    // لو المسودة اتغيرت من بره (طلب جديد اتحدد من الرئيسية) بنزامن
    // الـ controllers مع القيم الجديدة.
    if (_priceController.text != draft.priceText) {
      _priceController.text = draft.priceText;
    }
    if (_noteController.text != draft.noteText) {
      _noteController.text = draft.noteText;
    }
    setState(() {});
  }

  void _onPriceChanged(String value) {
    draft.setPrice(value);
    // أول ما المستخدم يصلح السعر بنشيل رسالة الخطأ فورًا.
    if (_priceError != null && draft.priceOrNull != null) {
      setState(() => _priceError = null);
    }
  }

  void _onNoteChanged(String value) {
    draft.setNote(value);
  }

  /// المراجعة: بس لما السعر يكون صالح. بنفتح شاشة التأكيد ٣٫٣ والمسودة
  /// المشتركة فيها الطلب والسعر والملاحظة.
  void _review() {
    setState(() => _priceError = _validatePrice());
    if (draft.priceOrNull == null) return;
    AppNav.push(context, AppRoutes.captainOfferSent);
  }

  String? _validatePrice() {
    if (draft.priceText.trim().isEmpty) return 'اكتب سعرك للرحلة الأول';
    if (draft.priceOrNull == null) {
      return 'السعر لازم يكون رقم صحيح أكبر من صفر';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    if (!draft.hasRequest) {
      // مفيش طلب مختار: مينفعش تقديم عرض. بنعرض حالة واضحة بدل حقول
      // فاضية على طلب مش موجود.
      return const _NoRequestView();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _RequestSummary(request: draft.request!),
        const SizedBox(height: 16),
        WField(
          label: 'سعرك للرحلة',
          hint: 'مثال: ٤٢٠',
          icon: 'cash',
          controller: _priceController,
          keyboardType: TextInputType.number,
          errorText: _priceError,
          onChanged: _onPriceChanged,
        ),
        const SizedBox(height: 14),
        WField(
          label: 'ملاحظة للعميل (اختياري)',
          hint: 'مثال: معايا حبال وبطاطين',
          icon: 'chat',
          controller: _noteController,
          maxLines: 2,
          onChanged: _onNoteChanged,
        ),
        const SizedBox(height: 24),
        WButton(
          label: 'مراجعة العرض',
          icon: 'check',
          // الزر شغال دايمًا بس بيعرض رسالة الخطأ لو السعر مش صالح —
          // عشان المستخدم يعرف السبب مش مجرد زر مقفول.
          onPressed: _review,
        ),
      ],
    );
  }
}

/// حالة «مفيش طلب مختار»: بتظهر لو الشاشة اتفتحت من غير ما الرئيسية
/// تختار طلب الأول (زي فتح الـ route مباشرة).
class _NoRequestView extends StatelessWidget {
  const _NoRequestView();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        const SizedBox(height: 24),
        const WEmptyState(
          icon: 'list',
          title: 'مفيش طلب مختار',
          body: 'اختار طلب من الرئيسية الأول عشان تقدّم عليه عرض.',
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

/// ملخص الطلب المختار من الرئيسية: الميعاد والنوع والمركبة والوصف.
class _RequestSummary extends StatelessWidget {
  const _RequestSummary({required this.request});

  final TransportRequest request;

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
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  formatWhen(request.when),
                  style: AppText.row,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              WTag(
                label: request.kind.label,
                background: request.kind == RequestKind.now
                    ? AppColors.sky100
                    : AppColors.sand,
                color: request.kind == RequestKind.now
                    ? AppColors.navy
                    : AppColors.navy700,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SummaryRow(icon: 'pin', text: request.pickup.text),
          const SizedBox(height: 8),
          _SummaryRow(icon: 'flag', text: request.dropoff.text),
          const SizedBox(height: 8),
          _SummaryRow(icon: 'car', text: request.vehicle.label),
          if (request.note != null && request.note!.isNotEmpty) ...<Widget>[
            const SizedBox(height: 8),
            _SummaryRow(icon: 'box', text: request.note!),
          ],
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.icon, required this.text});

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
