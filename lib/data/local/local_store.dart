import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'hive_boxes.dart';
import 'local_box.dart';
import 'local_seed.dart';

/// التخزين المحلي للتطبيق: كل البيانات على الجهاز جوه صناديق Hive.
///
/// - [open] بتتنادى مرة واحدة في `main` قبل `runApp`: بتفتح الصناديق، وبتزرع
///   البيانات الوهمية أول مرة بس.
/// - [box] بترجع الصندوق بالاسم. لو التطبيق ما فتحش Hive (زي الاختبارات)،
///   بترجع صندوق في الذاكرة بنفس البيانات المزروعة، فالشاشات بتشتغل عادي.
class LocalStore {
  LocalStore._();

  static final LocalStore instance = LocalStore._();

  final Map<String, LocalBox> _boxes = <String, LocalBox>{};
  bool _ready = false;
  bool _opened = false;

  /// هل التخزين الحقيقي (Hive) اتفتح؟ لو false يبقى شغالين في الذاكرة.
  bool get isOpened => _opened;

  /// فتح التخزين. [directory] للتجربة بس: لو اتبعت، بيتجاهل مسار التطبيق
  /// العادي ويستخدم المجلد ده (بنستخدمه في الاختبارات).
  Future<void> open({String? directory}) async {
    if (_opened) return;
    if (directory == null) {
      await Hive.initFlutter();
    } else {
      Hive.init(directory);
    }
    for (final String name in HiveBoxes.all) {
      final Box<dynamic> opened = await Hive.openBox<dynamic>(name);
      _boxes[name] = HiveLocalBox(opened);
    }
    _ready = true;
    _opened = true;
    _seedIfNeeded();
  }

  LocalBox box(String name) {
    _ensureReady();
    final LocalBox? found = _boxes[name];
    if (found != null) return found;
    final MemoryLocalBox memory = MemoryLocalBox();
    _boxes[name] = memory;
    return memory;
  }

  /// بينزّل البيانات الوهمية أول مرة بس: بعد كده اللي المستخدم عمله بيفضل زي ما هو.
  void _seedIfNeeded() {
    final LocalBox meta = box(HiveBoxes.meta);
    final dynamic version = meta.get(HiveBoxes.seedVersionKey);
    if (version is int && version >= LocalSeed.version) return;
    LocalSeed.write(this);
    meta.put(HiveBoxes.seedVersionKey, LocalSeed.version);
  }

  void _ensureReady() {
    if (_ready) return;
    _ready = true;
    for (final String name in HiveBoxes.all) {
      _boxes[name] = MemoryLocalBox();
    }
    _seedIfNeeded();
  }

  /// للاختبارات: يقفل Hive ويرجّع التخزين لحالته الأولى.
  @visibleForTesting
  Future<void> reset() async {
    if (_opened) {
      await Hive.close();
    }
    _boxes.clear();
    _ready = false;
    _opened = false;
  }
}

/// غلاف رفيع حوالين صندوق Hive عشان يلبس واجهة [LocalBox].
class HiveLocalBox implements LocalBox {
  HiveLocalBox(this._box);

  final Box<dynamic> _box;

  @override
  Iterable<dynamic> get values => _box.values;

  @override
  dynamic get(dynamic key) => _box.get(key);

  @override
  Future<void> put(dynamic key, dynamic value) => _box.put(key, value);

  @override
  Future<void> delete(dynamic key) => _box.delete(key);

  @override
  Future<int> clear() => _box.clear();
}
