import 'dart:io';
import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';
import '../../core/constants/app_colors.dart';
import '../../core/helpers/error_resolver.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/models/video_template.dart';
import '../../l10n/app_localizations.dart';
import 'generate_video_viewmodel.dart';

class GenerateVideoView extends StatefulWidget {
  final VideoTemplate? template;
  final File? initialImage;
  final String? initialPrompt;
  final int? initialQualityIndex;
  final int? initialDurationIndex;

  const GenerateVideoView({super.key, required VideoTemplate this.template})
    : initialImage = null,
      initialPrompt = null,
      initialQualityIndex = null,
      initialDurationIndex = null,
      initialAspectRatioIndex = null;

  final int? initialAspectRatioIndex;

  const GenerateVideoView.freeMode({
    super.key,
    this.initialImage,
    this.initialPrompt,
    this.initialQualityIndex,
    this.initialDurationIndex,
    this.initialAspectRatioIndex,
  }) : template = null;

  @override
  State<GenerateVideoView> createState() => _GenerateVideoViewState();
}

class _GenerateVideoViewState extends State<GenerateVideoView>
    with TickerProviderStateMixin {
  late GenerateVideoViewModel viewModel;
  late AnimationController _shimmerController;
  late AnimationController _pulseController;
  late AnimationController _rotateController;
  late AnimationController _successController;
  late AnimationController _scanController;

  @override
  void initState() {
    super.initState();
    viewModel = GenerateVideoViewModel(
      template: widget.template,
      initialImage: widget.initialImage,
      initialPrompt: widget.initialPrompt,
      initialQualityIndex: widget.initialQualityIndex,
      initialDurationIndex: widget.initialDurationIndex,
      initialAspectRatioIndex: widget.initialAspectRatioIndex,
    );
    // Free modda generation'ı otomatik başlat
    if (viewModel.isFreeMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) viewModel.startGeneration(context: context);
      });
    }
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
    _successController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _pulseController.dispose();
    _rotateController.dispose();
    _successController.dispose();
    _scanController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<GenerateVideoViewModel>(
        builder: (context, vm, child) {
          // Hata durumunda SnackBar göster (sadece bir kez)
          if (vm.errorMessage != null) {
            final errorMsg = vm.errorMessage;
            vm.clearError();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && errorMsg != null) {
                final l10n = AppLocalizations.of(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.resolveError(errorMsg)),
                    backgroundColor: const Color(0xFFEF4444),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    action: SnackBarAction(
                      label: l10n.commonOk,
                      textColor: Colors.white,
                      onPressed: () {},
                    ),
                  ),
                );
              }
            });
          }

          // Result ekranında success animasyonunu tetikle
          if (vm.currentStep == GenerateStep.result) {
            _successController.forward();
          }

          // Result step tam ekran olsun
          if (vm.currentStep == GenerateStep.result) {
            return Scaffold(
              backgroundColor: Colors.black,
              body: _buildResultStep(vm),
            );
          }

          return Scaffold(
            backgroundColor: const Color(0xFF0A0A0F),
            body: SafeArea(
              child: Column(
                children: [
                  _buildHeader(vm),
                  Expanded(child: _buildCurrentStep(vm)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(GenerateVideoViewModel vm) {
    final l10n = AppLocalizations.of(context);
    String title;
    switch (vm.currentStep) {
      case GenerateStep.pickPhoto:
        title = l10n.generateStepPickPhoto;
        break;
      case GenerateStep.configure:
        title = vm.template?.title ?? l10n.generateStepConfigure;
        break;
      case GenerateStep.generating:
        title = l10n.generateStepGenerating;
        break;
      case GenerateStep.result:
        title = l10n.generateStepResult;
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          if (vm.currentStep != GenerateStep.generating)
            IconButton(
              onPressed: vm.goBack,
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 20,
              ),
            )
          else
            const SizedBox(width: 48),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ), // title is already from l10n
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildCurrentStep(GenerateVideoViewModel vm) {
    switch (vm.currentStep) {
      case GenerateStep.pickPhoto:
        return _buildPickPhotoStep(vm);
      case GenerateStep.configure:
        return _buildConfigureStep(vm);
      case GenerateStep.generating:
        return _buildGeneratingStep(vm);
      case GenerateStep.result:
        return _buildResultStep(vm);
    }
  }

  // ─── STEP 1: Pick Photo ───

  Widget _buildPickPhotoStep(GenerateVideoViewModel vm) {
    final l10n = AppLocalizations.of(context);
    final imageCount = vm.requiredImageCount;
    final isMultiImage = imageCount > 1;
    final selectedCount = vm.selectedImages.where((f) => f != null).length;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        children: [
          // Template info card
          if (vm.template != null)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF8B5CF6).withValues(alpha: 0.08),
                    const Color(0xFFEC4899).withValues(alpha: 0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: const Color(0xFF8B5CF6).withValues(alpha: 0.15),
                  width: 0.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vm.template!.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isMultiImage
                              ? '$selectedCount / $imageCount photos selected'
                              : l10n.generateTemplateSelected,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.4),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tokenYellow.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.bolt_rounded,
                          color: AppColors.tokenYellow,
                          size: 14,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${vm.totalTokenCost}',
                          style: const TextStyle(
                            color: AppColors.tokenYellow,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 24),

          // Hero upload area
          if (isMultiImage) ...[
            // Seçili fotoğraflar — horizontal scroll
            if (selectedCount > 0) ...[
              SizedBox(
                height: 180,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: selectedCount,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    // Sadece dolu slot'ları göster
                    final filledImages = vm.selectedImages
                        .where((f) => f != null)
                        .toList();
                    final file = filledImages[index];
                    final originalIndex = vm.selectedImages.indexOf(file);
                    return Stack(
                      children: [
                        Container(
                          width: 130,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(
                                0xFF8B5CF6,
                              ).withValues(alpha: 0.3),
                              width: 1.5,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.file(file!, fit: BoxFit.cover),
                          ),
                        ),
                        // Sıra numarası
                        Positioned(
                          bottom: 6,
                          left: 6,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Sil butonu
                        Positioned(
                          top: 6,
                          right: 6,
                          child: GestureDetector(
                            onTap: () => vm.changePhoto(originalIndex),
                            child: Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Fotoğraf ekle butonları
            if (!vm.allImagesSelected) ...[
              // Boş durumda büyük upload alanı
              if (selectedCount == 0)
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFF8B5CF6).withValues(alpha: 0.2),
                              const Color(0xFFEC4899).withValues(alpha: 0.15),
                            ],
                          ),
                          border: Border.all(
                            color: const Color(
                              0xFF8B5CF6,
                            ).withValues(alpha: 0.25),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.add_photo_alternate_rounded,
                          color: Color(0xFF8B5CF6),
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Select $imageCount Photos',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'From gallery or camera',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.35),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 16),

              // Gallery + Camera butonları
              Row(
                children: [
                  Expanded(
                    child: _buildPickButton(
                      icon: Icons.photo_library_rounded,
                      label: selectedCount == 0
                          ? l10n.generateSourceGallery
                          : '+ ${imageCount - selectedCount} ${l10n.generateSourceGallery}',
                      color: const Color(0xFF8B5CF6),
                      onTap: () => vm.pickFromGallery(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Builder(
                      builder: (_) {
                        // Kamera için ilk boş slot'u bul
                        int targetIndex = 0;
                        for (int i = 0; i < imageCount; i++) {
                          if (vm.selectedImages[i] == null) {
                            targetIndex = i;
                            break;
                          }
                        }
                        return _buildPickButton(
                          icon: Icons.camera_alt_rounded,
                          label: l10n.generateSourceCamera,
                          color: const Color(0xFFEC4899),
                          onTap: () => vm.pickFromCamera(targetIndex),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ] else ...[
            // Tek fotoğraf — orijinal layout
            _buildImageSlot(vm, 0),
          ],

          const SizedBox(height: 20),

          // Quick pick buttons (sadece tek fotoğraf modunda)
          if (!isMultiImage && !vm.allImagesSelected)
            Row(
              children: [
                Expanded(
                  child: _buildPickButton(
                    icon: Icons.photo_library_rounded,
                    label: l10n.generateSourceGallery,
                    color: const Color(0xFF8B5CF6),
                    onTap: () => vm.pickFromGallery(0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPickButton(
                    icon: Icons.camera_alt_rounded,
                    label: l10n.generateSourceCamera,
                    color: const Color(0xFFEC4899),
                    onTap: () => vm.pickFromCamera(0),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildImageSlot(GenerateVideoViewModel vm, int index) {
    final file = index < vm.selectedImages.length
        ? vm.selectedImages[index]
        : null;
    final isMultiImage = vm.requiredImageCount > 1;
    final label = isMultiImage ? 'Photo ${index + 1}' : null;

    if (file != null) {
      return Container(
        height: isMultiImage ? 220 : 320,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox.expand(
                child: Image.file(file, fit: BoxFit.cover),
              ),
            ),
            // Remove button
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () => vm.changePhoto(index),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                        ),
                      ),
                      child: const Icon(
                        Icons.close_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (label != null)
              Positioned(
                bottom: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    // Empty slot - hero upload area
    return GestureDetector(
      onTap: () => _showPickerForSlot(vm, index),
      child: Container(
        height: isMultiImage ? 220 : 320,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.08),
            width: 1,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Decorative gradient circles
            Positioned(
              top: isMultiImage ? 20 : 40,
              right: isMultiImage ? 10 : 30,
              child: Container(
                width: isMultiImage ? 50 : 80,
                height: isMultiImage ? 50 : 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF8B5CF6).withValues(alpha: 0.15),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: isMultiImage ? 20 : 50,
              left: isMultiImage ? 10 : 20,
              child: Container(
                width: isMultiImage ? 40 : 60,
                height: isMultiImage ? 40 : 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFFEC4899).withValues(alpha: 0.12),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            // Center content
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Upload icon with gradient ring
                Container(
                  width: isMultiImage ? 60 : 80,
                  height: isMultiImage ? 60 : 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF8B5CF6).withValues(alpha: 0.2),
                        const Color(0xFFEC4899).withValues(alpha: 0.15),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(
                      color: const Color(0xFF8B5CF6).withValues(alpha: 0.25),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    Icons.add_photo_alternate_rounded,
                    color: const Color(0xFF8B5CF6),
                    size: isMultiImage ? 28 : 36,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  label ?? AppLocalizations.of(context).generateUploadTitle,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMultiImage ? 14 : 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (!isMultiImage) ...[
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      AppLocalizations.of(context).generateUploadSubtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.4),
                        fontSize: 13,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showPickerForSlot(GenerateVideoViewModel vm, int index) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final l10n = AppLocalizations.of(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Expanded(
                  child: _buildPickButton(
                    icon: Icons.photo_library_rounded,
                    label: l10n.generateSourceGallery,
                    color: const Color(0xFF8B5CF6),
                    onTap: () {
                      Navigator.pop(ctx);
                      vm.pickFromGallery(index);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPickButton(
                    icon: Icons.camera_alt_rounded,
                    label: l10n.generateSourceCamera,
                    color: const Color(0xFFEC4899),
                    onTap: () {
                      Navigator.pop(ctx);
                      vm.pickFromCamera(index);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPickButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.2), width: 0.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigureImagePreview(GenerateVideoViewModel vm, int index) {
    final file = vm.selectedImages[index];
    final isMulti = vm.requiredImageCount > 1;
    if (file == null) return const SizedBox.shrink();
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: isMulti ? 100 : double.infinity,
            height: isMulti ? 140 : 200,
            child: Image.file(file, fit: BoxFit.cover),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: GestureDetector(
            onTap: () => vm.changePhoto(index),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.swap_horiz_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 6,
          left: 6,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              'Photo ${index + 1}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── STEP 2: Configure ───

  Widget _buildConfigureStep(GenerateVideoViewModel vm) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: Column(
              children: [
                // Selected photo preview
                if (vm.requiredImageCount > 1)
                  SizedBox(
                    height: 140,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: vm.requiredImageCount,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) =>
                          _buildConfigureImagePreview(vm, index),
                    ),
                  )
                else
                  Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(minHeight: 280),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.03),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.06),
                            width: 0.5,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.file(
                            vm.selectedImage!,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      // Change photo button
                      Positioned(
                        top: 12,
                        right: 12,
                        child: GestureDetector(
                          onTap: vm.changePhoto,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.15),
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.swap_horiz_rounded,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      l10n.generateChangePhoto,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 20),

                // Circle-based settings row
                _buildConfigureSettingsRow(vm),

                const SizedBox(height: 16),

                // Token summary
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.tokenYellow.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.tokenYellow.withValues(alpha: 0.12),
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.bolt_rounded,
                            color: AppColors.tokenYellow,
                            size: 16,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${vm.selectedQuality} · ${l10n.generateDurationSeconds(vm.selectedDuration.replaceAll('s', ''))} · ${vm.aspectRatios[vm.selectedAspectRatioIndex].name}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.tokenYellow.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.bolt_rounded,
                              color: AppColors.tokenYellow,
                              size: 14,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '${vm.totalTokenCost}',
                              style: const TextStyle(
                                color: AppColors.tokenYellow,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Generate button
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: GestureDetector(
            onTap: () => vm.startGeneration(context: context),
            child: AnimatedBuilder(
              animation: _shimmerController,
              builder: (context, child) {
                final glowPhase = ((_shimmerController.value * 2) % 1.0);
                final glowOpacity =
                    0.25 +
                    (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) * 0.3;
                final glowBlur =
                    16.0 +
                    (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) * 16.0;
                return Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    gradient: LinearGradient(
                      colors: const [
                        Color(0xFFEC4899),
                        Color(0xFFA855F7),
                        Color(0xFF8B5CF6),
                      ],
                      begin: Alignment(
                        -1.5 + 3.0 * _shimmerController.value,
                        -0.5,
                      ),
                      end: Alignment(0.5 + 3.0 * _shimmerController.value, 0.5),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(
                          0xFFA855F7,
                        ).withValues(alpha: glowOpacity),
                        blurRadius: glowBlur,
                        spreadRadius: 1,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.auto_awesome,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        l10n.generateCreateButton,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // ─── Circle Settings Row ───

  Widget _buildConfigureSettingsRow(GenerateVideoViewModel vm) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildSettingCircle(
                icon: Icons.high_quality_rounded,
                label: l10n.generateSettingQuality,
                value: vm.selectedQuality,
                color: const Color(0xFFEC4899),
                isExpanded: vm.expandedSection == 0,
                onTap: () => vm.toggleSection(0),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildSettingCircle(
                icon: Icons.timer_rounded,
                label: l10n.generateSettingDuration,
                value: l10n.generateDurationSeconds(
                  vm.selectedDuration.replaceAll('s', ''),
                ),
                color: const Color(0xFF06B6D4),
                isExpanded: vm.expandedSection == 1,
                onTap: vm.canSelectDuration ? () => vm.toggleSection(1) : null,
                disabled: !vm.canSelectDuration,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildSettingCircle(
                icon: Icons.aspect_ratio_rounded,
                label: l10n.generateSettingAspectRatio,
                value: vm.aspectRatios[vm.selectedAspectRatioIndex].name,
                color: const Color(0xFF8B5CF6),
                isExpanded: vm.expandedSection == 2,
                onTap: () => vm.toggleSection(2),
              ),
            ),
          ],
        ),
        // Expanded options
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          crossFadeState: vm.expandedSection >= 0
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: const SizedBox.shrink(),
          secondChild: _buildExpandedSettingOptions(vm),
        ),
      ],
    );
  }

  Widget _buildSettingCircle({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required bool isExpanded,
    VoidCallback? onTap,
    bool disabled = false,
  }) {
    final effectiveColor = disabled ? color.withValues(alpha: 0.4) : color;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isExpanded
              ? effectiveColor.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: disabled ? 0.03 : 0.05),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isExpanded
                ? effectiveColor.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.06),
            width: isExpanded ? 1.5 : 0.5,
          ),
        ),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: effectiveColor.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: effectiveColor, size: 20),
                ),
                if (disabled)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.15),
                          width: 0.5,
                        ),
                      ),
                      child: Icon(
                        Icons.lock_rounded,
                        color: Colors.white.withValues(alpha: 0.5),
                        size: 9,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: disabled
                    ? Colors.white.withValues(alpha: 0.5)
                    : Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: disabled ? 0.2 : 0.35),
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedSettingOptions(GenerateVideoViewModel vm) {
    final l10n = AppLocalizations.of(context);
    final section = vm.expandedSection;

    List<String> options;
    int selectedIndex;
    void Function(int) onSelect;

    if (section == 0) {
      options = vm.qualities;
      selectedIndex = vm.selectedQualityIndex;
      onSelect = vm.selectQuality;
    } else if (section == 1) {
      options = vm.durations
          .map((d) => l10n.generateDurationSeconds(d.replaceAll('s', '')))
          .toList();
      selectedIndex = vm.selectedDurationIndex;
      onSelect = vm.selectDuration;
    } else {
      options = vm.aspectRatios.map((e) => e.icon).toList();
      selectedIndex = vm.selectedAspectRatioIndex;
      onSelect = vm.selectAspectRatio;
    }

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: List.generate(options.length, (i) {
          final isSelected = selectedIndex == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => onSelect(i),
              child: Container(
                margin: EdgeInsets.only(right: i < options.length - 1 ? 8 : 0),
                height: 44,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary.withValues(alpha: 0.2)
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : Colors.white.withValues(alpha: 0.1),
                    width: isSelected ? 1.5 : 0.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    options[i],
                    style: TextStyle(
                      color: isSelected ? AppColors.primary : Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ─── STEP 3: Generating (Modern) ───

  Widget _buildGeneratingStep(GenerateVideoViewModel vm) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.08),

          // Photo-to-video transformation animation
          AnimatedBuilder(
            animation: Listenable.merge([
              _rotateController,
              _pulseController,
              _scanController,
            ]),
            builder: (context, child) {
              final pulse = 1.0 + (_pulseController.value * 0.05);
              final scanY = _scanController.value;
              final progress = vm.generationProgress;
              // Photo becomes clearer as progress increases
              final blurAmount = (1.0 - progress) * 3.0;
              return Transform.scale(
                scale: pulse,
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer rotating gradient ring
                      Transform.rotate(
                        angle: _rotateController.value * 2 * pi,
                        child: Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(28),
                            gradient: SweepGradient(
                              colors: [
                                const Color(0xFFEC4899).withValues(alpha: 0.0),
                                const Color(0xFFEC4899),
                                const Color(0xFF8B5CF6),
                                const Color(0xFF06B6D4),
                                const Color(0xFF8B5CF6),
                                const Color(0xFFEC4899).withValues(alpha: 0.0),
                              ],
                              stops: const [0.0, 0.15, 0.35, 0.5, 0.7, 1.0],
                            ),
                          ),
                        ),
                      ),
                      // Inner container with photo
                      Container(
                        width: 184,
                        height: 184,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: const Color(0xFF0A0A0F),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // User's photo with progressive clarity
                              if (vm.selectedImage != null)
                                ImageFiltered(
                                  imageFilter: ImageFilter.blur(
                                    sigmaX: blurAmount,
                                    sigmaY: blurAmount,
                                  ),
                                  child: Image.file(
                                    vm.selectedImage!,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              else
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: RadialGradient(
                                      colors: [
                                        const Color(
                                          0xFF8B5CF6,
                                        ).withValues(alpha: 0.25),
                                        const Color(
                                          0xFFEC4899,
                                        ).withValues(alpha: 0.1),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.auto_awesome,
                                    color: Color(0xFF8B5CF6),
                                    size: 48,
                                  ),
                                ),
                              // Dark overlay that fades as progress increases
                              Container(
                                color: Colors.black.withValues(
                                  alpha: 0.3 * (1.0 - progress),
                                ),
                              ),
                              // Scanning line effect
                              Positioned(
                                top: scanY * 184 - 20,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: 40,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        const Color(
                                          0xFF8B5CF6,
                                        ).withValues(alpha: 0.0),
                                        const Color(
                                          0xFF8B5CF6,
                                        ).withValues(alpha: 0.3),
                                        const Color(
                                          0xFF06B6D4,
                                        ).withValues(alpha: 0.3),
                                        const Color(
                                          0xFF06B6D4,
                                        ).withValues(alpha: 0.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              // Sparkle particles along edges
                              ..._buildParticles(_rotateController.value),
                              // AI processing badge
                              Positioned(
                                bottom: 10,
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(
                                        alpha: 0.6,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: const Color(
                                          0xFF8B5CF6,
                                        ).withValues(alpha: 0.4),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.auto_awesome,
                                          color: const Color(0xFF8B5CF6),
                                          size: 12,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${(progress * 100).toInt()}%',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 36),

          // Title
          Text(
            AppLocalizations.of(context).generateProcessingTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            vm.template != null
                ? AppLocalizations.of(
                    context,
                  ).generateProcessingTemplate(vm.template!.title)
                : AppLocalizations.of(context).generateProcessingFree,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 36),

          // Modern progress bar
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.06),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                // Progress percentage
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _getStepText(vm.generationProgress, context),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      AppLocalizations.of(
                        context,
                      ).progressPercent((vm.generationProgress * 100).toInt()),
                      style: const TextStyle(
                        color: Color(0xFF8B5CF6),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Gradient progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Stack(
                    children: [
                      Container(
                        height: 10,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      AnimatedBuilder(
                        animation: _shimmerController,
                        builder: (context, child) {
                          return FractionallySizedBox(
                            widthFactor: vm.generationProgress,
                            child: Container(
                              height: 10,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                gradient: LinearGradient(
                                  colors: const [
                                    Color(0xFFEC4899),
                                    Color(0xFF8B5CF6),
                                    Color(0xFF06B6D4),
                                  ],
                                  begin: Alignment(
                                    -1.0 + 2.0 * _shimmerController.value,
                                    0,
                                  ),
                                  end: Alignment(
                                    1.0 + 2.0 * _shimmerController.value,
                                    0,
                                  ),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF8B5CF6,
                                    ).withValues(alpha: 0.5),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Step indicators
          _buildStepIndicators(vm.generationProgress, context),

          SizedBox(height: MediaQuery.of(context).size.height * 0.05),

          // Estimated time
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.schedule_rounded,
                  color: Colors.white.withValues(alpha: 0.4),
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  _getEstimatedTime(vm.generationProgress, context),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.4),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  List<Widget> _buildParticles(double animValue) {
    final particles = <Widget>[];
    const count = 8;
    for (int i = 0; i < count; i++) {
      final angle = (i / count) * 2 * pi + animValue * 2 * pi;
      final radius = 80.0 + sin(angle * 3 + animValue * 6) * 12;
      final x = 92 + cos(angle) * radius;
      final y = 92 + sin(angle) * radius;
      final opacity = (0.3 + 0.7 * ((sin(angle * 2 + animValue * 4) + 1) / 2));
      final size = 3.0 + sin(angle + animValue * 8) * 1.5;
      particles.add(
        Positioned(
          left: x - size / 2,
          top: y - size / 2,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.lerp(
                const Color(0xFF8B5CF6),
                const Color(0xFF06B6D4),
                (sin(angle) + 1) / 2,
              )!.withValues(alpha: opacity),
              boxShadow: [
                BoxShadow(
                  color: const Color(
                    0xFF8B5CF6,
                  ).withValues(alpha: opacity * 0.5),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
        ),
      );
    }
    return particles;
  }

  String _getStepText(double progress, BuildContext ctx) {
    final l10n = AppLocalizations.of(ctx);
    if (progress < 0.2) return l10n.generateProgressAnalyzing;
    if (progress < 0.45) return l10n.generateProgressApplyingModel;
    if (progress < 0.7) return l10n.generateProgressRenderingFrames;
    if (progress < 0.9) return l10n.generateProgressMerging;
    return l10n.generateProgressFinalTouches;
  }

  String _getEstimatedTime(double progress, BuildContext ctx) {
    final l10n = AppLocalizations.of(ctx);
    if (progress >= 0.95) return l10n.generateEtaCompleting;
    if (progress < 0.1) return l10n.generateEta25;
    if (progress < 0.5) return l10n.generateEta13;
    if (progress < 0.8) return l10n.generateEta1;
    return l10n.generateEtaAlmostDone;
  }

  Widget _buildStepIndicators(double progress, BuildContext ctx) {
    final l10n = AppLocalizations.of(ctx);
    final steps = [
      _StepData(
        l10n.generateStepLabelAnalyze,
        Icons.search_rounded,
        progress >= 0.2,
      ),
      _StepData(
        l10n.generateStepLabelAiModel,
        Icons.psychology_rounded,
        progress >= 0.45,
      ),
      _StepData(
        l10n.generateStepLabelRender,
        Icons.movie_creation_rounded,
        progress >= 0.7,
      ),
      _StepData(
        l10n.generateStepLabelFinish,
        Icons.check_circle_rounded,
        progress >= 0.95,
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: steps.map((step) {
        final isActive = step.isDone;
        return Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? const Color(0xFF8B5CF6).withValues(alpha: 0.2)
                    : Colors.white.withValues(alpha: 0.05),
                border: Border.all(
                  color: isActive
                      ? const Color(0xFF8B5CF6)
                      : Colors.white.withValues(alpha: 0.1),
                  width: 1.5,
                ),
              ),
              child: Icon(
                step.icon,
                color: isActive
                    ? const Color(0xFF8B5CF6)
                    : Colors.white.withValues(alpha: 0.3),
                size: 18,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              step.label,
              style: TextStyle(
                color: isActive
                    ? Colors.white.withValues(alpha: 0.8)
                    : Colors.white.withValues(alpha: 0.3),
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  // ─── STEP 4: Result (Full Screen with Video) ───

  void _requestReviewOnce() {
    final storage = GetStorageHelper();
    if (!storage.hasReviewed) {
      storage.hasReviewed = true;
      Future.delayed(const Duration(seconds: 2), () async {
        final inAppReview = InAppReview.instance;
        if (await inAppReview.isAvailable()) {
          await inAppReview.requestReview();
        }
      });
    }
  }

  Widget _buildResultStep(GenerateVideoViewModel vm) {
    _requestReviewOnce();
    return Stack(
      fit: StackFit.expand,
      children: [
        // Full screen video background
        _buildResultBackground(vm),

        // Gradient overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.3),
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.5),
                  Colors.black.withValues(alpha: 0.9),
                ],
                stops: const [0.0, 0.15, 0.4, 0.65, 0.85],
              ),
            ),
          ),
        ),

        // Top bar: back + mute
        Positioned(
          top: MediaQuery.of(context).padding.top + 12,
          left: 16,
          right: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back button
              GestureDetector(
                onTap: vm.goBack,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
              // Mute button
              if (vm.isResultVideoInitialized)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    debugPrint('Mute butonu tıklandı');
                    vm.toggleResultMute();
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Icon(
                      vm.isResultMuted
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                )
              else
                const SizedBox(width: 44),
            ],
          ),
        ),

        // Bottom content
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              bottom: MediaQuery.of(context).padding.bottom + 32,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated success badge - gradient ring
                ScaleTransition(
                  scale: CurvedAnimation(
                    parent: _successController,
                    curve: Curves.elasticOut,
                  ),
                  child: AnimatedBuilder(
                    animation: _rotateController,
                    builder: (context, child) {
                      return Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF8B5CF6,
                              ).withValues(alpha: 0.3),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            // Outer rotating gradient ring
                            Transform.rotate(
                              angle: _rotateController.value * 2 * pi,
                              child: Container(
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: SweepGradient(
                                    colors: [
                                      Color(0xFFEC4899),
                                      Color(0xFFA855F7),
                                      Color(0xFF8B5CF6),
                                      Color(0xFF06B6D4),
                                      Color(0xFFA855F7),
                                      Color(0xFFEC4899),
                                    ],
                                    stops: [0.0, 0.2, 0.4, 0.6, 0.8, 1.0],
                                  ),
                                ),
                              ),
                            ),
                            // Inner circle with gradient
                            Container(
                              width: 50,
                              height: 50,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0xFFEC4899),
                                    Color(0xFF8B5CF6),
                                  ],
                                ),
                              ),
                              child: const Icon(
                                Icons.check_rounded,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 14),

                // Title
                Text(
                  AppLocalizations.of(context).generateResultTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  vm.template != null
                      ? AppLocalizations.of(
                          context,
                        ).generateResultSubtitleTemplate(vm.template!.title)
                      : AppLocalizations.of(context).generateResultSubtitleFree,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 24),

                // Action buttons row
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // Paylaş
                          Builder(
                            builder: (btnContext) {
                              return _buildActionIcon(
                                icon: Icons.ios_share_rounded,
                                label: AppLocalizations.of(
                                  context,
                                ).generateActionShare,
                                onTap: () async {
                                  if (vm.cachedVideoFile == null) return;
                                  final box =
                                      btnContext.findRenderObject()
                                          as RenderBox?;
                                  await Share.shareXFiles(
                                    [
                                      XFile(
                                        vm.cachedVideoFile!.path,
                                        mimeType: 'video/mp4',
                                      ),
                                    ],
                                    text: vm.template != null
                                        ? '${vm.template!.title} - Vidova'
                                        : 'Vidova',
                                    sharePositionOrigin: box != null
                                        ? box.localToGlobal(Offset.zero) &
                                              box.size
                                        : null,
                                  );
                                },
                              );
                            },
                          ),
                          // Divider
                          Container(
                            width: 1,
                            height: 36,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                          // Kaydet
                          _buildActionIcon(
                            icon: vm.isSaving
                                ? Icons.hourglass_top_rounded
                                : Icons.download_rounded,
                            label: vm.isSaving
                                ? AppLocalizations.of(
                                    context,
                                  ).generateActionSaving
                                : AppLocalizations.of(
                                    context,
                                  ).generateActionSave,
                            onTap: vm.isSaving
                                ? () {}
                                : () async {
                                    final ctx = context;
                                    final success = await vm
                                        .saveVideoToGallery();
                                    if (!ctx.mounted) return;
                                    _showSaveResultDialog(ctx, success);
                                  },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showSaveResultDialog(BuildContext context, bool success) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: success
                          ? [const Color(0xFF10B981), const Color(0xFF059669)]
                          : [const Color(0xFFEF4444), const Color(0xFFDC2626)],
                    ),
                  ),
                  child: Icon(
                    success ? Icons.check_rounded : Icons.close_rounded,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  success
                      ? AppLocalizations.of(context).generateSavedTitle
                      : AppLocalizations.of(context).generateSaveFailedTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  success
                      ? AppLocalizations.of(context).generateSavedBody
                      : AppLocalizations.of(context).generateSaveFailedBody,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                if (success) ...[
                  GestureDetector(
                    onTap: () {
                      Navigator.of(ctx).pop();
                      viewModel.saveService.openPhotosApp();
                    },
                    child: Container(
                      width: double.infinity,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF10B981), Color(0xFF059669)],
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: Text(
                          AppLocalizations.of(context).generateOpenPhotos,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                GestureDetector(
                  onTap: () => Navigator.of(ctx).pop(),
                  child: Container(
                    width: double.infinity,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: success
                          ? null
                          : const LinearGradient(
                              colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                            ),
                      color: success
                          ? Colors.white.withValues(alpha: 0.1)
                          : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        AppLocalizations.of(context).commonOk,
                        style: TextStyle(
                          color: success ? Colors.white70 : Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionIcon({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.12),
                width: 1,
              ),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.7),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultBackground(GenerateVideoViewModel vm) {
    if (vm.isResultVideoInitialized && vm.resultVideoController != null) {
      return SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: vm.resultVideoController!.value.size.width,
            height: vm.resultVideoController!.value.size.height,
            child: VideoPlayer(vm.resultVideoController!),
          ),
        ),
      );
    }

    // Fallback: seçilen fotoğraf
    if (vm.selectedImage != null) {
      return SizedBox.expand(
        child: Image.file(vm.selectedImage!, fit: BoxFit.cover),
      );
    }

    return Container(color: Colors.black);
  }
}

class _StepData {
  final String label;
  final IconData icon;
  final bool isDone;

  _StepData(this.label, this.icon, this.isDone);
}
