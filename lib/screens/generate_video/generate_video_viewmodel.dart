import 'dart:io';
import 'dart:math';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/constants/mock_data.dart';
import '../../core/constants/token_prices.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/video_template.dart';
import '../../core/services/video_save_service.dart';
import 'package:flutter/material.dart';
import '../paywall/paywall_view.dart';
import '../token_shop/token_shop_view.dart';

enum GenerateStep { pickPhoto, configure, generating, result }

class GenerateVideoViewModel extends BaseViewModel {
  final VideoTemplate template;
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final ImagePicker _imagePicker = ImagePicker();
  final VideoSaveService _saveService = VideoSaveService();

  GenerateStep _currentStep = GenerateStep.pickPhoto;
  File? _selectedImage;
  int _selectedAspectRatioIndex = 0;
  double _generationProgress = 0.0;
  bool _isGenerated = false;

  // Video seçenekleri
  int _expandedSection = -1; // -1 = hiçbiri açık değil
  int _selectedQualityIndex = 0;
  int _selectedDurationIndex = 0;

  final List<String> qualities = ['540p', '720p', '1080p'];
  final List<String> durations = ['5s', '8s', '10s'];

  // Result video player (sadece ekranda gösterim için)
  VideoPlayerController? _resultVideoController;
  bool _isResultVideoInitialized = false;
  bool _isResultMuted = false;

  GenerateVideoViewModel({required this.template});

  GenerateStep get currentStep => _currentStep;
  File? get selectedImage => _selectedImage;
  int get selectedAspectRatioIndex => _selectedAspectRatioIndex;
  double get generationProgress => _generationProgress;
  bool get isGenerated => _isGenerated;
  int get tokenCount => _storageHelper.tokenCount;

  // Video seçenek getter'ları
  int get expandedSection => _expandedSection;
  int get selectedQualityIndex => _selectedQualityIndex;
  int get selectedDurationIndex => _selectedDurationIndex;
  String get selectedQuality => qualities[_selectedQualityIndex];
  String get selectedDuration => durations[_selectedDurationIndex];

  // 1080p 10s desteklenmiyor
  bool get isValidCombination =>
      !(selectedQuality == '1080p' && selectedDuration == '10s');

  // Dinamik token hesaplama
  int get totalTokenCost {
    return TokenPrices.getBaseToken(selectedDuration, selectedQuality);
  }

  bool get hasEnoughTokens => _storageHelper.tokenCount >= totalTokenCost;

  VideoPlayerController? get resultVideoController => _resultVideoController;
  bool get isResultVideoInitialized => _isResultVideoInitialized;
  bool get isResultMuted => _isResultMuted;

  bool _isSaving = false;
  bool get isSaving => _isSaving;
  bool get isVideoReady => _saveService.isVideoReady;
  File? get cachedVideoFile => _saveService.cachedVideoFile;
  VideoSaveService get saveService => _saveService;

  final List<AspectRatioItem> aspectRatios = [
    AspectRatioItem(name: '9:16', ratio: 9 / 16, icon: '9:16'),
    AspectRatioItem(name: '1:1', ratio: 1.0, icon: '1:1'),
    AspectRatioItem(name: '16:9', ratio: 16 / 9, icon: '16:9'),
    AspectRatioItem(name: '4:5', ratio: 4 / 5, icon: '4:5'),
  ];

  // ─── Image Picking ───

  Future<void> pickFromGallery() async {
    await Permission.photos.request();

    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 90,
      requestFullMetadata: true,
    );
    if (image != null) {
      _selectedImage = File(image.path);
      _currentStep = GenerateStep.configure;
      notifyListeners();
    }
  }

  Future<void> pickFromCamera() async {
    await Permission.camera.request();

    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 90,
    );
    if (image != null) {
      _selectedImage = File(image.path);
      _currentStep = GenerateStep.configure;
      notifyListeners();
    }
  }

  void selectAspectRatio(int index) {
    _selectedAspectRatioIndex = index;
    notifyListeners();
  }

  void toggleSection(int section) {
    _expandedSection = _expandedSection == section ? -1 : section;
    notifyListeners();
  }

  void selectQuality(int index) {
    _selectedQualityIndex = index;
    // 1080p + 10s desteklenmiyor, 8s'e düş
    if (qualities[index] == '1080p' && selectedDuration == '10s') {
      _selectedDurationIndex = 1; // 8s
    }
    notifyListeners();
  }

  void selectDuration(int index) {
    // 1080p + 10s desteklenmiyor, kaliteyi 720p'ye düş
    if (durations[index] == '10s' && selectedQuality == '1080p') {
      _selectedQualityIndex = 1; // 720p
    }
    _selectedDurationIndex = index;
    notifyListeners();
  }

  void _showTokenShop(BuildContext context) {
    TokenShopView.show(context);
  }

  void changePhoto() {
    _currentStep = GenerateStep.pickPhoto;
    _selectedImage = null;
    notifyListeners();
  }

  // ─── Generation ───

  Future<void> startGeneration({BuildContext? context}) async {
    if (!hasEnoughTokens) {
      if (_storageHelper.isPremium && context != null) {
        _showTokenShop(context);
      } else {
        NavigationHelper.push(const PaywallView());
      }
      return;
    }

    _currentStep = GenerateStep.generating;
    _generationProgress = 0.0;
    notifyListeners();

    // Eski cache'i temizle (yeni video oluşturuluyor)
    _saveService.reset();

    _storageHelper.subtractTokens(totalTokenCost);

    for (int i = 0; i <= 100; i++) {
      await Future.delayed(const Duration(milliseconds: 60));
      _generationProgress = i / 100;
      notifyListeners();
    }

    _isGenerated = true;
    _currentStep = GenerateStep.result;
    notifyListeners();

    _initResultVideo();
  }

  // ─── Result Video ───

  Future<void> _initResultVideo() async {
    try {
      final allTemplates = MockData.getCategories()
          .expand((c) => c.templates)
          .toList();
      final randomTemplate = allTemplates[Random().nextInt(allTemplates.length)];

      // Video player'ı başlat (ekranda gösterim için)
      _resultVideoController = VideoPlayerController.networkUrl(
        Uri.parse(randomTemplate.videoUrl),
      );
      await _resultVideoController!.initialize();
      _resultVideoController!.setLooping(true);
      _resultVideoController!.setVolume(1.0);
      _isResultMuted = false;
      _resultVideoController!.play();
      _isResultVideoInitialized = true;
      notifyListeners();

      // Arka planda videoyu servise indir (paylaş/kaydet için)
      // Bu servis ekran kapansa bile çalışmaya devam eder
      _saveService.startDownload(randomTemplate.videoUrl);
    } catch (e) {
      debugPrint('Video init hatası: $e');
    }
  }

  void toggleResultMute() {
    if (_resultVideoController == null) {
      debugPrint('toggleResultMute: controller null!');
      return;
    }
    _isResultMuted = !_isResultMuted;
    _resultVideoController!.setVolume(_isResultMuted ? 0.0 : 1.0);
    debugPrint('toggleResultMute: muted=$_isResultMuted, volume=${_isResultMuted ? 0.0 : 1.0}');
    notifyListeners();
  }

  /// Galeriye kaydet
  Future<bool> saveVideoToGallery() async {
    if (_isSaving) return false;

    _isSaving = true;
    notifyListeners();

    try {
      final result = await _saveService.saveToGallery();
      debugPrint('ViewModel: saveToGallery sonuç=$result');
      _isSaving = false;
      notifyListeners();
      return result;
    } catch (e) {
      debugPrint('ViewModel: saveToGallery hata=$e');
      _isSaving = false;
      notifyListeners();
      return false;
    }
  }

  // ─── Favorite ───

  bool get isFavorite => _storageHelper.isFavorite(template.id);

  void toggleFavorite() {
    if (_storageHelper.isFavorite(template.id)) {
      _storageHelper.removeFromFavorites(template.id);
    } else {
      _storageHelper.addToFavorites(template.id);
    }
    notifyListeners();
  }

  // ─── Navigation ───

  void goBack() {
    switch (_currentStep) {
      case GenerateStep.pickPhoto:
        NavigationHelper.pop();
        break;
      case GenerateStep.configure:
        _currentStep = GenerateStep.pickPhoto;
        _selectedImage = null;
        notifyListeners();
        break;
      case GenerateStep.generating:
        break;
      case GenerateStep.result:
        // Sadece video player'ı dispose et
        // İndirme/kaydetme serviste devam eder
        _disposeVideoPlayer();
        NavigationHelper.popUntil((route) => route.isFirst);
        break;
    }
  }

  void _disposeVideoPlayer() {
    _resultVideoController?.dispose();
    _resultVideoController = null;
    _isResultVideoInitialized = false;
  }

  @override
  void dispose() {
    _disposeVideoPlayer();
    super.dispose();
  }
}

class AspectRatioItem {
  final String name;
  final double ratio;
  final String icon;

  AspectRatioItem({
    required this.name,
    required this.ratio,
    required this.icon,
  });
}
