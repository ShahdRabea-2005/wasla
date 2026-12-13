import 'local_box.dart';
import 'model_maps.dart';

/// السجلات المخزنة في صندوق، كخرايط.
List<Map<dynamic, dynamic>> recordsOf(LocalBox box) => <Map<dynamic, dynamic>>[
  for (final dynamic value in box.values)
    if (value is Map) value,
];

/// ترتيب لسجل جديد في آخر القايمة.
int nextSeqAtBack(LocalBox box) {
  int highest = -1;
  for (final Map<dynamic, dynamic> record in recordsOf(box)) {
    final int seq = recordSeq(record);
    if (seq > highest) highest = seq;
  }
  return highest + 1;
}

/// ترتيب لسجل جديد في أول القايمة (زي ما كان بيحصل في النسخة اللي في الذاكرة).
int nextSeqAtFront(LocalBox box) {
  int lowest = 0;
  bool seen = false;
  for (final Map<dynamic, dynamic> record in recordsOf(box)) {
    final int seq = recordSeq(record);
    if (!seen || seq < lowest) {
      lowest = seq;
      seen = true;
    }
  }
  return seen ? lowest - 1 : 0;
}
