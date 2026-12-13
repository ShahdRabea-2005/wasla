import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_sizes.dart';

/// مجموعة أيقونات التصميم: ٣٥ أيقونة خطية على شبكة ٢٤ × ٢٤، سُمك ١٫٧٥، أطراف مستديرة.
///
/// المسارات محوّلة من ملف التصميم إلى أوامر مطلقة (M / L / C / Q / Z) عشان ترسم في Flutter
/// بدون أي مكتبة خارجية. الاستخدام: `WaslaIcon('home', size: 22)`.
class WaslaIcons {
  const WaslaIcons._();

  /// الاسم العربي لكل أيقونة (يظهر في تبويب الأيقونات في ملف التصميم).
  static const Map<String, String> labels = <String, String>{
    'home': 'الرئيسية',
    'list': 'الطلبات',
    'bell': 'الإشعارات',
    'user': 'الحساب',
    'truck': 'الشاحنة',
    'pin': 'موقع',
    'flag': 'وجهة',
    'clock': 'وقت',
    'calendar': 'تاريخ',
    'check': 'تم',
    'back': 'رجوع (RTL)',
    'fwd': 'تقدم (RTL)',
    'plus': 'إضافة',
    'x': 'إغلاق',
    'star': 'تقييم',
    'phone': 'اتصال',
    'mail': 'بريد',
    'lock': 'كلمة السر',
    'eye': 'إظهار',
    'camera': 'رفع صورة',
    'shield': 'توثيق',
    'id': 'بطاقة',
    'car': 'مركبة',
    'search': 'بحث',
    'locate': 'موقعي',
    'info': 'معلومة',
    'alert': 'تنبيه',
    'chat': 'ملاحظة',
    'logout': 'خروج',
    'edit': 'تعديل',
    'cash': 'سعر',
    'nav': 'اتجاه',
    'google': 'Google',
    'help': 'مساعدة',
    'box': 'عفش',
  };

  /// مسار كل أيقونة، viewBox = 0 0 24 24.
  static const Map<String, String> data = <String, String>{
    'home': 'M 3 11 L 12 3 L 21 11 M 5 10 L 5 20 L 10 20 L 10 14 L 14 14 L 14 20 L 19 20 L 19 10',
    'list': 'M 8 4 L 16 4 L 17 6 L 19 6 C 19.55 6 20 6.45 20 7 L 20 20 C 20 20.55 19.55 21 19 21 L 5 21 C 4.45 21 4 20.55 4 20 L 4 7 C 4 6.45 4.45 6 5 6 L 7 6 Z M 8 11 L 16 11 M 8 15 L 14 15',
    'bell': 'M 6 16 L 6 11 C 6 7.69 8.69 5 12 5 C 15.31 5 18 7.69 18 11 L 18 16 L 20 18 L 4 18 Z M 10 21 L 14 21',
    'user': 'M 12 12 C 14.21 12 16 10.21 16 8 C 16 5.79 14.21 4 12 4 C 9.79 4 8 5.79 8 8 C 8 10.21 9.79 12 12 12 Z M 4 21 C 4 16.58 7.58 13 12 13 C 16.42 13 20 16.58 20 21',
    'truck': 'M 2 6 L 13 6 L 13 16 L 2 16 Z M 13 9 L 17 9 L 21 13 L 21 16 L 13 16 Z M 6 19 C 7.1 19 8 18.1 8 17 C 8 15.9 7.1 15 6 15 C 4.9 15 4 15.9 4 17 C 4 18.1 4.9 19 6 19 Z M 17 19 C 18.1 19 19 18.1 19 17 C 19 15.9 18.1 15 17 15 C 15.9 15 15 15.9 15 17 C 15 18.1 15.9 19 17 19 Z',
    'pin': 'M 12 22 C 12 22 19 15.5 19 10 C 19 6.13 15.87 3 12 3 C 8.13 3 5 6.13 5 10 C 5 15.5 12 22 12 22 Z M 12 12 C 13.38 12 14.5 10.88 14.5 9.5 C 14.5 8.12 13.38 7 12 7 C 10.62 7 9.5 8.12 9.5 9.5 C 9.5 10.88 10.62 12 12 12 Z',
    'flag': 'M 5 21 L 5 4 M 5 4 L 16 4 L 14 8 L 16 12 L 5 12',
    'clock': 'M 12 21 C 16.97 21 21 16.97 21 12 C 21 7.03 16.97 3 12 3 C 7.03 3 3 7.03 3 12 C 3 16.97 7.03 21 12 21 Z M 12 7 L 12 12 L 15 14',
    'calendar': 'M 4 6 L 20 6 L 20 20 L 4 20 Z M 4 10 L 20 10 M 8 3 L 8 7 M 16 3 L 16 7',
    'check': 'M 5 12.5 L 9.5 17 L 19 7.5',
    'back': 'M 9 5 L 16 12 L 9 19',
    'fwd': 'M 15 5 L 8 12 L 15 19',
    'plus': 'M 12 5 L 12 19 M 5 12 L 19 12',
    'x': 'M 6 6 L 18 18 M 18 6 L 6 18',
    'star': 'M 12 3.5 L 14.6 8.9 L 20.5 9.7 L 16.2 13.8 L 17.2 19.7 L 12 16.9 L 6.8 19.7 L 7.8 13.8 L 3.5 9.7 L 9.4 8.9 Z',
    'phone': 'M 5 4 L 9 4 L 11 9 L 8.5 10.5 C 9.57 12.67 11.33 14.43 13.5 15.5 L 15 13 L 20 15 L 20 19 C 20 20.1 19.1 21 18 21 C 9.93 20.51 3.49 14.07 3 6 C 3 4.9 3.9 4 5 4 Z',
    'mail': 'M 3 6 L 21 6 L 21 18 L 3 18 Z M 3 7 L 12 14 L 21 7',
    'lock': 'M 6 11 L 18 11 L 18 20 L 6 20 Z M 8 11 L 8 8 C 8 5.79 9.79 4 12 4 C 14.21 4 16 5.79 16 8 L 16 11',
    'eye': 'M 2 12 C 2 12 6 5 12 5 C 18 5 22 12 22 12 C 22 12 18 19 12 19 C 6 19 2 12 2 12 Z M 12 15 C 13.66 15 15 13.66 15 12 C 15 10.34 13.66 9 12 9 C 10.34 9 9 10.34 9 12 C 9 13.66 10.34 15 12 15 Z',
    'camera': 'M 3 8 L 7 8 L 9 5 L 15 5 L 17 8 L 21 8 L 21 20 L 3 20 Z M 12 17 C 13.93 17 15.5 15.43 15.5 13.5 C 15.5 11.57 13.93 10 12 10 C 10.07 10 8.5 11.57 8.5 13.5 C 8.5 15.43 10.07 17 12 17 Z',
    'shield': 'M 12 3 L 20 6 L 20 12 C 20 17 16.5 20 12 21 C 7.5 20 4 17 4 12 L 4 6 Z M 8.5 12 L 11 14.5 L 16 9.5',
    'id': 'M 3 5 L 21 5 L 21 19 L 3 19 Z M 7 10 L 11 10 M 7 14 L 13 14 M 16 10 L 17 10',
    'car': 'M 4 16 L 4 12 L 6 7 L 18 7 L 20 12 L 20 16 Z M 4 16 L 4 18 L 7 18 L 7 16 M 17 16 L 17 18 L 20 18 L 20 16 M 7 12 L 17 12',
    'search': 'M 11 18 C 14.87 18 18 14.87 18 11 C 18 7.13 14.87 4 11 4 C 7.13 4 4 7.13 4 11 C 4 14.87 7.13 18 11 18 Z M 20 20 L 16 16',
    'locate': 'M 12 20 C 16.42 20 20 16.42 20 12 C 20 7.58 16.42 4 12 4 C 7.58 4 4 7.58 4 12 C 4 16.42 7.58 20 12 20 Z M 12 15 C 13.66 15 15 13.66 15 12 C 15 10.34 13.66 9 12 9 C 10.34 9 9 10.34 9 12 C 9 13.66 10.34 15 12 15 Z M 12 2 L 12 4 M 12 20 L 12 22 M 2 12 L 4 12 M 20 12 L 22 12',
    'info': 'M 12 21 C 16.97 21 21 16.97 21 12 C 21 7.03 16.97 3 12 3 C 7.03 3 3 7.03 3 12 C 3 16.97 7.03 21 12 21 Z M 12 11 L 12 17 M 12 7.5 L 12 8',
    'alert': 'M 12 3 L 22 21 L 2 21 Z M 12 10 L 12 15 M 12 18 L 12 18.5',
    'chat': 'M 4 5 L 20 5 L 20 16 L 9 16 L 4 20 Z',
    'logout':
        'M 10 4 L 5 4 L 5 20 L 10 20 M 14 8 L 18 12 L 14 16 M 18 12 L 9 12',
    'edit': 'M 4 20 L 8 20 L 19 9 L 15 5 L 4 16 Z M 13 7 L 17 11',
    'cash': 'M 3 7 L 21 7 L 21 17 L 3 17 Z M 12 14.5 C 13.38 14.5 14.5 13.38 14.5 12 C 14.5 10.62 13.38 9.5 12 9.5 C 10.62 9.5 9.5 10.62 9.5 12 C 9.5 13.38 10.62 14.5 12 14.5 Z',
    'nav': 'M 12 3 L 19 20 L 12 16 L 5 20 Z',
    'google': 'M 20 12 C 20 15.8 17.34 19.07 13.62 19.84 C 9.9 20.61 6.16 18.66 4.65 15.18 C 3.15 11.69 4.31 7.63 7.42 5.45 C 10.53 3.28 14.74 3.59 17.5 6.2 M 12 12 L 20 12',
    'help': 'M 12 21 C 16.97 21 21 16.97 21 12 C 21 7.03 16.97 3 12 3 C 7.03 3 3 7.03 3 12 C 3 16.97 7.03 21 12 21 Z M 9.5 9.5 C 9.5 8.25 10.43 7.2 11.66 7.03 C 12.9 6.86 14.07 7.63 14.41 8.83 C 14.74 10.04 14.14 11.3 13 11.8 C 12.3 12.2 12 12.7 12 13.5 M 12 17 L 12 17.5',
    'box': 'M 3 8 L 12 4 L 21 8 L 21 17 L 12 21 L 3 17 Z M 3 8 L 12 12 L 21 8 M 12 12 L 12 21',
  };

  /// كل الأسماء، بالترتيب.
  static List<String> get names => data.keys.toList(growable: false);
}

/// أيقونة من مجموعة وصلة. ترسم بمسار SVG بنفس سُمك خط التصميم.
class WaslaIcon extends StatelessWidget {
  const WaslaIcon(
    this.name, {
    super.key,
    this.size = 20,
    this.color,
    this.strokeWidth = AppSizes.iconStroke,
    this.filled = false,
  });

  /// اسم الأيقونة من [WaslaIcons.data].
  final String name;
  final double size;
  final Color? color;
  final double strokeWidth;

  /// لو true المسار يتملي (للنجوم والتقييم) بدل ما يرسم خط.
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _WaslaIconPainter(
          data: WaslaIcons.data[name] ?? WaslaIcons.data['info']!,
          color: color ?? AppColors.navy,
          strokeWidth: strokeWidth,
          filled: filled,
        ),
      ),
    );
  }
}

class _WaslaIconPainter extends CustomPainter {
  _WaslaIconPainter({
    required this.data,
    required this.color,
    required this.strokeWidth,
    required this.filled,
  });

  final String data;
  final Color color;
  final double strokeWidth;
  final bool filled;

  static final Map<String, Path> _cache = <String, Path>{};

  @override
  void paint(Canvas canvas, Size size) {
    final double scale = size.width / AppSizes.iconGrid;
    final Path base = _cache.putIfAbsent(data, () => _parse(data));
    final Path path = base.transform(
      Float64List.fromList(<double>[
        scale,
        0,
        0,
        0,
        0,
        scale,
        0,
        0,
        0,
        0,
        1,
        0,
        0,
        0,
        0,
        1,
      ]),
    );
    final Paint paint = Paint()
      ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
      ..color = color
      ..strokeWidth = strokeWidth * scale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WaslaIconPainter oldDelegate) {
    return oldDelegate.data != data ||
        oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.filled != filled;
  }

  static Path _parse(String data) {
    final Path path = Path();
    final List<String> tokens = data.trim().split(RegExp(r'\s+'));
    int i = 0;
    double cx = 0;
    double cy = 0;
    while (i < tokens.length) {
      final String command = tokens[i];
      i++;
      switch (command) {
        case 'M':
          cx = double.parse(tokens[i]);
          cy = double.parse(tokens[i + 1]);
          path.moveTo(cx, cy);
          i += 2;
          break;
        case 'L':
          cx = double.parse(tokens[i]);
          cy = double.parse(tokens[i + 1]);
          path.lineTo(cx, cy);
          i += 2;
          break;
        case 'C':
          path.cubicTo(
            double.parse(tokens[i]),
            double.parse(tokens[i + 1]),
            double.parse(tokens[i + 2]),
            double.parse(tokens[i + 3]),
            double.parse(tokens[i + 4]),
            double.parse(tokens[i + 5]),
          );
          cx = double.parse(tokens[i + 4]);
          cy = double.parse(tokens[i + 5]);
          i += 6;
          break;
        case 'Q':
          path.quadraticBezierTo(
            double.parse(tokens[i]),
            double.parse(tokens[i + 1]),
            double.parse(tokens[i + 2]),
            double.parse(tokens[i + 3]),
          );
          cx = double.parse(tokens[i + 2]);
          cy = double.parse(tokens[i + 3]);
          i += 4;
          break;
        case 'Z':
          path.close();
          break;
        default:
          // أمر غير معروف: نتجاهله بدل ما نكسر الرسم.
          break;
      }
    }
    return path;
  }
}
