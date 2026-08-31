import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

import '../helpers/get_storage_helper.dart';

/// Provides a RevenueCat customer ID that survives app reinstalls on iOS.
class StableUserIdService {
  static const _key = 'vidova_revenuecat_user_id';
  static const _prefix = 'vidova_';
  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static Future<String?> read() => _storage.read(key: _key);

  static Future<String> create() async {
    final id = '$_prefix${const Uuid().v4()}';
    await _storage.write(key: _key, value: id);
    return id;
  }

  /// RevenueCat kullanilamasa bile backend kimliginin hazir olmasini garanti eder.
  static Future<String> ensureUserId() async {
    var id = await read();
    if (id == null || id.isEmpty) {
      id = await create();
    }
    GetStorageHelper().userId = id;
    return id;
  }
}
