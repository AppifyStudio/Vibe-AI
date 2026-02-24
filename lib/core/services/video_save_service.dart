import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';

class VideoSaveService extends ChangeNotifier {
  static final VideoSaveService _instance = VideoSaveService._internal();
  factory VideoSaveService() => _instance;
  VideoSaveService._internal();

  bool _isDownloading = false;
  bool _isSaving = false;
  File? _cachedVideoFile;
  String? _currentVideoUrl;

  bool get isDownloading => _isDownloading;
  bool get isSaving => _isSaving;
  bool get isVideoReady => _cachedVideoFile != null;
  File? get cachedVideoFile => _cachedVideoFile;

  /// Video URL'den arka planda indir
  Future<void> startDownload(String videoUrl) async {
    if (_currentVideoUrl == videoUrl && (_isDownloading || _cachedVideoFile != null)) {
      return;
    }

    _currentVideoUrl = videoUrl;
    _isDownloading = true;
    _cachedVideoFile = null;
    notifyListeners();

    try {
      final httpClient = HttpClient();
      final request = await httpClient.getUrl(Uri.parse(videoUrl));
      final response = await request.close();

      if (response.statusCode != 200) {
        debugPrint('VideoSaveService: HTTP ${response.statusCode}');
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
      debugPrint('VideoSaveService: İndirme tamamlandı (${bytes.length} bytes, path=${file.path})');
    } catch (e) {
      debugPrint('VideoSaveService: İndirme hatası: $e');
      _isDownloading = false;
      notifyListeners();
    }
  }

  /// İndirilen videoyu galeriye kaydet (Gal paketi ile)
  Future<bool> saveToGallery() async {
    if (_isSaving) return false;

    _isSaving = true;
    notifyListeners();

    try {
      // 1) Galeri yazma izni kontrol et ve iste
      final hasAccess = await Gal.hasAccess();
      debugPrint('VideoSaveService: Galeri erişimi=$hasAccess');

      if (!hasAccess) {
        await Gal.requestAccess();
        final granted = await Gal.hasAccess();
        debugPrint('VideoSaveService: İzin istendi, sonuç=$granted');
        if (!granted) {
          debugPrint('VideoSaveService: Galeri izni reddedildi');
          _isSaving = false;
          notifyListeners();
          return false;
        }
      }

      // 2) Henüz indirilmediyse indir
      if (_cachedVideoFile == null && _currentVideoUrl != null) {
        await startDownload(_currentVideoUrl!);
      }

      if (_cachedVideoFile == null) {
        debugPrint('VideoSaveService: Video dosyası bulunamadı');
        _isSaving = false;
        notifyListeners();
        return false;
      }

      // 3) Dosyanın var olduğunu kontrol et
      final exists = await _cachedVideoFile!.exists();
      final size = exists ? await _cachedVideoFile!.length() : 0;
      debugPrint('VideoSaveService: Dosya var=$exists, boyut=$size bytes');

      if (!exists || size == 0) {
        debugPrint('VideoSaveService: Dosya yok veya boş!');
        _isSaving = false;
        notifyListeners();
        return false;
      }

      // 4) Gal ile galeriye kaydet
      debugPrint('VideoSaveService: Galeriye kaydediliyor: ${_cachedVideoFile!.path}');
      await Gal.putVideo(_cachedVideoFile!.path);
      debugPrint('VideoSaveService: Video başarıyla galeriye kaydedildi!');

      _isSaving = false;
      notifyListeners();
      return true;
    } on GalException catch (e) {
      debugPrint('VideoSaveService: Gal hatası: ${e.type}');
      _isSaving = false;
      notifyListeners();
      return false;
    } catch (e) {
      debugPrint('VideoSaveService: Kaydetme hatası: $e');
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  void reset() {
    try { _cachedVideoFile?.delete(); } catch (_) {}
    _cachedVideoFile = null;
    _currentVideoUrl = null;
    _isDownloading = false;
    _isSaving = false;
  }
}
