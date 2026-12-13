import '../local/hive_boxes.dart';
import '../local/local_box.dart';
import '../local/local_store.dart';
import '../local/model_maps.dart';
import '../models/app_user.dart';
import '../models/captain.dart';

/// تسجيل الدخول والخروج. كله محلي: الحساب والجلسة على الجهاز.
abstract class AuthRepository {
  /// بترجع بيانات المستخدم لو الرقم وكلمة السر مش فاضيين.
  Future<AppUser?> signInClient({
    required String phone,
    required String password,
  });

  /// بترجع بيانات الكابتن لو البيانات مش فاضية.
  Future<Captain?> signInCaptain({
    required String phone,
    required String password,
  });

  Future<void> signOut();

  /// اللي داخل دلوقتي (null يعني مفيش حد).
  Object? get currentAccount;

  /// بيانات العميل المحفوظة على الجهاز (بتفضل موجودة حتى بعد الخروج).
  AppUser? get clientProfile;

  /// بيانات الكابتن المحفوظة على الجهاز.
  Captain? get captainProfile;

  Future<void> saveClient(AppUser user);

  Future<void> saveCaptain(Captain captain);

  /// تسجيل حساب جديد: بيحفظ البيانات ويفتح الجلسة على طول.
  Future<AppUser?> signUpClient(AppUser user);

  Future<Captain?> signUpCaptain(Captain captain);
}

/// نفس الواجهة، بس فوق صناديق Hive: الجلسة والبيانات بتفضل بعد ما التطبيق يقفل.
class HiveAuthRepository implements AuthRepository {
  LocalBox get _session => LocalStore.instance.box(HiveBoxes.session);

  LocalBox get _profiles => LocalStore.instance.box(HiveBoxes.profiles);

  @override
  Object? get currentAccount {
    final dynamic record = _session.get(HiveBoxes.sessionKey);
    if (record is! Map) return null;
    final dynamic role = record['role'];
    if (role == HiveBoxes.roleClient) return clientProfile;
    if (role == HiveBoxes.roleCaptain) return captainProfile;
    return null;
  }

  @override
  AppUser? get clientProfile {
    final dynamic record = _profiles.get(HiveBoxes.clientProfileKey);
    return record is Map ? appUserFromMap(record) : null;
  }

  @override
  Captain? get captainProfile {
    final dynamic record = _profiles.get(HiveBoxes.captainProfileKey);
    return record is Map ? captainFromMap(record) : null;
  }

  @override
  Future<AppUser?> signInClient({
    required String phone,
    required String password,
  }) async {
    if (phone.trim().isEmpty || password.trim().isEmpty) return null;
    final AppUser? user = clientProfile;
    if (user == null) return null;
    await _startSession(HiveBoxes.roleClient, user.id);
    return user;
  }

  @override
  Future<Captain?> signInCaptain({
    required String phone,
    required String password,
  }) async {
    if (phone.trim().isEmpty || password.trim().isEmpty) return null;
    final Captain? captain = captainProfile;
    if (captain == null) return null;
    await _startSession(HiveBoxes.roleCaptain, captain.id);
    return captain;
  }

  @override
  Future<void> signOut() async {
    await _session.delete(HiveBoxes.sessionKey);
  }

  @override
  Future<void> saveClient(AppUser user) async {
    await _profiles.put(HiveBoxes.clientProfileKey, user.toMap());
  }

  @override
  Future<void> saveCaptain(Captain captain) async {
    await _profiles.put(HiveBoxes.captainProfileKey, captain.toMap());
  }

  @override
  Future<AppUser?> signUpClient(AppUser user) async {
    await saveClient(user);
    await _startSession(HiveBoxes.roleClient, user.id);
    return user;
  }

  @override
  Future<Captain?> signUpCaptain(Captain captain) async {
    await saveCaptain(captain);
    await _startSession(HiveBoxes.roleCaptain, captain.id);
    return captain;
  }

  Future<void> _startSession(String role, String accountId) {
    return _session.put(HiveBoxes.sessionKey, <String, dynamic>{
      'role': role,
      'id': accountId,
    });
  }
}
