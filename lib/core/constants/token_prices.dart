import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

class TokenPrices {
  static const String _remoteUrl =
      'https://cdn.appifystudio.net/files/vibe-ai/token.json';

  // Fallback fiyatlar (sunucuya ulaşılamazsa)
  static Map<String, Map<String, int>> _prices = {
    '5s': {'540p': 200, '720p': 300, '1080p': 450},
    '8s': {'540p': 400, '720p': 600, '1080p': 900},
    '10s': {'540p': 450, '720p': 650},
  };

  static List<Map<String, dynamic>> _extraTokens = [
    {'id': 'token_small', 'tokens': 200, 'price_tl': 100},
    {'id': 'token_medium', 'tokens': 500, 'price_tl': 200},
    {'id': 'token_large', 'tokens': 1000, 'price_tl': 350},
  ];

  static bool _loaded = false;
  static bool get isLoaded => _loaded;

  /// Uygulama açılışında çağrılır
  static Future<void> fetchFromServer() async {
    try {
      final client = HttpClient();
      client.connectionTimeout = const Duration(seconds: 5);
      final request = await client.getUrl(Uri.parse(_remoteUrl));
      final response = await request.close();

      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final json = jsonDecode(body) as Map<String, dynamic>;
        _parseJson(json);
        _loaded = true;
        debugPrint('TokenPrices: Sunucudan yüklendi');
      }
      client.close();
    } catch (e) {
      debugPrint('TokenPrices: Sunucuya ulaşılamadı, fallback kullanılıyor: $e');
    }
  }

  static void _parseJson(Map<String, dynamic> json) {
    if (json.containsKey('prices')) {
      final prices = json['prices'] as Map<String, dynamic>;
      _prices = prices.map((duration, qualities) {
        final q = (qualities as Map<String, dynamic>).map(
          (quality, token) => MapEntry(quality, (token as num).toInt()),
        );
        return MapEntry(duration, q);
      });
    }

    if (json.containsKey('extra_tokens')) {
      _extraTokens = (json['extra_tokens'] as List)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
    }
  }

  /// Video base token maliyetini döner
  static int getBaseToken(String duration, String quality) {
    return _prices[duration]?[quality] ?? 200;
  }

  /// Mevcut fiyat tablosu
  static Map<String, Map<String, int>> get prices => _prices;

  /// Ekstra token paketleri
  static List<Map<String, dynamic>> get extraTokens => _extraTokens;
}
