import 'package:flutter/material.dart';

import '../../../../core/nav/app_nav.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/arabic_numbers.dart';
import '../../../../core/widgets/w_button.dart';
import '../../../../core/widgets/w_card.dart';
import '../../../../core/widgets/w_icon.dart';
import '../../../../data/models/geo_point.dart';
import '../../../../data/repositories/app_repositories.dart';
import '../../shared/request_draft.dart';

/// أماكن مقترحة للبحث على الخريطة.
///
/// مفيش خدمة بحث حقيقية في المشروع (الـ dependencies فيه خرائط ولا geocoding
/// زي ما الـ README بيحدد)، فالقايمة دي عناوين موجودة في البيانات الوهمية
/// (`MockData`) بإحداثياتها، والبحث فيها تصفية نصية بس.
const List<GeoPoint> _suggestPlaces = <GeoPoint>[
  GeoPoint(text: 'مدينة السادات — الحي الثالث', lat: 30.3685, lng: 30.5234),
  GeoPoint(text: 'مدينة السادات — المنطقة الصناعية', lat: 30.3912, lng: 30.5401),
  GeoPoint(text: 'مدينة السادات — الحي الأول', lat: 30.3731, lng: 30.5198),
  GeoPoint(text: 'مدينة السادات — المنطقة السابعة', lat: 30.3602, lng: 30.5120),
];

/// مقياس تحويل المسافة على الخريطة الوهمية لفرق إحداثيات (درجة لكل بكسل).
const double _degreesPerPixel = 0.00008;

/// جسم شاشة «اختيار الموقع على الخريطة»: بحث فوق، خريطة توضيحية بدبوس في
/// النص، زر موقعي، كارت العنوان المختار، وزر تأكيد.
///
/// الخريطة توضيحية مرسومة بـ CustomPaint — المشروع مفيهوش حزمة خرائط زي ما
/// الـ README بيحدد، فمفيش خريطة حقيقية ولا geocoding هنا.
class MapPickerScreenContent extends StatefulWidget {
  const MapPickerScreenContent({super.key});

  @override
  State<MapPickerScreenContent> createState() => _MapPickerScreenContentState();
}

class _MapPickerScreenContentState extends State<MapPickerScreenContent> {
  final RequestDraft draft = RequestDraft.instance;

  final TextEditingController _search = TextEditingController();

  /// المكان المختار دلوقتي (نص العنوان والإحداثيات).
  GeoPoint _selected = const GeoPoint(text: '', lat: 30.3685, lng: 30.5234);

  /// إزاحة تحريك الخريطة الوهمية تحت الدبوس الثابت.
  Offset _offset = Offset.zero;

  @override
  void initState() {
    super.initState();
    final GeoPoint? existing = draft.editing == RequestStop.pickup
        ? draft.pickup
        : draft.dropoff;
    if (existing != null) {
      _selected = existing;
    } else {
      // أول مكان افتراضي: عنوان العميل المسجل على الجهاز، أو عنوان بيانات
      // التجربة لو مفيش بيانات محفوظة.
      final String address =
          AppRepositories.auth.clientProfile?.address ?? '';
      _selected = _selected.copyWith(
        text: address.isEmpty ? 'مدينة السادات — الحي الثالث' : address,
      );
    }
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  RequestStop get _stop => draft.editing;

  /// العناوين المطابقة لنص البحث.
  List<GeoPoint> get _results {
    final String query = _search.text.trim();
    if (query.isEmpty) return _suggestPlaces;
    return _suggestPlaces
        .where((GeoPoint place) => place.text.contains(query))
        .toList(growable: false);
  }

  void _choose(GeoPoint place) {
    setState(() {
      _selected = place;
      _offset = Offset.zero;
      _search.clear();
    });
  }

  void _pan(DragUpdateDetails details) {
    final Offset next = _offset - details.delta;
    setState(() {
      _offset = Offset(
        next.dx.clamp(-240, 240),
        next.dy.clamp(-240, 240),
      );
    });
  }

  /// زر موقعي: بيرجّع الخريطة للنص وبيحدد عنوان العميل من بياناته المحفوظة.
  void _recenter() {
    setState(() {
      _offset = Offset.zero;
      _selected = _selected.copyWith(
        text: 'مدينة السادات — الحي الثالث، عمارة ١٢',
        lat: 30.3685,
        lng: 30.5234,
      );
    });
  }

  /// إحداثيات المكان المختار بعد حساب إزاحة التحريك.
  (double, double) get _coords {
    final double lat = _selected.lat - _offset.dy * _degreesPerPixel;
    final double lng = _selected.lng + _offset.dx * _degreesPerPixel;
    return (lat, lng);
  }

  void _confirm() {
    final (double lat, double lng) = _coords;
    draft.setLocation(
      _stop,
      _selected.copyWith(lat: lat, lng: lng),
    );
    AppNav.back(context);
  }

  @override
  Widget build(BuildContext context) {
    final (double lat, double lng) = _coords;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // البحث: نص التصميم «ابحث عن مكان».
        _SearchBar(
          controller: _search,
          onChanged: (_) => setState(() {}),
          results: _results,
          onPick: _choose,
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.cardRadiusLarge),
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                GestureDetector(
                  onPanUpdate: _pan,
                  child: CustomPaint(
                    painter: _IllustratedMapPainter(offset: _offset),
                  ),
                ),
                // الدبوس ثابت في نص الخريطة.
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const WaslaIcon(
                        'pin',
                        size: 44,
                        color: AppColors.sky,
                      ),
                      const SizedBox(height: 2),
                      Container(
                        width: 10,
                        height: 3,
                        decoration: BoxDecoration(
                          color: AppColors.navy.withAlpha(60),
                          borderRadius: BorderRadius.circular(AppSizes.pill),
                        ),
                      ),
                    ],
                  ),
                ),
                // زر موقعي في الركن الأيسر السفلي زي الصفحة ٤.
                Positioned(
                  left: 14,
                  bottom: 14,
                  child: _MapControlButton(
                    icon: 'locate',
                    onTap: _recenter,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        WCard(
          child: Row(
            children: <Widget>[
              WaslaIcon(
                _stop == RequestStop.pickup ? 'pin' : 'flag',
                size: 18,
                color: AppColors.sky,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(_stop.label, style: AppText.label),
                    const SizedBox(height: 2),
                    Text(
                      _selected.text.isEmpty ? 'موقع محدد على الخريطة' : _selected.text,
                      style: AppText.rowSoft,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${ar(lat.toStringAsFixed(4))}، ${ar(lng.toStringAsFixed(4))}',
                      style: AppText.hint,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        WButton(
          label: _stop == RequestStop.pickup
              ? 'تأكيد مكان التحميل'
              : 'تأكيد مكان الوجهة',
          onPressed: _confirm,
        ),
      ],
    );
  }
}

/// حقل البحث + قايمة الاقتراحات اللي بتظهر وهو بيكتب.
class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.results,
    required this.onPick,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final List<GeoPoint> results;
  final ValueChanged<GeoPoint> onPick;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Container(
          height: AppSizes.fieldHeight,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppSizes.fieldRadius),
            border: Border.all(
              color: AppColors.border,
              width: AppSizes.fieldBorder,
            ),
          ),
          child: Row(
            children: <Widget>[
              const WaslaIcon('search', size: 18, color: AppColors.muted),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: controller,
                  onChanged: onChanged,
                  style: AppText.field,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: 'ابحث عن مكان',
                    hintStyle: AppText.field.copyWith(color: AppColors.hint),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (controller.text.trim().isNotEmpty && results.isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          for (final GeoPoint place in results)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: WCard(
                onTap: () => onPick(place),
                child: Row(
                  children: <Widget>[
                    const WaslaIcon('pin', size: 16, color: AppColors.sky),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        place.text,
                        style: AppText.rowSoft,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ],
    );
  }
}

/// زر دائري صغير فوق الخريطة (زر موقعي).
class _MapControlButton extends StatelessWidget {
  const _MapControlButton({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.minTouch,
      height: AppSizes.minTouch,
      child: Material(
        color: AppColors.white,
        shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Center(
            child: WaslaIcon(icon, size: 20, color: AppColors.navy),
          ),
        ),
      ),
    );
  }
}

/// خريطة توضيحية مرسومة: شوارع ومربعات ومساحات خضراء بألوان الهوية.
///
/// الشكل بيتحرّك مع الإزاحة عشان يحس المستخدم إنه بينقل الخريطة تحت الدبوس.
class _IllustratedMapPainter extends CustomPainter {
  _IllustratedMapPainter({required this.offset});

  final Offset offset;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = AppColors.white,
    );

    // مساحة خضراء (حديقة) بتتحرك مع الخريطة.
    final Paint parkPaint = Paint()..color = AppColors.sky100;
    final Offset parkOrigin = Offset(-60 + offset.dx, -70 + offset.dy);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        parkOrigin & const Size(150, 120),
        const Radius.circular(16),
      ),
      parkPaint,
    );

    // مربعات عمارات (كتل) ألوانها خفيفة.
    final Paint blockPaint = Paint()..color = AppColors.sand;
    const double cell = 56;
    for (double x = -cell; x < size.width + cell; x += cell) {
      for (double y = -cell; y < size.height + cell; y += cell) {
        final Offset origin = Offset(x + offset.dx, y + offset.dy);
        final int hash =
            ((origin.dx / cell).round() * 7 + (origin.dy / cell).round() * 13)
                .abs();
        if (hash % 3 == 0) continue;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              origin.dx + 8,
              origin.dy + 8,
              cell - 16,
              cell - 16,
            ),
            const Radius.circular(10),
          ),
          blockPaint,
        );
      }
    }

    // شوارع: خطوط رفيعة كل خلية، وشريطين عريضين (طريق رئيسي).
    final Paint streetPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 2;
    final Paint avenuePaint = Paint()
      ..color = AppColors.hair
      ..strokeWidth = 10;
    for (double x = -cell; x < size.width + cell; x += cell) {
      final double dx = x + offset.dx;
      canvas.drawLine(Offset(dx, 0), Offset(dx, size.height), streetPaint);
    }
    for (double y = -cell; y < size.height + cell; y += cell) {
      final double dy = y + offset.dy;
      canvas.drawLine(Offset(0, dy), Offset(size.width, dy), streetPaint);
    }
    final double avenueX = ((size.width / 2 + offset.dx) ~/ cell) * cell - offset.dx;
    final double avenueY = ((size.height / 2 + offset.dy) ~/ cell) * cell - offset.dy;
    canvas.drawLine(
      Offset(avenueX + 8, 0),
      Offset(avenueX + 8, size.height),
      avenuePaint,
    );
    canvas.drawLine(
      Offset(0, avenueY + 8),
      Offset(size.width, avenueY + 8),
      avenuePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _IllustratedMapPainter oldDelegate) {
    return oldDelegate.offset != offset;
  }
}
