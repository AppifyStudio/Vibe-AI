import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/models/category.dart' as models;
import '../../core/models/video_template.dart';
import '../../core/services/api_service.dart';
import '../../core/services/revenue_cat_service.dart';

class HomeViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();
  final ApiService _api = ApiService();
  List<models.Category> _categories = [];

  // Video controller yönetimi (lazy init)
  final Map<String, VideoPlayerController> _videoControllers = {};
  final Map<String, bool> _videoInitialized = {};
  final List<String> _activeVideoIds = []; // LRU sırası
  static const int _maxVideoControllers = 6;

  // Kategori filtresi
  String? _selectedCategoryId;
  final ScrollController scrollController = ScrollController();
  final Map<String, GlobalKey> categoryKeys = {};

  List<models.Category> get categories => _categories;
  int get tokenCount => _rc.cachedTokenBalance;
  bool get isPremium => _storageHelper.isPremium;
  String? get selectedCategoryId => _selectedCategoryId;

  List<models.Category> get visibleCategories => _categories;

  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized && _categories.isNotEmpty) {
      notifyListeners();
      return;
    }

    setLoading(true);
    clearError();

    final result = await _api.getTemplates();
    if (result.isSuccess && result.data != null) {
      final templateList = (result.data!['templates'] as List? ?? [])
          .map((e) => VideoTemplate.fromJson(e as Map<String, dynamic>))
          .toList();
      _categories = models.Category.fromTemplateList(templateList);

      // Her kategori için GlobalKey oluştur
      for (final category in _categories) {
        categoryKeys[category.id] = GlobalKey();
      }

      _isInitialized = true;
    } else {
      setError(result.error);
    }

    setLoading(false);
  }

  Future<void> refresh() async {
    _isInitialized = false;
    clearError();
    await init();
  }

  Future<void> refreshTokenCount() async {
    await _rc.getAvailableTokens();
    notifyListeners();
  }

  // ─── Kategori Filtresi ───

  void selectCategoryAndScroll(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();

    if (categoryId == null) {
      // "Tümü" — en başa scroll
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      return;
    }

    // O kategori bölümüne scroll
    final key = categoryKeys[categoryId];
    if (key?.currentContext == null) return;

    final renderBox = key!.currentContext!.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    // Fixed header yüksekliği (~108px) çıkar
    final scrollTarget = scrollController.offset + offset.dy - 108;

    scrollController.animateTo(
      scrollTarget.clamp(0, scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  // ─── Video Controller Yönetimi ───

  VideoPlayerController? getVideoController(String templateId) {
    return _videoControllers[templateId];
  }

  bool isVideoReady(String templateId) {
    return _videoInitialized[templateId] == true;
  }

  Future<void> initVideoForTemplate(VideoTemplate template) async {
    final id = template.id;
    if (_videoControllers.containsKey(id)) {
      // Zaten var, LRU'da güncelle
      _activeVideoIds.remove(id);
      _activeVideoIds.add(id);
      return;
    }

    final videoUrl = template.previewVideoUrl;
    if (videoUrl == null || videoUrl.isEmpty) return;

    // Max limit kontrolü — en eski controller'ı dispose et
    while (_activeVideoIds.length >= _maxVideoControllers) {
      final oldestId = _activeVideoIds.removeAt(0);
      _disposeController(oldestId);
    }

    try {
      final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
      _videoControllers[id] = controller;
      _activeVideoIds.add(id);

      await controller.initialize();
      controller.setLooping(true);
      controller.setVolume(0.0); // Anasayfa kartlarında sessiz
      controller.play();
      _videoInitialized[id] = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Video init error for $id: $e');
      _videoControllers.remove(id);
      _activeVideoIds.remove(id);
    }
  }

  void pauseVideo(String templateId) {
    _videoControllers[templateId]?.pause();
  }

  void playVideo(String templateId) {
    _videoControllers[templateId]?.play();
  }

  void disposeVideoForTemplate(String templateId) {
    _disposeController(templateId);
    _activeVideoIds.remove(templateId);
  }

  void _disposeController(String templateId) {
    _videoControllers[templateId]?.dispose();
    _videoControllers.remove(templateId);
    _videoInitialized.remove(templateId);
  }

  // ─── Favoriler ───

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

  /// Tüm kategorilerdeki tüm template'leri döndürür
  List<VideoTemplate> get allTemplates =>
      _categories.expand((c) => c.templates).toList();

  @override
  void dispose() {
    for (final controller in _videoControllers.values) {
      controller.dispose();
    }
    _videoControllers.clear();
    _videoInitialized.clear();
    _activeVideoIds.clear();
    scrollController.dispose();
    super.dispose();
  }
}
