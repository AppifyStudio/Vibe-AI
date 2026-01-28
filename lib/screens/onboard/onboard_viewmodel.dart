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

  int get currentPage => _currentPage;
  bool get isInitialized => _isInitialized;

  final List<OnboardItem> onboardItems = [
    OnboardItem(
      title: 'Create Amazing\nAI Videos',
      description: 'Transform your ideas into stunning videos with just a few taps',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      gradientColors: [Color(0xFF667eea), Color(0xFF764ba2)],
    ),
    OnboardItem(
      title: 'Trending\nTemplates',
      description: 'Choose from hundreds of viral templates across different categories',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      gradientColors: [Color(0xFFf093fb), Color(0xFFf5576c)],
    ),
    OnboardItem(
      title: 'Share Your\nCreations',
      description: 'Export and share your videos on any social platform instantly',
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      gradientColors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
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
      final controller = VideoPlayerController.networkUrl(Uri.parse(item.videoUrl));
      _videoControllers.add(controller);
    }

    // Initialize all videos
    await Future.wait(
      _videoControllers.map((controller) async {
        if (controller != null) {
          await controller.initialize();
          controller.setLooping(true);
          controller.setVolume(0);
        }
      }),
    );

    // Play first video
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
  final String videoUrl;
  final List<Color> gradientColors;

  OnboardItem({
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.gradientColors,
  });
}
