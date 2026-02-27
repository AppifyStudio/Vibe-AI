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
  static const String _appKey =
      '1d2812bf49724326fffbda71430e59f84528ac420809c5058e09212ff1c7870e';

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'X-App-Key': _appKey,
      },
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final userId = _storage.userId;
        if (userId != null && userId.isNotEmpty) {
          options.headers['X-User-Id'] = userId;
        }
        debugPrint('API: ${options.method} ${options.path} [User-Id: $userId]');
        handler.next(options);
      },
      onError: (error, handler) {
        debugPrint(
            'API Error: ${error.response?.statusCode} ${error.message}');
        handler.next(error);
      },
    ));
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
    File? imageFile,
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
        if (imageFile != null)
          'image': await MultipartFile.fromFile(imageFile.path),
        'template_id': templateId,
        if (templateName != null) 'template_name': templateName,
        if (quality != null) 'quality': quality,
        if (duration != null) 'duration': duration,
        if (prompt != null) 'prompt': prompt,
        if (aspectRatio != null) 'aspect_ratio': aspectRatio,
      });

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
          return 'Bağlantı zaman aşımına uğradı';
        case DioExceptionType.connectionError:
          return 'İnternet bağlantısı yok';
        case DioExceptionType.cancel:
          return 'İstek iptal edildi';
        default:
          return 'Bir hata oluştu';
      }
    }
    return 'Beklenmeyen bir hata oluştu';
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
