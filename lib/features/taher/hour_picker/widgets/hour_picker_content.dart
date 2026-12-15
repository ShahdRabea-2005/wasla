import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../shared/request_draft.dart';

/// جسم ورقة «اختيار الساعة (المغادرة)»: قيم الساعة والدقيقة، ص / م،
/// قرص ساعة بيتحكم فيه باللمس، وإلغاء / تأكيد.
///
/// الساعة المختارة بتتكتب في [RequestDraft] وترجع لفورم الطلب اللي فتحها.
/// ملاحظة التصميم بتقول إن أقل مدة قبل الرحلة المجدولة «غير محددة»، فمفيش
/// أي قاعدة تحقق على الوقت هنا لحد ما التصميم النهائي يأكد النص.
class TimePickerScreenContent extends StatefulWidget {
  const TimePickerScreenContent({super.key});

  @override
  State<TimePickerScreenContent> createState() =>
      _TimePickerScreenContentState();
}

class _TimePickerScreenContentState extends State<TimePickerScreenContent> {
  /// حجم قرص الساعة (بيتسع جوه عرض ٣٦٠ مع الهامش).
  static const double _clockSize = 236;

  /// الساعة بنظام ١٢ (١..١٢).
  int _hour = 12;

  /// الدقيقة بخطوات ٥ دقايق.
  int _minute = 0;

  /// م (مساءً) = true، ص (صباحًا) = false.
  bool _pm = false;

  @override
  void initState() {
    super.initState();
    final TimeOfDay initial = RequestDraft.instance.time ?? TimeOfDay.now();
    _pm = initial.hour >= 12;
    final int hour12 = initial.hour % 12;
    _hour = hour12 == 0 ? 12 : hour12;
    _minute = ((initial.minute + 2) ~/ 5) * 5 % 60;
  }

  TimeOfDay get _asTimeOfDay {
    final int hour24 = _pm ? (_hour == 12 ? 12 : _hour + 12) : (_hour == 12 ? 0 : _hour);
    return TimeOfDay(hour: hour24, minute: _minute);
  }

  void _tapClock(Offset localPosition, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double dx = localPosition.dx - center.dx;
    final double dy = localPosition.dy - center.dy;
    final double distance = math.sqrt(dx * dx + dy * dy);
    // لمسة جوه النص أو بره القرص مبتغيرش.
    if (distance < 24 || distance > size.width / 2) return;

    final double degrees = math.atan2(dy, dx) * 180 / math.pi + 90;
    final double normalized = (degrees + 360) % 360;
    final int tapped = (normalized / 30).round() % 12;
    setState(() => _hour = tapped == 0 ? 12 : tapped);
  }

  void _cancel() {
    AppNav.back(context);
  }

  void _confirm() {
    RequestDraft.instance.setTime(_asTimeOfDay);
    AppNav.back(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            const Expanded(
              child: Text(
                'اختيار الساعة (المغادرة)',
                style: AppText.screenTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: _cancel,
              child: Container(
                width: AppSizes.minTouch,
                height: AppSizes.minTouch,
                alignment: Alignment.center,
                child: const WaslaIcon('x', size: 18, color: AppColors.muted),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // قيم الساعة والدقيقة منفصلة زي التصميم، وجنبها ص / م.
        Row(
          children: <Widget>[
            _ValueBox(text: ar(_hour), label: 'الساعة'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Text(':', style: AppText.screenTitle),
            ),
            _ValueBox(
              text: ar(_minute.toString().padLeft(2, '0')),
              label: 'الدقيقة',
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Row(
                children: <Widget>[
                  Expanded(child: _periodChip('ص', !_pm)),
                  const SizedBox(width: 8),
                  Expanded(child: _periodChip('م', _pm)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // قرص الساعة.
        Center(
          child: GestureDetector(
            onTapUp: (TapUpDetails details) => _tapClock(
              details.localPosition,
              const Size(_clockSize, _clockSize),
            ),
            child: SizedBox(
              width: _clockSize,
              height: _clockSize,
              child: CustomPaint(
                painter: _ClockPainter(
                  hour: _hour,
                  minute: _minute,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('الدقائق', style: AppText.label),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (int m = 0; m < 60; m += 5) _minuteChip(m),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: <Widget>[
            Expanded(
              child: WButton(
                label: 'إلغاء',
                kind: WButtonKind.secondary,
                onPressed: _cancel,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WButton(label: 'تأكيد', onPressed: _confirm),
            ),
          ],
        ),
      ],
    );
  }

  Widget _periodChip(String label, bool active) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _pm = label == 'م'),
      child: Container(
        height: AppSizes.buttonSmall,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? AppColors.sky100 : AppColors.sand,
          borderRadius: BorderRadius.circular(AppSizes.pill),
          border: Border.all(
            color: active ? AppColors.sky : Colors.transparent,
            width: AppSizes.fieldBorder,
          ),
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

  Widget _minuteChip(int minute) {
    final bool active = _minute == minute;
    return GestureDetector(
      onTap: () => setState(() => _minute = minute),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: active ? AppColors.sky : AppColors.sand,
          borderRadius: BorderRadius.circular(AppSizes.pill),
        ),
        // widthFactor عشان الchip تنكمش على عرض النص وتنفع جوه Wrap.
        child: Center(
          widthFactor: 1,
          child: Text(
            ar(minute.toString().padLeft(2, '0')),
            style: AppText.tag.copyWith(
              color: active ? AppColors.white : AppColors.navy700,
            ),
          ),
        ),
      ),
    );
  }
}

/// صندوق قيمة (ساعة أو دقيقة) بنفس حدود حقول التطبيق، والتسمية تحته.
class _ValueBox extends StatelessWidget {
  const _ValueBox({required this.text, required this.label});

  final String text;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 64,
          height: AppSizes.fieldHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.sand,
            borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
            border: Border.all(color: AppColors.border),
          ),
          child: Text(text, style: AppText.screenTitle),
        ),
        const SizedBox(height: 2),
        Text(label, style: AppText.hint),
      ],
    );
  }
}

/// قرص الساعة: أرقام ١..١٢، عقرب ساعات للساعة المختارة وعقرب دقائق
/// للدقيقة المختارة، والرقم المختار عليه دايرة سماوية.
class _ClockPainter extends CustomPainter {
  _ClockPainter({required this.hour, required this.minute});

  final int hour;
  final int minute;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = size.width / 2;

    // خلفية القرص.
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.border
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppSizes.fieldBorder,
    );

    // العلامات: ٦٠ علامة دقيقة، وكل خمس علامات خط أطول وأغمق.
    final Paint minorTick = Paint()
      ..color = AppColors.hair
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    final Paint majorTick = Paint()
      ..color = AppColors.border
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    for (int i = 0; i < 60; i++) {
      final bool major = i % 5 == 0;
      final double angle = i * 6 * math.pi / 180 - math.pi / 2;
      final double outer = radius - 6;
      final double inner = major ? outer - 10 : outer - 5;
      canvas.drawLine(
        Offset(
          center.dx + outer * math.cos(angle),
          center.dy + outer * math.sin(angle),
        ),
        Offset(
          center.dx + inner * math.cos(angle),
          center.dy + inner * math.sin(angle),
        ),
        major ? majorTick : minorTick,
      );
    }

    // أرقام الساعات ١..١٢ (عربية-هندية).
    for (int i = 1; i <= 12; i++) {
      final double angle = i * 30 * math.pi / 180 - math.pi / 2;
      final Offset numberCenter = Offset(
        center.dx + (radius - 34) * math.cos(angle),
        center.dy + (radius - 34) * math.sin(angle),
      );
      final bool selected = i == hour;
      if (selected) {
        canvas.drawCircle(numberCenter, 15, Paint()..color = AppColors.sky);
      }
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: ar(i),
          style: AppText.row.copyWith(
            fontSize: 13,
            color: selected ? AppColors.white : AppColors.navy,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      painter.layout();
      painter.paint(
        canvas,
        numberCenter - Offset(painter.width / 2, painter.height / 2),
      );
    }

    // عقرب الدقائق (أرفع وأطول) وعقرب الساعات.
    _drawHand(
      canvas,
      center,
      angleDeg: minute * 6 - 90,
      length: radius - 44,
      width: 2.5,
      color: AppColors.navy700,
    );
    _drawHand(
      canvas,
      center,
      angleDeg: hour * 30 - 90,
      length: radius - 62,
      width: 3.5,
      color: AppColors.navy,
    );
    canvas.drawCircle(center, 4.5, Paint()..color = AppColors.navy);
  }

  void _drawHand(
    Canvas canvas,
    Offset center, {
    required double angleDeg,
    required double length,
    required double width,
    required Color color,
  }) {
    final double angle = angleDeg * math.pi / 180;
    canvas.drawLine(
      center,
      Offset(
        center.dx + length * math.cos(angle),
        center.dy + length * math.sin(angle),
      ),
      Paint()
        ..color = color
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ClockPainter oldDelegate) {
    return oldDelegate.hour != hour || oldDelegate.minute != minute;
  }
}
