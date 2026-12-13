import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:wasla/data/local/hive_boxes.dart';
import 'package:wasla/data/local/local_store.dart';
import 'package:wasla/data/models/app_user.dart';
import 'package:wasla/data/models/geo_point.dart';
import 'package:wasla/data/models/transport_request.dart';
import 'package:wasla/data/models/vehicle_type.dart';
import 'package:wasla/data/repositories/app_repositories.dart';

/// اختبارات التخزين المحلي: الزرع أول مرة، والحفظ بعد ما التطبيق يقفل.
void main() {
  late Directory directory;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('wasla_hive_');
    await LocalStore.instance.reset();
    await LocalStore.instance.open(directory: directory.path);
  });

  tearDown(() async {
    await LocalStore.instance.reset();
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  });

  Future<void> reopen() async {
    await _flushAll();
    await LocalStore.instance.reset();
    await LocalStore.instance.open(directory: directory.path);
  }

  test('أول فتح بيزرع البيانات الوهمية جوه Hive', () {
    expect(LocalStore.instance.isOpened, isTrue);

    expect(
      AppRepositories.requests.mine().map((TransportRequest r) => r.id),
      <String>['r1', 'r2'],
    );
    expect(
      AppRepositories.requests.open().map((TransportRequest r) => r.id),
      <String>['r3', 'r4'],
    );
    expect(AppRepositories.requests.active()?.id, 'r1');
    expect(AppRepositories.offers.forRequest('r1').length, 3);
    expect(AppRepositories.offers.mine().length, 2);
    expect(AppRepositories.trips.all().length, 2);
    expect(AppRepositories.notifications.all().length, 2);
    expect(AppRepositories.notifications.unreadCount, 1);
    expect(AppRepositories.ratings.all().length, 2);
    expect(AppRepositories.auth.clientProfile?.name, 'سارة منصور');
    expect(AppRepositories.auth.captainProfile?.name, 'أحمد سيد');
  });

  test('الإشعار المقروء بيفضل مقروء بعد إعادة الفتح', () async {
    AppRepositories.notifications.markAllRead();
    expect(AppRepositories.notifications.unreadCount, 0);

    await reopen();

    expect(AppRepositories.notifications.unreadCount, 0);
  });

  test('طلب جديد بيتحفظ ويطلع أول القايمة', () async {
    final TransportRequest created = TransportRequest(
      id: 'r-new',
      clientName: 'سارة منصور',
      kind: RequestKind.now,
      vehicle: VehicleType.dababa,
      pickup: const GeoPoint(text: 'الحي الأول', lat: 30.36, lng: 30.52),
      dropoff: const GeoPoint(text: 'الحي الثالث', lat: 30.37, lng: 30.53),
      when: DateTime(2026, 12, 12, 10),
      note: 'تجربة',
    );

    AppRepositories.requests.add(created);
    expect(AppRepositories.requests.mine().first.id, 'r-new');

    await reopen();

    expect(AppRepositories.requests.mine().first.id, 'r-new');
    expect(AppRepositories.requests.mine().length, 3);
    expect(AppRepositories.requests.mine().first.note, 'تجربة');
  });

  test('البيانات اللي المستخدم عدّلها مش بتتزرع من جديد', () async {
    final AppUser? client = AppRepositories.auth.clientProfile;
    expect(client, isNotNull);
    await AppRepositories.auth.saveClient(
      client!.copyWith(name: 'سارة بعد التعديل'),
    );

    await reopen();

    expect(AppRepositories.auth.clientProfile?.name, 'سارة بعد التعديل');
    expect(AppRepositories.requests.mine().length, 2);
  });

  test('تسجيل الدخول والخروج بيتحفظوا في صندوق الجلسة', () async {
    expect(AppRepositories.auth.currentAccount, isNull);

    await AppRepositories.auth.signInClient(
      phone: '01012345678',
      password: '123456',
    );
    expect(AppRepositories.auth.currentAccount, isA<AppUser>());

    await reopen();
    expect(AppRepositories.auth.currentAccount, isA<AppUser>());

    await AppRepositories.auth.signOut();
    await reopen();
    expect(AppRepositories.auth.currentAccount, isNull);
  });
}

Future<void> _flushAll() async {
  for (final String name in HiveBoxes.all) {
    await Hive.box<dynamic>(name).flush();
  }
}
