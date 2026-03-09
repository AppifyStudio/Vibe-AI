import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/video_template.dart';
import '../../core/services/revenue_cat_service.dart';
import '../paywall/paywall_view.dart';

class VideoDetailViewModel extends BaseViewModel {
  final List<VideoTemplate> templates;
  final int initialIndex;
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  late PageController pageController;
  int _currentIndex;

  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  bool _isMuted = false;
  bool _isGenerating = false;

  VideoDetailViewModel({
    required this.templates,
    required this.initialIndex,
  }) : _currentIndex = initialIndex {
    pageController = PageController(initialPage: initialIndex);
  }

  // Current template
  VideoTemplate get currentTemplate => templates[_currentIndex];
  int get currentIndex => _currentIndex;
  int get totalCount => templates.length;

  // Video state
  VideoPlayerController? get videoController => _videoController;
  bool get isVideoInitialized => _isVideoInitialized;
  bool get isMuted => _isMuted;
  bool get isGenerating => _isGenerating;

  // Token & Favorite
  int get tokenCount => _rc.cachedTokenBalance;
  bool get isFavorite => _storageHelper.isFavorite(currentTemplate.id);
  bool get hasEnoughTokens =>
      _rc.cachedTokenBalance >= currentTemplate.tokenCost;

  // ─── Video Init ───

  Future<void> initVideo() async {
    await _initVideoForTemplate(currentTemplate);
  }

  Future<void> _initVideoForTemplate(VideoTemplate template) async {
    // Eski controller'ı temizle
    _disposeVideoController();

    final videoUrl = template.videoUrl;
    if (videoUrl.isEmpty) return;

    try {
      _videoController = VideoPlayerController.networkUrl(
        Uri.parse(videoUrl),
      );
      await _videoController!.initialize();
      _videoController!.setLooping(true);
      _videoController!.setVolume(_isMuted ? 0.0 : 1.0);
      _videoController!.play();
      _isVideoInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Video init error: $e');
      setError('errorVideoLoadFailed');
    }
  }

  // ─── Page Change ───

  void onPageChanged(int index) {
    if (_currentIndex == index) return;
    if (index < 0 || index >= templates.length) return;
    _currentIndex = index;
    _isVideoInitialized = false;
    notifyListeners();
    _initVideoForTemplate(currentTemplate);
  }

  // ─── Controls ───

  void togglePlayPause() {
    if (_videoController?.value.isPlaying ?? false) {
      _videoController?.pause();
    } else {
      _videoController?.play();
    }
    notifyListeners();
  }

  void toggleMute() {
    _isMuted = !_isMuted;
    _videoController?.setVolume(_isMuted ? 0.0 : 1.0);
    notifyListeners();
  }

  void toggleFavorite() {
    if (_storageHelper.isFavorite(currentTemplate.id)) {
      _storageHelper.removeFromFavorites(currentTemplate.id);
    } else {
      _storageHelper.addToFavorites(currentTemplate.id);
    }
    notifyListeners();
  }

  /// Videoyu durdur (paywall veya başka sayfaya geçerken)
  void pauseVideo() {
    _videoController?.pause();
  }

  /// Videoyu devam ettir
  void resumeVideo() {
    _videoController?.play();
  }

  Future<void> generateVideo() async {
    if (!hasEnoughTokens) {
      pauseVideo();
      NavigationHelper.push(const PaywallView())?.then((_) {
        resumeVideo();
      });
      return;
    }

    _isGenerating = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    await _rc.spendTokens(currentTemplate.tokenCost);
    _isGenerating = false;
    notifyListeners();
  }

  // ─── Cleanup ───

  void _disposeVideoController() {
    _videoController?.dispose();
    _videoController = null;
    _isVideoInitialized = false;
  }

  @override
  void dispose() {
    _disposeVideoController();
    pageController.dispose();
    super.dispose();
  }
}
