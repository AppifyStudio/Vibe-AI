import '../../core/base/base_viewmodel.dart';
import '../../core/constants/mock_data.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/models/video_template.dart';

class MyFavoritesViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  List<VideoTemplate> _favoriteTemplates = [];

  List<VideoTemplate> get favoriteTemplates => _favoriteTemplates;

  void init() {
    loadFavorites();
  }

  void loadFavorites() {
    setLoading(true);
    final favoriteIds = _storageHelper.favorites;
    final allCategories = MockData.getCategories();

    _favoriteTemplates = [];
    for (final category in allCategories) {
      for (final template in category.templates) {
        if (favoriteIds.contains(template.id)) {
          _favoriteTemplates.add(template);
        }
      }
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
