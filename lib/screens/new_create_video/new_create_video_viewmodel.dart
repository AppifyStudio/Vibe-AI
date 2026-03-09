import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/constants/token_prices.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/revenue_cat_service.dart';
import '../generate_video/generate_video_view.dart';
import '../paywall/paywall_view.dart';
import '../token_shop/token_shop_view.dart';

class NewCreateVideoViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();
  final ImagePicker _imagePicker = ImagePicker();

  // 0: Image to Video, 1: Text to Video
  int _selectedMode = 0;
  String _prompt = '';
  File? _selectedImage;

  // Video ayarları
  int _selectedQualityIndex = 0;
  int _selectedDurationIndex = 0;
  int _selectedAspectRatioIndex = 0;
  int _expandedSection = -1; // -1 = hiçbiri açık değil

  final List<String> qualities = ['540p', '720p', '1080p'];
  final List<String> durations = ['5s', '8s', '10s'];
  final List<Map<String, String>> aspectRatios = [
    {'name': '9:16', 'icon': '9:16'},
    {'name': '1:1', 'icon': '1:1'},
    {'name': '16:9', 'icon': '16:9'},
    {'name': '4:5', 'icon': '4:5'},
  ];

  // Getters
  int get selectedMode => _selectedMode;
  String get prompt => _prompt;
  File? get selectedImage => _selectedImage;
  int get selectedQualityIndex => _selectedQualityIndex;
  int get selectedDurationIndex => _selectedDurationIndex;
  int get selectedAspectRatioIndex => _selectedAspectRatioIndex;
  String get selectedQuality => qualities[_selectedQualityIndex];
  String get selectedDuration => durations[_selectedDurationIndex];
  String get selectedAspectRatio => aspectRatios[_selectedAspectRatioIndex]['name']!;
  int get tokenCount => _rc.cachedTokenBalance;

  // 1080p 10s desteklenmiyor
  bool get isValidCombination =>
      !(selectedQuality == '1080p' && selectedDuration == '10s');

  int get totalTokenCost {
    return TokenPrices.getBaseToken(selectedDuration, selectedQuality);
  }

  bool get hasEnoughTokens => _rc.cachedTokenBalance >= totalTokenCost;

  bool get canGenerate {
    if (_selectedMode == 0) {
      // Image to Video: fotoğraf + prompt zorunlu
      return _selectedImage != null && _prompt.trim().isNotEmpty;
    } else {
      // Text to Video: prompt zorunlu
      return _prompt.trim().isNotEmpty;
    }
  }

  // ─── Mode Toggle ───

  void selectMode(int mode) {
    _selectedMode = mode;
    notifyListeners();
  }

  // ─── Prompt ───

  void updatePrompt(String value) {
    _prompt = value;
    notifyListeners();
  }

  // ─── Image Picking ───

  Future<void> pickFromGallery() async {
    final status = await Permission.photos.request();
    if (!status.isGranted && !status.isLimited) return;

    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 90,
      requestFullMetadata: true,
    );
    if (image != null) {
      _selectedImage = File(image.path);
      notifyListeners();
    }
  }

  Future<void> pickFromCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) return;

    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      maxHeight: 1920,
      imageQuality: 90,
    );
    if (image != null) {
      _selectedImage = File(image.path);
      notifyListeners();
    }
  }

  void removeImage() {
    _selectedImage = null;
    notifyListeners();
  }

  // ─── Settings ───

  int get expandedSection => _expandedSection;

  void toggleSection(int section) {
    _expandedSection = _expandedSection == section ? -1 : section;
    notifyListeners();
  }

  void selectQuality(int index) {
    _selectedQualityIndex = index;
    if (qualities[index] == '1080p' && selectedDuration == '10s') {
      _selectedDurationIndex = 1; // 8s
    }
    notifyListeners();
  }

  void selectDuration(int index) {
    if (durations[index] == '10s' && selectedQuality == '1080p') {
      _selectedQualityIndex = 1; // 720p
    }
    _selectedDurationIndex = index;
    notifyListeners();
  }

  void selectAspectRatio(int index) {
    _selectedAspectRatioIndex = index;
    notifyListeners();
  }

  // ─── Generation ───

  Future<void> startGeneration(BuildContext context) async {
    if (!canGenerate) return;

    if (!hasEnoughTokens) {
      if (_storageHelper.isPremium) {
        TokenShopView.show(context);
      } else {
        NavigationHelper.push(const PaywallView());
      }
      return;
    }

    await NavigationHelper.push(
      GenerateVideoView.freeMode(
        initialImage: _selectedMode == 0 ? _selectedImage : null,
        initialPrompt: _prompt.isNotEmpty ? _prompt : null,
        initialQualityIndex: _selectedQualityIndex,
        initialDurationIndex: _selectedDurationIndex,
        initialAspectRatioIndex: _selectedAspectRatioIndex,
      ),
    );
  }
}
