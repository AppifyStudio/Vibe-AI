import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ForceUpdateService {
  static const String _configUrl =
      'https://cdn.appifystudio.net/files/vibe-ai/app_config.json';

  /// Remote config'den minimum version kontrolü yapar.
  /// Güncelleme gerekiyorsa true döner.
  static Future<bool> checkForUpdate() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version; // e.g. "1.1.0"

      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 5);
      final request = await client.getUrl(Uri.parse(_configUrl));
      final response = await request.close();

      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final json = jsonDecode(body) as Map<String, dynamic>;

        final minVersion = json['min_version'] as String? ?? '1.0.0';
        final forceUpdate = json['force_update'] as bool? ?? false;

        if (forceUpdate && _isVersionLower(currentVersion, minVersion)) {
          debugPrint('ForceUpdate: Güncelleme gerekli ($currentVersion < $minVersion)');
          return true;
        }
      }
      client.close();
    } catch (e) {
      debugPrint('ForceUpdate: Kontrol başarısız: $e');
    }
    return false;
  }

  /// v1 < v2 ise true döner (semantic versioning)
  static bool _isVersionLower(String v1, String v2) {
    final parts1 = v1.split('.').map(int.parse).toList();
    final parts2 = v2.split('.').map(int.parse).toList();

    for (int i = 0; i < 3; i++) {
      final a = i < parts1.length ? parts1[i] : 0;
      final b = i < parts2.length ? parts2[i] : 0;
      if (a < b) return true;
      if (a > b) return false;
    }
    return false;
  }

  static String get appStoreUrl =>
      'https://apps.apple.com/app/id6740588437';
}
