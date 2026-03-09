import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class VideoSaveService extends ChangeNotifier {
  static final VideoSaveService _instance = VideoSaveService._internal();
  factory VideoSaveService() => _instance;
  VideoSaveService._internal();

  static const _channel = MethodChannel('com.vibeai.gallery');

  bool _isDownloading = false;
  bool _isSaving = false;
  File? _cachedVideoFile;
  String? _currentVideoUrl;

  bool get isDownloading => _isDownloading;
  bool get isSaving => _isSaving;
  bool get isVideoReady => _cachedVideoFile != null;
  File? get cachedVideoFile => _cachedVideoFile;

  Future<void> startDownload(String videoUrl) async {
    if (_currentVideoUrl == videoUrl &&
        (_isDownloading || _cachedVideoFile != null)) {
      return;
    }

    _currentVideoUrl = videoUrl;
    _isDownloading = true;
    _cachedVideoFile = null;
    notifyListeners();

    HttpClient? httpClient;
    try {
      httpClient = HttpClient();
      final request = await httpClient.getUrl(Uri.parse(videoUrl));
      final response = await request.close();

      if (response.statusCode != 200) {
        _isDownloading = false;
        notifyListeners();
        return;
      }

      final bytes = await consolidateHttpClientResponseBytes(response);
      final tempDir = await getTemporaryDirectory();
      final file = File(
        '${tempDir.path}/vibe_ai_${DateTime.now().millisecondsSinceEpoch}.mp4',
      );
      await file.writeAsBytes(bytes);

      _cachedVideoFile = file;
      _isDownloading = false;
      notifyListeners();
      debugPrint('VideoSaveService: İndirme OK ${bytes.length} bytes');
    } catch (e) {
      debugPrint('VideoSaveService: İndirme hatası: $e');
      _isDownloading = false;
      notifyListeners();
    } finally {
      httpClient?.close();
    }
  }

  Future<bool> saveToGallery() async {
    if (_isSaving) return false;
    _isSaving = true;
    notifyListeners();

    try {
      // 1) Tam galeri izni iste (readWrite - hem okuma hem yazma)
      final status = await Permission.photos.request();
      debugPrint('VideoSaveService: photos izin=$status');

      if (!status.isGranted && !status.isLimited) {
        if (status.isPermanentlyDenied) openAppSettings();
        _isSaving = false;
        notifyListeners();
        return false;
      }

      // 2) Dosya hazırla
      if (_cachedVideoFile == null && _currentVideoUrl != null) {
        await startDownload(_currentVideoUrl!);
      }
      if (_cachedVideoFile == null || !await _cachedVideoFile!.exists()) {
        debugPrint('VideoSaveService: Dosya yok');
        _isSaving = false;
        notifyListeners();
        return false;
      }

      // 3) Native kaydet + doğrula
      debugPrint('VideoSaveService: Kaydediliyor: ${_cachedVideoFile!.path}');
      final result = await _channel.invokeMethod<Map>(
        'saveVideoToGallery',
        {'path': _cachedVideoFile!.path},
      );

      debugPrint('VideoSaveService: Native sonuç=$result');

      final saved = result?['saved'] == true;
      final apiSuccess = result?['apiSuccess'] == true;
      final verified = result?['verified'] == true;
      final beforeCount = result?['beforeCount'] ?? 0;
      final afterCount = result?['afterCount'] ?? 0;
      final error = result?['error'] ?? '';

      debugPrint('VideoSaveService: API=$apiSuccess, Doğrulama=$verified, Önce=$beforeCount, Sonra=$afterCount, Hata=$error');

      _isSaving = false;
      notifyListeners();
      return saved;
    } on PlatformException catch (e) {
      debugPrint('VideoSaveService: PlatformException ${e.code}: ${e.message}');
      _isSaving = false;
      notifyListeners();
      return false;
    } catch (e) {
      debugPrint('VideoSaveService: Hata: $e');
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> openPhotosApp() async {
    try {
      await _channel.invokeMethod('openPhotosApp');
    } catch (_) {}
  }

  void reset() {
    try { _cachedVideoFile?.delete(); } catch (_) {}
    _cachedVideoFile = null;
    _currentVideoUrl = null;
    _isDownloading = false;
    _isSaving = false;
  }
}
