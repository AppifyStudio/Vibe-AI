import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/models/video_template.dart';

class VideoDetailViewModel extends BaseViewModel {
  final VideoTemplate template;
  final GetStorageHelper _storageHelper = GetStorageHelper();
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;
  int _selectedAspectRatioIndex = 0;
  bool _isGenerating = false;

  VideoDetailViewModel({required this.template});

  VideoPlayerController? get videoController => _videoController;
  bool get isVideoInitialized => _isVideoInitialized;
  int get selectedAspectRatioIndex => _selectedAspectRatioIndex;
  bool get isGenerating => _isGenerating;
  int get tokenCount => _storageHelper.tokenCount;
  bool get isFavorite => _storageHelper.isFavorite(template.id);

  final List<AspectRatioOption> aspectRatioOptions = [
    AspectRatioOption(name: '9:16', ratio: 9 / 16, icon: '9:16'),
    AspectRatioOption(name: '1:1', ratio: 1.0, icon: '1:1'),
    AspectRatioOption(name: '16:9', ratio: 16 / 9, icon: '16:9'),
    AspectRatioOption(name: '4:5', ratio: 4 / 5, icon: '4:5'),
  ];

  AspectRatioOption get selectedAspectRatio =>
      aspectRatioOptions[_selectedAspectRatioIndex];

  Future<void> initVideo() async {
    try {
      _videoController = VideoPlayerController.networkUrl(
        Uri.parse(template.videoUrl),
      );
      await _videoController!.initialize();
      _videoController!.setLooping(true);
      _videoController!.play();
      _isVideoInitialized = true;
      notifyListeners();
    } catch (e) {
      setError('Failed to load video');
    }
  }

  void selectAspectRatio(int index) {
    _selectedAspectRatioIndex = index;
    notifyListeners();
  }

  void toggleFavorite() {
    if (_storageHelper.isFavorite(template.id)) {
      _storageHelper.removeFromFavorites(template.id);
    } else {
      _storageHelper.addToFavorites(template.id);
    }
    notifyListeners();
  }

  Future<void> generateVideo() async {
    if (_storageHelper.tokenCount < template.tokenCost) {
      setError('Not enough tokens');
      return;
    }

    _isGenerating = true;
    notifyListeners();

    // Mock generation - simulate processing
    await Future.delayed(const Duration(seconds: 2));

    _storageHelper.subtractTokens(template.tokenCost);
    _isGenerating = false;
    notifyListeners();
  }

  void togglePlayPause() {
    if (_videoController?.value.isPlaying ?? false) {
      _videoController?.pause();
    } else {
      _videoController?.play();
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }
}

class AspectRatioOption {
  final String name;
  final double ratio;
  final String icon;

  AspectRatioOption({
    required this.name,
    required this.ratio,
    required this.icon,
  });
}
