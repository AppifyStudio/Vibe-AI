import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/constants/token_prices.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/video_template.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/api_service.dart';
import '../../core/services/revenue_cat_service.dart';
import '../../core/services/video_save_service.dart';
import '../../l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../paywall/paywall_view.dart';
import '../token_shop/token_shop_view.dart';

enum GenerateStep { pickPhoto, configure, generating, result }

class GenerateVideoViewModel extends BaseViewModel {
  final VideoTemplate? template;
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();
  final ImagePicker _imagePicker = ImagePicker();
  final VideoSaveService _saveService = VideoSaveService();
  final ApiService _api = ApiService();

  // Free mode params (template olmadan direkt oluşturma)
  final File? initialImage;
  final String? initialPrompt;
  final int? initialQualityIndex;
  final int? initialDurationIndex;
  final int? initialAspectRatioIndex;

  GenerateStep _currentStep = GenerateStep.pickPhoto;
  late List<File?> _selectedImages;
  int _selectedAspectRatioIndex = 0;
  double _generationProgress = 0.0;
  bool _isGenerated = false;

  // Video seçenekleri
  int _expandedSection = -1; // -1 = hiçbiri açık değil
  int _selectedQualityIndex = 0;
  int _selectedDurationIndex = 0;

  final List<String> qualities = ['540p', '720p', '1080p'];

  /// Template varsa desteklediği süreleri göster, yoksa (free mode) hepsini göster
  List<String> get durations {
    if (template == null) return ['5s', '8s', '10s'];
    return template!.supportedDurations.map((d) => '${d}s').toList();
  }

  /// Tek süre destekleniyorsa kullanıcı seçim yapamaz
  bool get canSelectDuration => durations.length > 1;

  // Result video player
  VideoPlayerController? _resultVideoController;
  bool _isResultVideoInitialized = false;
  bool _isResultMuted = false;

  // API video üretim sonucu
  String? _generatedVideoUrl;
  // ignore: unused_field
  String? _generatedVideoId; // Favori toggle ve geçmiş için kullanılacak
  CancelToken? _cancelToken;
  Timer? _progressTimer;

  String _prompt = '';
  String get prompt => _prompt;

  bool get isFreeMode => template == null;

  GenerateVideoViewModel({
    this.template,
    this.initialImage,
    this.initialPrompt,
    this.initialQualityIndex,
    this.initialDurationIndex,
    this.initialAspectRatioIndex,
  }) {
    // requiredImageCount'a göre image slot'ları oluştur
    _selectedImages = List.filled(requiredImageCount, null);
    if (isFreeMode) {
      if (initialImage != null) _selectedImages[0] = initialImage;
      _prompt = initialPrompt ?? '';
      _selectedQualityIndex = initialQualityIndex ?? 0;
      _selectedDurationIndex = initialDurationIndex ?? 0;
      _selectedAspectRatioIndex = initialAspectRatioIndex ?? 0;
    }
  }

  GenerateStep get currentStep => _currentStep;
  File? get selectedImage => _selectedImages[0];
  List<File?> get selectedImages => _selectedImages;
  int get requiredImageCount {
    if (template == null) return 1;
    final et = int.tryParse(template!.effectType ?? '') ?? 0;
    if (et > 1) return et;
    if (template!.templateType == 2) return 2;
    return 1;
  }

  bool get allImagesSelected =>
      _selectedImages.take(requiredImageCount).every((f) => f != null);
  int get selectedAspectRatioIndex => _selectedAspectRatioIndex;
  double get generationProgress => _generationProgress;
  bool get isGenerated => _isGenerated;
  int get tokenCount => _rc.cachedTokenBalance;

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

  bool get hasEnoughTokens => _rc.cachedTokenBalance >= totalTokenCost;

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

  Future<void> pickFromGallery([int index = 0]) async {
    final status = await Permission.photos.request();
    if (!status.isGranted && !status.isLimited) return;

    // Multi-image: galeriden birden fazla seç
    if (requiredImageCount > 1) {
      final remaining = _selectedImages.where((f) => f == null).length;

      if (remaining == 1) {
        // Tek boş slot kaldıysa pickImage kullan (daha güvenli)
        final XFile? image = await _imagePicker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1920,
          maxHeight: 1920,
          imageQuality: 90,
        );
        if (image != null) {
          // İlk boş slot'u bul
          final emptyIndex = _selectedImages.indexWhere((f) => f == null);
          if (emptyIndex != -1) {
            _selectedImages[emptyIndex] = File(image.path);
          }
        }
      } else {
        // Birden fazla boş slot — çoklu seçim
        final List<XFile> images = await _imagePicker.pickMultiImage(
          maxWidth: 1920,
          maxHeight: 1920,
          imageQuality: 90,
          limit: remaining,
        );
        if (images.isNotEmpty) {
          int slotIndex = 0;
          for (final img in images) {
            while (slotIndex < _selectedImages.length &&
                _selectedImages[slotIndex] != null) {
              slotIndex++;
            }
            if (slotIndex < _selectedImages.length) {
              _selectedImages[slotIndex] = File(img.path);
              slotIndex++;
            }
          }
        }
      }

      if (allImagesSelected) {
        _currentStep = GenerateStep.configure;
      }
      notifyListeners();
      return;
    }

    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 90,
      requestFullMetadata: true,
    );
    if (image != null) {
      _selectedImages[index] = File(image.path);
      if (allImagesSelected) {
        _currentStep = GenerateStep.configure;
      }
      notifyListeners();
    }
  }

  Future<void> pickFromCamera([int index = 0]) async {
    final status = await Permission.camera.request();
    if (!status.isGranted) return;

    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 90,
    );
    if (image != null) {
      _selectedImages[index] = File(image.path);
      if (allImagesSelected) {
        _currentStep = GenerateStep.configure;
      }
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

  void changePhoto([int index = 0]) {
    _currentStep = GenerateStep.pickPhoto;
    _selectedImages[index] = null;
    notifyListeners();
  }

  // ─── Generation ───

  Future<void> startGeneration({BuildContext? context}) async {
    if (_currentStep == GenerateStep.generating) return;

    if (!hasEnoughTokens) {
      if (_storageHelper.isPremium && context != null) {
        _showTokenShop(context);
      } else {
        NavigationHelper.push(const PaywallView());
      }
      return;
    }

    if (context == null) return;
    final consentGranted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(AppLocalizations.of(context).aiConsentTitle),
        content: Text(AppLocalizations.of(context).aiConsentBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppLocalizations.of(context).historyDeleteCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(AppLocalizations.of(context).onboardButtonContinue),
          ),
        ],
      ),
    );
    if (consentGranted != true) return;

    _currentStep = GenerateStep.generating;
    _generationProgress = 0.0;
    notifyListeners();

    // Eski cache'i temizle
    _saveService.reset();

    // Token maliyetini kaydet (başarı sonrası düşülecek)
    final tokenCost = totalTokenCost;
    final trackTemplateId = template?.templateId ?? 'free';
    AnalyticsService().generateStart(trackTemplateId, tokenCost);

    // Uretimden once tokeni tahsil et. Tahsilat basarisizsa pahali API
    // istegini baslatma; boylece ucretsiz video uretimi engellenir.
    final tokensSpent = await _rc.spendTokens(tokenCost);
    if (!tokensSpent) {
      AnalyticsService().generateFail(trackTemplateId, 'token_spend_failed');
      setError('errorGeneric');
      _currentStep = GenerateStep.configure;
      notifyListeners();
      return;
    }

    // Sahte progress başlat (API cevabı gelene kadar)
    _cancelToken = CancelToken();
    _startProgressEstimation();

    // Gerçek API çağrısı
    final durationValue =
        int.tryParse(selectedDuration.replaceAll('s', '')) ?? 5;
    final selectedRatio = aspectRatios[_selectedAspectRatioIndex].name;
    final imageFiles = _selectedImages
        .take(requiredImageCount)
        .where((f) => f != null)
        .cast<File>()
        .toList();
    final result = await _api.generateVideo(
      imageFiles: imageFiles,
      templateId: template?.templateId ?? 'free',
      templateName: template?.name,
      prompt: _prompt.isNotEmpty ? _prompt : null,
      quality: selectedQuality,
      duration: durationValue,
      aspectRatio: selectedRatio,
      cancelToken: _cancelToken,
    );

    // Progress timer'ı durdur
    _progressTimer?.cancel();

    if (result.isSuccess && result.data != null) {
      final videoData = result.data!['video'] as Map<String, dynamic>?;
      if (videoData != null) {
        _generatedVideoUrl = videoData['url']?.toString();
        _generatedVideoId = videoData['id']?.toString();
      }

      _generationProgress = 1.0;
      _isGenerated = true;
      _currentStep = GenerateStep.result;
      AnalyticsService().generateSuccess(trackTemplateId);
      notifyListeners();
      _initResultVideo();
    } else {
      AnalyticsService().generateFail(
        trackTemplateId,
        result.error ?? 'unknown',
      );
      setError(result.error ?? 'errorVideoCreationFailed');
      _currentStep = GenerateStep.configure;
      notifyListeners();
    }
  }

  /// API cevabı gelene kadar simüle progress (0-90%)
  void _startProgressEstimation() {
    int tick = 0;
    _progressTimer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (_currentStep != GenerateStep.generating) {
        timer.cancel();
        return;
      }
      tick++;
      if (tick <= 100) {
        // 0-50% ilk 30 saniye
        _generationProgress = tick / 200.0;
      } else if (tick <= 300) {
        // 50-80% sonraki 60 saniye
        _generationProgress = 0.5 + (tick - 100) / 666.0;
      } else if (tick <= 600) {
        // 80-92% sonraki 90 saniye
        _generationProgress = 0.8 + (tick - 300) / 2500.0;
      }
      // 92%'den sonra bekleme (API cevabını bekle)
      notifyListeners();
    });
  }

  // ─── Result Video ───

  Future<void> _initResultVideo() async {
    if (_generatedVideoUrl == null || _generatedVideoUrl!.isEmpty) return;

    try {
      _resultVideoController = VideoPlayerController.networkUrl(
        Uri.parse(_generatedVideoUrl!),
      );
      await _resultVideoController!.initialize();
      _resultVideoController!.setLooping(true);
      _resultVideoController!.setVolume(1.0);
      _isResultMuted = false;
      _resultVideoController!.play();
      _isResultVideoInitialized = true;
      notifyListeners();

      // Arka planda videoyu servise indir (paylaş/kaydet için)
      _saveService.startDownload(_generatedVideoUrl!);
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
    debugPrint(
      'toggleResultMute: muted=$_isResultMuted, volume=${_isResultMuted ? 0.0 : 1.0}',
    );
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

  bool get isFavorite =>
      template != null ? _storageHelper.isFavorite(template!.id) : false;

  void toggleFavorite() {
    if (template == null) return;
    if (_storageHelper.isFavorite(template!.id)) {
      _storageHelper.removeFromFavorites(template!.id);
    } else {
      _storageHelper.addToFavorites(template!.id);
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
        _selectedImages = List.filled(requiredImageCount, null);
        notifyListeners();
        break;
      case GenerateStep.generating:
        break;
      case GenerateStep.result:
        _disposeVideoPlayer();
        NavigationHelper.pop();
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
    _progressTimer?.cancel();
    _cancelToken?.cancel();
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
