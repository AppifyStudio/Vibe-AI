import '../../core/base/base_viewmodel.dart';
import '../../core/models/generated_video.dart';
import '../../core/services/api_service.dart';

class HistoryViewModel extends BaseViewModel {
  final ApiService _api = ApiService();
  List<GeneratedVideo> _generatedVideos = [];

  List<GeneratedVideo> get generatedVideos => _generatedVideos;

  void init() {
    loadHistory();
  }

  Future<void> loadHistory() async {
    setLoading(true);
    clearError();

    try {
      final result = await _api.getMyVideos();
      if (result.isSuccess && result.data != null) {
        final videoList = (result.data!['videos'] as List? ?? [])
            .map((e) => GeneratedVideo.fromJson(e as Map<String, dynamic>))
            .toList();
        _generatedVideos = videoList;
      } else {
        if (result.error?.contains('User ID') == true) {
          _generatedVideos = [];
        } else {
          setError(result.error);
        }
      }
    } catch (e) {
      setError('errorGeneric');
    }

    setLoading(false);
  }

  Future<void> toggleFavorite(String videoId) async {
    // Optimistik UI güncelleme
    final index = _generatedVideos.indexWhere((v) => v.id == videoId);
    if (index == -1) return;

    notifyListeners();

    // API çağrısı
    await _api.toggleFavorite(videoId);
    // Listeyi yenile
    await loadHistory();
  }

  Future<bool> deleteVideo(String videoId) async {
    // Optimistik UI: hemen listeden kaldır
    _generatedVideos.removeWhere((v) => v.id == videoId);
    notifyListeners();

    final result = await _api.deleteVideo(videoId);
    if (!result.isSuccess) {
      // Başarısız olursa listeyi yenile
      await loadHistory();
      return false;
    }
    return true;
  }

  Future<void> refresh() async {
    await loadHistory();
  }
}
