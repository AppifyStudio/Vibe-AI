import 'package:flutter/foundation.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/constants/mock_data.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/models/category.dart' as models;
import '../../core/models/video_template.dart';

class HomeViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  List<models.Category> _categories = [];
  final Map<String, VideoPlayerController> _videoControllers = {};

  List<models.Category> get categories => _categories;
  int get tokenCount => _storageHelper.tokenCount;
  bool get isPremium => _storageHelper.isPremium;

  VideoPlayerController? getVideoController(String videoId) {
    return _videoControllers[videoId];
  }

  bool _isInitialized = false;

  void init() {
    if (_isInitialized) {
      notifyListeners();
      return;
    }
    _categories = MockData.getCategories();
    _isInitialized = true;
    notifyListeners();
    _initializeVideos();
  }

  Future<void> _initializeVideos() async {
    final allTemplates = _categories.expand((c) => c.templates).toList();

    // 4'erli grup halinde yükle
    for (var i = 0; i < allTemplates.length; i += 4) {
      final batch = allTemplates.skip(i).take(4);
      await Future.wait(batch.map((t) => _initializeVideo(t)));
      notifyListeners(); // Grup bitince tek rebuild
    }
  }

  Future<void> _initializeVideo(VideoTemplate template) async {
    try {
      final controller = VideoPlayerController.networkUrl(
        Uri.parse(template.videoUrl),
      );
      _videoControllers[template.id] = controller;
      await controller.initialize();
      controller.setLooping(true);
      controller.setVolume(0);
      controller.play();
    } catch (e) {
      debugPrint('Video init error: $e');
    }
  }

  void refreshTokenCount() {
    notifyListeners();
  }

  bool isFavorite(String videoId) {
    return _storageHelper.isFavorite(videoId);
  }

  void toggleFavorite(VideoTemplate template) {
    if (_storageHelper.isFavorite(template.id)) {
      _storageHelper.removeFromFavorites(template.id);
    } else {
      _storageHelper.addToFavorites(template.id);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    for (var controller in _videoControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }
}
