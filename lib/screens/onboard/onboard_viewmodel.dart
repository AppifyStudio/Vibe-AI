import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/analytics_service.dart';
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
      slide: OnboardSlide.babyDance,
      videoAsset: 'assets/videos/baby_dance.mp4',
      gradientColors: [Color(0xFFFF6B9D), Color(0xFFFFA06B)],
    ),
    OnboardItem(
      slide: OnboardSlide.memories,
      videoAsset: 'assets/videos/old_photo_animate.mp4',
      gradientColors: [Color(0xFF667eea), Color(0xFF764ba2)],
    ),
    OnboardItem(
      slide: OnboardSlide.miniature,
      videoAsset: 'assets/videos/lego_miniature.mp4',
      gradientColors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
    ),
    OnboardItem(
      slide: OnboardSlide.ghibli,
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

    // Play first video
    _videoControllers[0]?.play();
    _isInitialized = true;
    notifyListeners();
  }

  void setCurrentPage(int page) {
    if (page == _currentPage) return;

    // Pause previous
    _videoControllers[_currentPage]?.pause();

    _currentPage = page;
    AnalyticsService().onboardingSlideView(page);

    // Play new from start
    _videoControllers[page]?.seekTo(Duration.zero);
    _videoControllers[page]?.play();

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
    AnalyticsService().onboardingComplete();
    final storage = GetStorageHelper();
    storage.isOnboardCompleted = true;

    if (storage.isPremium) {
      // Already premium — skip paywall
      NavigationHelper.pushAndRemoveUntil(const MainTabView());
    } else {
      // Show paywall
      NavigationHelper.pushAndRemoveUntil(const PaywallView());
    }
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

enum OnboardSlide { babyDance, memories, miniature, ghibli }

class OnboardItem {
  final OnboardSlide slide;
  final String? videoAsset;
  final List<Color> gradientColors;

  OnboardItem({
    required this.slide,
    this.videoAsset,
    required this.gradientColors,
  });
}
