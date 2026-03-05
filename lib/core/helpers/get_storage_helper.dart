import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';

class GetStorageHelper {
  static final GetStorageHelper _instance = GetStorageHelper._internal();
  factory GetStorageHelper() => _instance;
  GetStorageHelper._internal();

  static const String _onboardCompletedKey = 'onboard_completed';
  static const String _favoritesKey = 'favorites';
  static const String _isPremiumKey = 'is_premium';
  static const String _userIdKey = 'user_id';
  static const String _jwtTokenKey = 'jwt_token';
  static const String _jwtExpiresAtKey = 'jwt_expires_at';
  static const String _hasReviewedKey = 'has_reviewed';

  final GetStorage _storage = GetStorage();

  static Future<void> init() async {
    await GetStorage.init();
  }

  // User ID (RevenueCat entegrasyonunda gerçek ID ile değiştirilecek)
  String? get userId => _storage.read<String>(_userIdKey);

  set userId(String? value) => _storage.write(_userIdKey, value);

  Future<void> ensureUserId() async {
    if (userId != null && userId!.isNotEmpty) return;

    try {
      final deviceInfo = DeviceInfoPlugin();
      if (Platform.isIOS) {
        final iosInfo = await deviceInfo.iosInfo;
        userId = iosInfo.identifierForVendor ?? 'ios_unknown';
      } else if (Platform.isAndroid) {
        final androidInfo = await deviceInfo.androidInfo;
        userId = androidInfo.id;
      } else {
        userId = 'device_${DateTime.now().millisecondsSinceEpoch}';
      }
      debugPrint('User ID set: $userId');
    } catch (e) {
      userId = 'device_${DateTime.now().millisecondsSinceEpoch}';
      debugPrint('Device ID error, fallback used: $e');
    }
  }

  // JWT Token
  String? get jwtToken => _storage.read<String>(_jwtTokenKey);

  set jwtToken(String? value) => _storage.write(_jwtTokenKey, value);

  int? get jwtExpiresAt => _storage.read<int>(_jwtExpiresAtKey);

  set jwtExpiresAt(int? value) => _storage.write(_jwtExpiresAtKey, value);

  bool get isJwtValid {
    final token = jwtToken;
    final expiresAt = jwtExpiresAt;
    if (token == null || expiresAt == null) return false;
    // 1 gün önceden yenile
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return now < (expiresAt - 86400);
  }

  // Onboard completed flag
  bool get isOnboardCompleted => _storage.read<bool>(_onboardCompletedKey) ?? false;

  set isOnboardCompleted(bool value) => _storage.write(_onboardCompletedKey, value);

  // Premium status (RC entegrasyonunda gerçek değer gelecek)
  bool get isPremium => _storage.read<bool>(_isPremiumKey) ?? false;

  set isPremium(bool value) => _storage.write(_isPremiumKey, value);

  // Review prompt flag
  bool get hasReviewed => _storage.read<bool>(_hasReviewedKey) ?? false;
  set hasReviewed(bool value) => _storage.write(_hasReviewedKey, value);

  // Favorites
  List<String> get favorites {
    final data = _storage.read<List<dynamic>>(_favoritesKey);
    return data?.map((e) => e.toString()).toList() ?? [];
  }

  set favorites(List<String> value) => _storage.write(_favoritesKey, value);

  void addToFavorites(String videoId) {
    final currentFavorites = favorites;
    if (!currentFavorites.contains(videoId)) {
      currentFavorites.add(videoId);
      favorites = currentFavorites;
    }
  }

  void removeFromFavorites(String videoId) {
    final currentFavorites = favorites;
    currentFavorites.remove(videoId);
    favorites = currentFavorites;
  }

  bool isFavorite(String videoId) {
    return favorites.contains(videoId);
  }

  // Clear all data
  void clearAll() {
    _storage.erase();
  }
}
