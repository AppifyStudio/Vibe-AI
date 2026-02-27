import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/models/video_template.dart';
import '../../core/services/api_service.dart';

class MyFavoritesViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final ApiService _api = ApiService();
  List<VideoTemplate> _favoriteTemplates = [];

  List<VideoTemplate> get favoriteTemplates => _favoriteTemplates;

  void init() {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    setLoading(true);
    final favoriteIds = _storageHelper.favorites;

    final result = await _api.getTemplates();
    if (result.isSuccess && result.data != null) {
      final allTemplates = (result.data!['templates'] as List? ?? [])
          .map((e) => VideoTemplate.fromJson(e as Map<String, dynamic>))
          .toList();

      _favoriteTemplates = allTemplates
          .where((t) => favoriteIds.contains(t.id))
          .toList();
    }

    setLoading(false);
  }

  void removeFromFavorites(String videoId) {
    _storageHelper.removeFromFavorites(videoId);
    _favoriteTemplates.removeWhere((t) => t.id == videoId);
    notifyListeners();
  }

  void refresh() {
    loadFavorites();
  }
}
