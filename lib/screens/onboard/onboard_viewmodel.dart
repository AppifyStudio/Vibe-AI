import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../main_tab/main_tab_view.dart';
import '../paywall/paywall_view.dart';

class OnboardViewModel extends BaseViewModel {
  final PageController pageController = PageController();
  int _currentPage = 0;
  final List<VideoPlayerController?> _videoControllers = [];
  bool _isInitialized = false;
  bool _isMuted = false;

  int get currentPage => _currentPage;
  bool get isInitialized => _isInitialized;
  bool get isMuted => _isMuted;

  final List<OnboardItem> onboardItems = [
    OnboardItem(
      title: 'Viral Bebek Dansları',
      description: 'Milyonlarca izlenen sevimli videolar oluştur',
      videoAsset: 'assets/videos/baby_dance.mp4',
      gradientColors: [Color(0xFFFF6B9D), Color(0xFFFFA06B)],
    ),
    OnboardItem(
      title: 'Anıları Canlandır',
      description: 'Eski fotoğrafları gerçekçi videolara dönüştür',
      videoAsset: 'assets/videos/old_photo_animate.mp4',
      gradientColors: [Color(0xFF667eea), Color(0xFF764ba2)],
    ),
    OnboardItem(
      title: 'Minyatür Dünya',
      description: 'Her şeyi LEGO gibi minik bir dünyaya çevir',
      videoAsset: 'assets/videos/lego_miniature.mp4',
      gradientColors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
    ),
    OnboardItem(
      title: 'Ghibli Dünyası',
      description: 'Kendini anime karakterine dönüştür',
      videoAsset: 'assets/videos/ghibli_christmas.mp4',
      gradientColors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
    ),
  ];

  VideoPlayerController? getVideoController(int index) {
    if (index < _videoControllers.length) {
      return _videoControllers[index];
    }
    return null;
  }

  Future<void> init() async {
    for (var item in onboardItems) {
      if (item.videoAsset != null) {
        final controller = VideoPlayerController.asset(item.videoAsset!);
        _videoControllers.add(controller);
      } else {
        _videoControllers.add(null);
      }
    }

    // Initialize all videos
    await Future.wait(
      _videoControllers.map((controller) async {
        if (controller != null) {
          await controller.initialize();
          controller.setLooping(true);
          controller.setVolume(1.0);
        }
      }),
    );

    // Play first video if available
    _videoControllers[0]?.play();
    _isInitialized = true;
    notifyListeners();
  }

  void setCurrentPage(int page) {
    // Pause previous video
    if (_currentPage < _videoControllers.length) {
      _videoControllers[_currentPage]?.pause();
    }

    _currentPage = page;

    // Play current video
    if (page < _videoControllers.length) {
      _videoControllers[page]?.play();
    }

    notifyListeners();
  }

  void toggleMute() {
    _isMuted = !_isMuted;
    final volume = _isMuted ? 0.0 : 1.0;
    for (var controller in _videoControllers) {
      controller?.setVolume(volume);
    }
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < onboardItems.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      completeOnboarding();
    }
  }

  void completeOnboarding() {
    // Pause all videos before navigating
    for (var controller in _videoControllers) {
      controller?.pause();
    }
    // Mark onboard as completed
    GetStorageHelper().isOnboardCompleted = true;
    // Go to paywall (will navigate to main tab when closed)
    NavigationHelper.pushAndRemoveUntil(const PaywallView());
  }

  @override
  void dispose() {
    pageController.dispose();
    for (var controller in _videoControllers) {
      controller?.dispose();
    }
    super.dispose();
  }
}

class OnboardItem {
  final String title;
  final String description;
  final String? videoAsset;
  final List<Color> gradientColors;

  OnboardItem({
    required this.title,
    required this.description,
    this.videoAsset,
    required this.gradientColors,
  });
}
