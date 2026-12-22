import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_field.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../core/widgets/w_sheet.dart';
import '../../../../data/models/transport_request.dart';
import '../../../../data/models/vehicle_type.dart';
import '../../../../data/repositories/app_repositories.dart';
import '../../shared/request_draft.dart';

/// أسماء عرض لأنواع المركبات بنفس صياغة ملف التصميم.
const Map<VehicleType, String> _vehicleLabels = <VehicleType, String>{
  VehicleType.jumbo: 'جامبو نقل',
  VehicleType.dababa: 'عربية ربع نقل',
};

/// جسم شاشة «طلب نقل جديد»: نوع الطلب، نوع المركبة، مكان التحميل والوجهة،
/// اليوم والساعة، وصف العفش، وزر «ابعت الطلب» مع الحفظ في Repository وHive.
class NewRequestScreenContent extends StatefulWidget {
  const NewRequestScreenContent({super.key});

  @override
  State<NewRequestScreenContent> createState() =>
      _NewRequestScreenContentState();
}

class _NewRequestScreenContentState extends State<NewRequestScreenContent> {
  final RequestDraft draft = RequestDraft.instance;

  /// رسائل الأخطاء بعد أول محاولة إرسال.
  bool _showErrors = false;

  /// منع تكرار الإرسال أثناء الحفظ في Hive.
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    draft.reset();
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

  void _openMap(RequestStop stop) {
    draft.setEditing(stop);
    AppNav.push(context, AppRoutes.clientMap);
  }

  void _openTime() {
    AppNav.push(context, AppRoutes.clientTime);
  }

  void _pickDay() {
    if (draft.kind == RequestKind.now) return;
    showWSheet(context, (_) => const _DayPickerSheet());
  }

  Future<void> _submitRequest() async {
    if (_isSubmitting) return;

    setState(() => _showErrors = true);
    if (!draft.isComplete) return;

    setState(() => _isSubmitting = true);

    try {
      final Box<dynamic>? clientBox =
          Hive.isBoxOpen('client_box') ? Hive.box<dynamic>('client_box') : null;
      final Box<dynamic>? captainBox = Hive.isBoxOpen('captain_box')
          ? Hive.box<dynamic>('captain_box')
          : null;

      final String hiveClientName =
          ((clientBox?.get('name') as String?) ?? '').trim();
      final String repoClientName =
          (AppRepositories.auth.clientProfile?.name ?? '').trim();
      final String clientName =
          hiveClientName.isNotEmpty ? hiveClientName : repoClientName;

      final String requestId = 'r${DateTime.now().millisecondsSinceEpoch}';
      final String? note = draft.note.trim().isEmpty ? null : draft.note.trim();

      final TransportRequest request = TransportRequest(
        id: requestId,
        clientName: clientName,
        kind: draft.kind,
        vehicle: draft.vehicle,
        pickup: draft.pickup!,
        dropoff: draft.dropoff!,
        when: draft.when,
        note: note,
      );

      // 1) حفظ في الـ Repository عشان شاشات الكابتن والعروض تشوفه.
      AppRepositories.requests.add(request);

      // 2) مزامنة بيانات الطلب في Hive (client_box و captain_box).
      final String dayLabel =
          draft.kind == RequestKind.now ? 'النهاردة' : shortDate(draft.day);
      final String timeLabel = '$dayLabel ${clock(draft.when)}';

      final Map<String, dynamic> serializedRequest = <String, dynamic>{
        'id': requestId,
        'client_name': clientName,
        'kind': draft.kind.name,
        'vehicle': draft.vehicle.name,
        'pickup': draft.pickup!.text,
        'dropoff': draft.dropoff!.text,
        'when': draft.when.toIso8601String(),
        'time_label': timeLabel,
        'note': note ?? '',
        'status': 'open',
      };

      if (clientBox != null) {
        await clientBox.put('active_request_id', requestId);
        await clientBox.put('pickup', draft.pickup!.text);
        await clientBox.put('dropoff', draft.dropoff!.text);
        await clientBox.put('time_label', timeLabel);
        await clientBox.put('active_orders_subtitle', 'طلب واحد شغال');
      }

      if (captainBox != null) {
        final List<dynamic> existing = List<dynamic>.from(
          (captainBox.get('requests') as List?) ?? const <dynamic>[],
        );
        existing.removeWhere(
          (dynamic item) => item is Map && item['id'] == requestId,
        );
        existing.insert(0, serializedRequest);
        await captainBox.put('requests', existing);
        await captainBox.put('pending_request', serializedRequest);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إرسال الطلب للكباتن')),
      );
      AppNav.push(context, AppRoutes.clientOffers);
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const _SectionLabel('نوع الطلب'),
        const SizedBox(height: 8),
        _Segmented(
          selected: draft.kind == RequestKind.now,
          first: 'طلب حالي',
          second: 'طلب آجل',
          onFirst: () => draft.setKind(RequestKind.now),
          onSecond: () => draft.setKind(RequestKind.scheduled),
        ),
        const SizedBox(height: 16),
        const _SectionLabel('نوع المركبة'),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            for (final VehicleType vehicle in VehicleType.values) ...<Widget>[
              Expanded(
                child: _VehicleChip(
                  label: _vehicleLabels[vehicle] ?? vehicle.label,
                  selected: draft.vehicle == vehicle,
                  onTap: () => draft.setVehicle(vehicle),
                ),
              ),
              if (vehicle != VehicleType.values.last) const SizedBox(width: 10),
            ],
          ],
        ),
        const SizedBox(height: 16),
        _TapField(
          label: 'مكان التحميل',
          icon: 'pin',
          text: draft.pickup?.text,
          hint: 'اختار مكان التحميل',
          errorText: _pickupError,
          onTap: () => _openMap(RequestStop.pickup),
        ),
        const SizedBox(height: 14),
        _TapField(
          label: 'الوجهة',
          icon: 'flag',
          text: draft.dropoff?.text,
          hint: 'اختار الوجهة',
          errorText: _dropoffError,
          onTap: () => _openMap(RequestStop.dropoff),
        ),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: _TapField(
                label: 'اليوم',
                icon: 'calendar',
                text: _dayText,
                hint: 'اختار اليوم',
                onTap: _pickDay,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _TapField(
                label: 'الساعة',
                icon: 'clock',
                text: draft.hasTime ? clock(draft.when) : null,
                hint: 'اختار الساعة',
                errorText: _timeError,
                onTap: _openTime,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        WField(
          label: 'وصف العفش (اختياري)',
          hint: 'مثال: غرفة نوم + دولاب، الدور التالت ومفيش أسانسير',
          icon: 'box',
          maxLines: 2,
          onChanged: draft.setNote,
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 52,
          child: ElevatedButton.icon(
            onPressed: _isSubmitting ? null : _submitRequest,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.sky,
              foregroundColor: AppColors.navy,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSizes.r14),
              ),
            ),
            icon: _isSubmitting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send_rounded),
            label: Text(
              _isSubmitting ? 'جاري إرسال الطلب...' : 'ابعت الطلب',
              style: AppText.row.copyWith(
                color: AppColors.navy,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String? get _pickupError =>
      _showErrors && !draft.hasPickup ? 'لازم تختار مكان التحميل الأول' : null;

  String? get _dropoffError =>
      _showErrors && !draft.hasDropoff ? 'لازم تختار الوجهة الأول' : null;

  String? get _timeError =>
      _showErrors && !draft.hasTime ? 'لازم تختار الساعة الأول' : null;

  String get _dayText {
    if (draft.kind == RequestKind.now) return 'النهاردة';
    return shortDate(draft.day);
  }
}

/// عنوان قسم صغير فوق الحقول.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppText.label);
  }
}

/// اختيار من اتنين (حالي / آجل).
class _Segmented extends StatelessWidget {
  const _Segmented({
    required this.selected,
    required this.first,
    required this.second,
    required this.onFirst,
    required this.onSecond,
  });

  final bool selected;
  final String first;
  final String second;
  final VoidCallback onFirst;
  final VoidCallback onSecond;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.buttonSmall,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.sand,
        borderRadius: BorderRadius.circular(AppSizes.pill),
      ),
      child: Row(
        children: <Widget>[
          Expanded(child: _segment(first, selected, onFirst)),
          Expanded(child: _segment(second, !selected, onSecond)),
        ],
      ),
    );
  }

  Widget _segment(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.pill),
          border: active ? Border.all(color: AppColors.border) : null,
        ),
        child: Text(
          label,
          style: AppText.row.copyWith(
            color: active ? AppColors.navy : AppColors.muted,
          ),
        ),
      ),
    );
  }
}

/// شريحة اختيار المركبة.
class _VehicleChip extends StatelessWidget {
  const _VehicleChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: AppSizes.buttonTiny,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColors.sky100 : AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.pill),
          border: Border.all(
            color: selected ? AppColors.sky : AppColors.border,
            width: AppSizes.fieldBorder,
          ),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.tag.copyWith(
            fontSize: 13,
            color: selected ? AppColors.navy : AppColors.navy700,
          ),
        ),
      ),
    );
  }
}

/// حقل اختيار يفتح الخريطة أو الوقت أو التقويم.
class _TapField extends StatelessWidget {
  const _TapField({
    required this.label,
    required this.icon,
    required this.onTap,
    this.text,
    this.hint,
    this.errorText,
  });

  final String label;
  final String icon;
  final VoidCallback onTap;
  final String? text;
  final String? hint;
  final String? errorText;

  bool get _hasError => errorText != null && errorText!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(label, style: AppText.label),
        const SizedBox(height: 6),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            height: AppSizes.fieldHeight,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
              border: Border.all(
                color: _hasError ? AppColors.error : AppColors.border,
                width: AppSizes.fieldBorder,
              ),
            ),
            child: Row(
              children: <Widget>[
                WaslaIcon(icon, size: 18, color: AppColors.muted),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    text ?? hint ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text == null
                        ? AppText.field.copyWith(color: AppColors.hint)
                        : AppText.field,
                  ),
                ),
                const SizedBox(width: 8),
                const WaslaIcon('fwd', size: 16, color: AppColors.hint),
              ],
            ),
          ),
        ),
        if (_hasError) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: AppText.tag.copyWith(color: AppColors.error),
          ),
        ],
      ],
    );
  }
}

/// ورقة اختيار اليوم للطلب الآجل.
class _DayPickerSheet extends StatefulWidget {
  const _DayPickerSheet();

  @override
  State<_DayPickerSheet> createState() => _DayPickerSheetState();
}

class _DayPickerSheetState extends State<_DayPickerSheet> {
  late DateTime _month;

  static const List<String> _weekdays = <String>[
    'سبت',
    'أحد',
    'اثنين',
    'ثلاثاء',
    'أربعاء',
    'خميس',
    'جمعة',
  ];

  static const List<String> _monthNames = <String>[
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  @override
  void initState() {
    super.initState();
    final RequestDraft draft = RequestDraft.instance;
    final DateTime today = _today();
    _month = DateTime(draft.day.year, draft.day.month, 1);
    if (_month.isBefore(DateTime(today.year, today.month, 1))) {
      _month = DateTime(today.year, today.month, 1);
    }
  }

  static DateTime _today() {
    final DateTime now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void _shift(int months) {
    setState(() {
      _month = DateTime(_month.year, _month.month + months, 1);
    });
  }

  void _pick(DateTime day) {
    RequestDraft.instance.setDay(day);
    AppNav.back(context);
  }

  @override
  Widget build(BuildContext context) {
    final DateTime today = _today();
    final int firstWeekday = (_month.weekday + 1) % 7;
    final int daysInMonth = DateTime(_month.year, _month.month + 1, 0).day;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                '${_monthNames[_month.month - 1]} ${ar(_month.year)}',
                style: AppText.section,
              ),
            ),
            GestureDetector(
              onTap: () => _shift(-1),
              child: Container(
                width: AppSizes.minTouch,
                height: AppSizes.minTouch,
                alignment: Alignment.center,
                child: const WaslaIcon('back', size: 20, color: AppColors.navy),
              ),
            ),
            GestureDetector(
              onTap: () => _shift(1),
              child: Container(
                width: AppSizes.minTouch,
                height: AppSizes.minTouch,
                alignment: Alignment.center,
                child: const WaslaIcon('fwd', size: 20, color: AppColors.navy),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            for (final String day in _weekdays)
              Expanded(
                child: Center(child: Text(day, style: AppText.hint)),
              ),
          ],
        ),
        const SizedBox(height: 6),
        for (int row = 0; row < 6; row++)
          if (_rowHasDay(row, firstWeekday, daysInMonth))
            Row(
              children: <Widget>[
                for (int col = 0; col < 7; col++)
                  Expanded(
                    child: _cell(row, col, firstWeekday, daysInMonth, today),
                  ),
              ],
            ),
      ],
    );
  }

  bool _rowHasDay(int row, int firstWeekday, int daysInMonth) {
    final int index = row * 7 - firstWeekday + 1;
    return index <= daysInMonth;
  }

  Widget _cell(
    int row,
    int col,
    int firstWeekday,
    int daysInMonth,
    DateTime today,
  ) {
    final int dayNumber = row * 7 + col - firstWeekday + 1;
    if (dayNumber < 1 || dayNumber > daysInMonth) {
      return const SizedBox(height: 44);
    }

    final DateTime day = DateTime(_month.year, _month.month, dayNumber);
    final bool isPast = day.isBefore(today);
    final RequestDraft draft = RequestDraft.instance;
    final bool isSelected = draft.kind == RequestKind.scheduled &&
        draft.day.year == day.year &&
        draft.day.month == day.month &&
        draft.day.day == day.day;

    return GestureDetector(
      onTap: isPast ? null : () => _pick(day),
      child: Container(
        height: 44,
        margin: const EdgeInsets.all(2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.sky : Colors.transparent,
          borderRadius: BorderRadius.circular(AppSizes.r14),
        ),
        child: Text(
          ar(dayNumber),
          style: AppText.row.copyWith(
            color: isPast
                ? AppColors.disabled
                : (isSelected ? AppColors.white : AppColors.navy),
          ),
        ),
      ),
    );
  }
}
