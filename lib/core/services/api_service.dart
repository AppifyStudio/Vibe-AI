import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../helpers/get_storage_helper.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  late final Dio _dio;
  final GetStorageHelper _storage = GetStorageHelper();

  static const String baseUrl =
      'https://lskcgw8w80kggwos4ww888k8.appifystudio.net';
  static const String _appKey = String.fromEnvironment('BACKEND_APP_KEY');

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // JWT varsa Bearer token kullan, yoksa eski yönteme fallback
        await _ensureJwtToken();
        final jwt = _storage.jwtToken;
        if (jwt != null && _storage.isJwtValid) {
          options.headers['Authorization'] = 'Bearer $jwt';
        } else {
          options.headers['X-App-Key'] = _appKey;
          final userId = _storage.userId;
          if (userId != null && userId.isNotEmpty) {
            options.headers['X-User-Id'] = userId;
          }
        }
        if (kDebugMode) {
          debugPrint('API: ${options.method} ${options.path}');
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        if (kDebugMode) {
          debugPrint(
              'API Error: ${error.response?.statusCode} ${error.message}');
          debugPrint('API Error Body: ${error.response?.data}');
        }

        // 401 + TOKEN_EXPIRED → token yenile ve isteği tekrarla
        if (error.response?.statusCode == 401) {
          final data = error.response?.data;
          final code = data is Map ? data['code'] : null;
          if (code == 'TOKEN_EXPIRED' && !_isRefreshing) {
            _storage.jwtToken = null;
            _storage.jwtExpiresAt = null;
            await _ensureJwtToken();
            if (_storage.isJwtValid) {
              final opts = error.requestOptions;
              opts.headers['Authorization'] = 'Bearer ${_storage.jwtToken}';
              try {
                final response = await _dio.fetch(opts);
                return handler.resolve(response);
              } catch (e) {
                return handler.next(error);
              }
            }
          }
        }

        // 429 → Rate limit
        if (error.response?.statusCode == 429) {
          error.response?.data = {
            'error': 'errorTooManyRequests'
          };
        }

        handler.next(error);
      },
    ));
  }

  bool _isRefreshing = false;

  Future<void> _ensureJwtToken() async {
    if (_storage.isJwtValid || _isRefreshing) return;
    _isRefreshing = true;
    try {
      final userId = _storage.userId;
      if (userId == null || userId.isEmpty) return;

      final response = await Dio(BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      )).post(
        '/api/auth/token',
        data: {'user_id': userId},
        options: Options(headers: {'X-App-Key': _appKey}),
      );

      final data = response.data as Map<String, dynamic>;
      _storage.jwtToken = data['token'] as String;
      final expiresIn = data['expires_in'] as int;
      _storage.jwtExpiresAt =
          (DateTime.now().millisecondsSinceEpoch ~/ 1000) + expiresIn;
      if (kDebugMode) debugPrint('API: JWT token alındı');
    } catch (e) {
      if (kDebugMode) {
        debugPrint('API: JWT token alınamadı, fallback auth: $e');
      }
    } finally {
      _isRefreshing = false;
    }
  }

  // GET /api/templates
  Future<ApiResult<Map<String, dynamic>>> getTemplates(
      {String? category}) async {
    try {
      final response = await _dio.get(
        '/api/templates',
        queryParameters: category != null ? {'category': category} : null,
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } catch (e) {
      return ApiResult.failure(_parseError(e));
    }
  }

  // POST /api/generate-video (multipart, long-running)
  Future<ApiResult<Map<String, dynamic>>> generateVideo({
    List<File> imageFiles = const [],
    required String templateId,
    String? templateName,
    String? quality,
    int? duration,
    String? prompt,
    String? aspectRatio,
    CancelToken? cancelToken,
  }) async {
    try {
      final formData = FormData.fromMap({
        'template_id': templateId,
        if (templateName != null) 'template_name': templateName,
        if (quality != null) 'quality': quality,
        if (duration != null) 'duration': duration,
        if (prompt != null) 'prompt': prompt,
        if (aspectRatio != null) 'aspect_ratio': aspectRatio,
      });

      for (final file in imageFiles) {
        formData.files.add(MapEntry(
          'images',
          await MultipartFile.fromFile(file.path),
        ));
      }

      final response = await _dio.post(
        '/api/generate-video',
        data: formData,
        options: Options(
          receiveTimeout: const Duration(minutes: 6),
        ),
        cancelToken: cancelToken,
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } catch (e) {
      return ApiResult.failure(_parseError(e));
    }
  }

  // GET /api/my-videos
  Future<ApiResult<Map<String, dynamic>>> getMyVideos(
      {bool? favoritesOnly}) async {
    try {
      final response = await _dio.get(
        '/api/my-videos',
        queryParameters:
            favoritesOnly == true ? {'favorites': 'true'} : null,
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } catch (e) {
      return ApiResult.failure(_parseError(e));
    }
  }

  // PATCH /api/videos/:id/favorite
  Future<ApiResult<Map<String, dynamic>>> toggleFavorite(
      String videoId) async {
    try {
      final response = await _dio.patch('/api/videos/$videoId/favorite');
      return ApiResult.success(response.data as Map<String, dynamic>);
    } catch (e) {
      return ApiResult.failure(_parseError(e));
    }
  }

  // DELETE /api/videos/:id
  Future<ApiResult<Map<String, dynamic>>> deleteVideo(String videoId) async {
    try {
      final response = await _dio.delete('/api/videos/$videoId');
      return ApiResult.success(response.data as Map<String, dynamic>);
    } catch (e) {
      return ApiResult.failure(_parseError(e));
    }
  }

  // POST /api/spend-tokens
  Future<ApiResult<Map<String, dynamic>>> spendTokens(int amount) async {
    try {
      final response = await _dio.post(
        '/api/spend-tokens',
        data: {'amount': amount},
      );
      return ApiResult.success(response.data as Map<String, dynamic>);
    } catch (e) {
      return ApiResult.failure(_parseError(e));
    }
  }

  // GET /health
  Future<bool> checkHealth() async {
    try {
      await _dio.get('/health');
      return true;
    } catch (_) {
      return false;
    }
  }

  String _parseError(dynamic error) {
    if (error is DioException) {
      if (error.response?.data is Map) {
        final msg = (error.response!.data as Map)['error'];
        if (msg != null) return msg.toString();
      }
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'errorConnectionTimeout';
        case DioExceptionType.connectionError:
          return 'errorNoInternet';
        case DioExceptionType.cancel:
          return 'errorRequestCancelled';
        case DioExceptionType.badResponse:
          if (error.response?.statusCode == 429) {
            return 'errorTooManyRequests';
          }
          return 'errorGeneric';
        default:
          return 'errorGeneric';
      }
    }
    return 'errorUnexpected';
  }
}

class ApiResult<T> {
  final T? data;
  final String? error;
  final bool isSuccess;

  ApiResult.success(this.data)
      : error = null,
        isSuccess = true;
  ApiResult.failure(this.error)
      : data = null,
        isSuccess = false;
}
