import 'package:flutter/material.dart';

import '../../../data/models/geo_point.dart';
import '../../../data/models/transport_request.dart';
import '../../../data/models/vehicle_type.dart';

/// الخطوة اللي شاشة الخريطة بتختارها دلوقتي: مكان التحميل الأولًا ثم الوجهة.
enum RequestStop {
  pickup('مكان التحميل'),
  dropoff('الوجهة');

  const RequestStop(this.label);

  final String label;
}

/// مسودة طلب النقل بتتقاسم بين شاشات طاهر التلاتة (طلب جديد ← خريطة ← ساعة).
///
/// دي حالة محلية جوه فولدر طاهر بس (مش من `lib/data/`): الشاشة الأولى بتكتب
/// والخريطة والساعة بيكمّلوا عليها، ولما ييجي الوقت بتتحول لـ [TransportRequest]
/// وتتخزن عن طريق `AppRepositories.requests.add` زي ما الـ README بيحدد.
///
/// بتستمع للتغييرات عشان شاشة الطلب تعيد البناء أول ما ترجع من الخريطة
/// أو من ورقة الساعة، بنفس أسلوب `setState` اللي المشروع ماشي عليه
/// (بدون Cubit أو Provider أو GetX).
class RequestDraft extends ChangeNotifier {
  RequestDraft._();

  /// نقطة واحدة توصل منها الشاشات التلاتة لنفس المسودة.
  static final RequestDraft instance = RequestDraft._();

  /// نوع الطلب: حالي (النهاردة) أو آجل (يوم مختار).
  RequestKind kind = RequestKind.now;

  /// نوع المركبة المختار.
  VehicleType vehicle = VehicleType.jumbo;

  /// مكان التحميل بعد اختياره من الخريطة.
  GeoPoint? pickup;

  /// الوجهة بعد اختيارها من الخريطة.
  GeoPoint? dropoff;

  /// يوم الرحلة: النهاردة للطلب الحالي، ويوم مختار للطلب الآجل.
  DateTime day = _today();

  /// الساعة المختارة من ورقة اختيار الساعة.
  TimeOfDay? time;

  /// الخطوة اللي شاشة الخريطة مفتوحة عليها دلوقتي.
  RequestStop editing = RequestStop.pickup;

  /// وصف العفش (حقل اختياري).
  String note = '';

  /// تاريخ ووقت الطلب كامل بعد دمج اليوم والساعة.
  DateTime get when {
    final TimeOfDay picked = time ?? TimeOfDay.now();
    return DateTime(day.year, day.month, day.day, picked.hour, picked.minute);
  }

  bool get hasPickup => pickup != null;

  bool get hasDropoff => dropoff != null;

  bool get hasTime => time != null;

  /// الطلب مكتمل بياناته ويقدر «ابحث عن الطلب» يشتغل.
  bool get isComplete => hasPickup && hasDropoff && hasTime;

  static DateTime _today() {
    final DateTime now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// بيرجّع المسودة لحالة البداية (أول ما شاشة الطلب تفتح من جديد).
  void reset() {
    kind = RequestKind.now;
    vehicle = VehicleType.jumbo;
    pickup = null;
    dropoff = null;
    day = _today();
    time = null;
    editing = RequestStop.pickup;
    note = '';
    notifyListeners();
  }

  void setKind(RequestKind value) {
    kind = value;
    notifyListeners();
  }

  void setVehicle(VehicleType value) {
    vehicle = value;
    notifyListeners();
  }

  /// الكتابة في حقل الوصف بتحصل مع كل ضغطة، فمنغيرش بناء الشاشة عشان
  /// المؤشر ميتحركش من مكانه.
  void setNote(String value) {
    note = value;
  }

  void setLocation(RequestStop stop, GeoPoint point) {
    if (stop == RequestStop.pickup) {
      pickup = point;
    } else {
      dropoff = point;
    }
    notifyListeners();
  }

  void setDay(DateTime value) {
    day = DateTime(value.year, value.month, value.day);
    notifyListeners();
  }

  void setTime(TimeOfDay value) {
    time = value;
    notifyListeners();
  }

  void setEditing(RequestStop value) {
    editing = value;
    notifyListeners();
  }
}
