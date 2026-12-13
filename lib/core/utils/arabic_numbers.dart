/// الأرقام في العرض عربية-هندية، وأرقام الموبايل لاتينية (قرار مفتوح في ملف التصميم).
///
/// استخدم [ar] لأي رقم يظهر في واجهة (سعر، مسافة، وقت)، و[arPhone] لأرقام التليفون.
const List<String> _arabicDigits = <String>[
  '٠',
  '١',
  '٢',
  '٣',
  '٤',
  '٥',
  '٦',
  '٧',
  '٨',
  '٩',
];

/// يحوّل الأرقام اللاتينية في [value] إلى عربية-هندية.
String ar(Object? value) {
  if (value == null) return '';
  final String text = value.toString();
  final StringBuffer buffer = StringBuffer();
  for (final int rune in text.runes) {
    final int digit = rune - 0x30;
    if (digit >= 0 && digit <= 9) {
      buffer.write(_arabicDigits[digit]);
    } else {
      buffer.writeCharCode(rune);
    }
  }
  return buffer.toString();
}

/// رقم موبايل لاتيني كما هو (بدون تحويل).
String arPhone(String phone) => phone;

/// سعر بالجنيه: ٧٥٠ ج.م
String egp(num price) {
  final String number = price == price.roundToDouble()
      ? ar(price.toInt())
      : ar(price.toStringAsFixed(1));
  return '$number ج.م';
}

/// مسافة بالكيلومتر: ٢٫٦ كم
String km(num value) => '${ar(value.toStringAsFixed(1))} كم';

/// مدة بالدقائق: ٦ دقيقة
String minutes(int value) => '${ar(value)} دقيقة';

/// تاريخ قصير: ١٢ ديسمبر
String shortDate(DateTime date) {
  const List<String> months = <String>[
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
  return '${ar(date.day)} ${months[date.month - 1]}';
}

/// وقت: ٥:٣٠ م
String clock(DateTime date) {
  final int hour24 = date.hour;
  final int hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
  final String period = hour24 < 12 ? 'ص' : 'م';
  return '${ar(hour12)}:${ar(date.minute.toString().padLeft(2, '0'))} $period';
}
