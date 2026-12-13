/// صندوق تخزين محلي بواجهة واحدة، بيتنفذ مرتين:
///
/// - فوق Hive لما التطبيق يشتغل عادي ([LocalStore.open]).
/// - فوق الذاكرة لما الـ Hive ما يكونش اتفتح (زي الاختبارات)، عشان الشاشات
///   تشتغل من غير أي إعداد.
///
/// المستودعات بتتعامل مع الواجهة دي بس، فمش بتعرف هي بتقرأ من Hive ولا من الذاكرة.
abstract class LocalBox {
  /// كل القيم اللي في الصندوق.
  Iterable<dynamic> get values;

  dynamic get(dynamic key);

  Future<void> put(dynamic key, dynamic value);

  Future<void> delete(dynamic key);

  Future<int> clear();
}

/// صندوق في الذاكرة: نفس القراية والكتابة، بس من غير ملفات (بيضيع مع التطبيق).
class MemoryLocalBox implements LocalBox {
  final Map<dynamic, dynamic> _data = <dynamic, dynamic>{};

  @override
  Iterable<dynamic> get values => _data.values;

  @override
  dynamic get(dynamic key) => _data[key];

  @override
  Future<void> put(dynamic key, dynamic value) async {
    _data[key] = value;
  }

  @override
  Future<void> delete(dynamic key) async {
    _data.remove(key);
  }

  @override
  Future<int> clear() async {
    final int count = _data.length;
    _data.clear();
    return count;
  }
}
