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
import '../../core/helpers/navigation_helper.dart';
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
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    _pulseController.dispose();
    _rotateController.dispose();
    _successController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<GenerateVideoViewModel>(
        builder: (context, vm, child) {
          // Hata durumunda SnackBar göster
          if (vm.errorMessage != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                final l10n = AppLocalizations.of(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.resolveError(vm.errorMessage)),
                    backgroundColor: const Color(0xFFEF4444),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    action: SnackBarAction(
                      label: l10n.commonOk,
                      textColor: Colors.white,
                      onPressed: () {},
                    ),
                  ),
                );
                vm.clearError();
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
                  Expanded(
                    child: _buildCurrentStep(vm),
                  ),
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
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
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
    final isMultiImage = vm.requiredImageCount == 2;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Template info (sadece template modunda göster)
          if (vm.template != null)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.auto_awesome, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vm.template!.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.generateTemplateSelected,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.tokenYellow.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded, color: AppColors.tokenYellow, size: 14),
                        const SizedBox(width: 2),
                        Text(
                          '${vm.totalTokenCost}',
                          style: const TextStyle(
                            color: AppColors.tokenYellow,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          const Spacer(),

          // Upload area(s)
          if (isMultiImage)
            Row(
              children: [
                Expanded(child: _buildImageSlot(vm, 0)),
                const SizedBox(width: 12),
                Expanded(child: _buildImageSlot(vm, 1)),
              ],
            )
          else
            _buildImageSlot(vm, 0),

          const Spacer(),

          // Buttons - show for the first empty slot
          Builder(builder: (_) {
            final targetIndex = isMultiImage
                ? (vm.selectedImages[0] == null ? 0 : (vm.selectedImages[1] == null ? 1 : 0))
                : 0;
            // Hide buttons if all images are selected
            if (vm.allImagesSelected) return const SizedBox.shrink();
            return Row(
              children: [
                Expanded(
                  child: _buildPickButton(
                    icon: Icons.photo_library_rounded,
                    label: l10n.generateSourceGallery,
                    onTap: () => vm.pickFromGallery(targetIndex),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPickButton(
                    icon: Icons.camera_alt_rounded,
                    label: l10n.generateSourceCamera,
                    onTap: () => vm.pickFromCamera(targetIndex),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildImageSlot(GenerateVideoViewModel vm, int index) {
    final file = vm.selectedImages[index];
    final isMultiImage = vm.requiredImageCount == 2;
    final label = isMultiImage ? 'Photo ${index + 1}' : null;

    if (file != null) {
      // Image selected - show preview with remove button
      return Container(
        height: isMultiImage ? 200 : 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF8B5CF6).withValues(alpha: 0.4),
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: SizedBox.expand(
                child: Image.file(file, fit: BoxFit.cover),
              ),
            ),
            // Remove button
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () => vm.changePhoto(index),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close_rounded, color: Colors.white, size: 18),
                ),
              ),
            ),
            // Label
            if (label != null)
              Positioned(
                bottom: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    label,
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    // Empty slot - show upload placeholder
    return GestureDetector(
      onTap: () => _showPickerForSlot(vm, index),
      child: Container(
        height: isMultiImage ? 200 : 240,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: isMultiImage ? 52 : 72,
              height: isMultiImage ? 52 : 72,
              decoration: BoxDecoration(
                color: const Color(0xFF8B5CF6).withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.add_photo_alternate_rounded,
                color: const Color(0xFF8B5CF6),
                size: isMultiImage ? 26 : 36,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              label ?? AppLocalizations.of(context).generateUploadTitle,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMultiImage ? 15 : 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (!isMultiImage) ...[
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context).generateUploadSubtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.5),
                  fontSize: 14,
                ),
              ),
            ],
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
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 22),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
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
    if (file == null) return const SizedBox.shrink();
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: double.infinity,
            height: 200,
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
              child: const Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 16),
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
              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  // ─── STEP 2: Configure ───

  Widget _buildConfigureStep(GenerateVideoViewModel vm) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Selected photo preview(s)
          SizedBox(
            height: 200,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                if (vm.requiredImageCount == 2)
                  Row(
                    children: [
                      Expanded(
                        child: _buildConfigureImagePreview(vm, 0),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildConfigureImagePreview(vm, 1),
                      ),
                    ],
                  )
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 200,
                      child: Image.file(
                        vm.selectedImage!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                // Change photo button (single image only)
                if (vm.requiredImageCount == 1)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: vm.changePhoto,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.swap_horiz_rounded,
                                color: Colors.white, size: 18),
                            const SizedBox(width: 4),
                            Text(
                              AppLocalizations.of(context).generateChangePhoto,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                // Dynamic token badge
                Positioned(
                  bottom: -14,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A0A0F),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.tokenYellow.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded,
                            color: AppColors.tokenYellow, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          AppLocalizations.of(context).generateTokenCount(vm.totalTokenCost),
                          style: const TextStyle(
                            color: AppColors.tokenYellow,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Accordion options
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 0: Quality
                  _buildAccordion(
                    vm: vm,
                    index: 0,
                    icon: Icons.high_quality_rounded,
                    title: AppLocalizations.of(context).generateSettingQuality,
                    value: vm.selectedQuality,
                    child: Row(
                      children: List.generate(
                        vm.qualities.length,
                        (i) => _buildChip(
                          label: vm.qualities[i],
                          isSelected: vm.selectedQualityIndex == i,
                          onTap: () => vm.selectQuality(i),
                          isLast: i == vm.qualities.length - 1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 1: Duration
                  _buildAccordion(
                    vm: vm,
                    index: 1,
                    icon: Icons.timer_rounded,
                    title: AppLocalizations.of(context).generateSettingDuration,
                    value: AppLocalizations.of(context).generateDurationSeconds(vm.selectedDuration.replaceAll('s', '')),
                    child: Row(
                      children: List.generate(
                        vm.durations.length,
                        (i) => _buildChip(
                          label: AppLocalizations.of(context).generateDurationSeconds(vm.durations[i].replaceAll('s', '')),
                          isSelected: vm.selectedDurationIndex == i,
                          onTap: () => vm.selectDuration(i),
                          isLast: i == vm.durations.length - 1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 2: Aspect Ratio
                  _buildAccordion(
                    vm: vm,
                    index: 2,
                    icon: Icons.aspect_ratio_rounded,
                    title: AppLocalizations.of(context).generateSettingAspectRatio,
                    value: vm.aspectRatios[vm.selectedAspectRatioIndex].name,
                    child: Row(
                      children: List.generate(
                        vm.aspectRatios.length,
                        (i) => _buildChip(
                          label: vm.aspectRatios[i].icon,
                          isSelected: vm.selectedAspectRatioIndex == i,
                          onTap: () => vm.selectAspectRatio(i),
                          isLast: i == vm.aspectRatios.length - 1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Token summary
                  _buildTokenSummary(vm),

                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),

          // Generate button
          GestureDetector(
            onTap: () => vm.startGeneration(context: context),
            child: AnimatedBuilder(
              animation: _shimmerController,
              builder: (context, child) {
                final glowPhase = ((_shimmerController.value * 2) % 1.0);
                final glowOpacity = 0.25 +
                    (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) * 0.3;
                final glowBlur = 16.0 +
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
                          -1.5 + 3.0 * _shimmerController.value, -0.5),
                      end: Alignment(
                          0.5 + 3.0 * _shimmerController.value, 0.5),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFA855F7)
                            .withValues(alpha: glowOpacity),
                        blurRadius: glowBlur,
                        spreadRadius: 1,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.auto_awesome,
                          color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context).generateCreateButton,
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
        ],
      ),
    );
  }

  // ─── Accordion Section ───

  Widget _buildAccordion({
    required GenerateVideoViewModel vm,
    required int index,
    required IconData icon,
    required String title,
    required String value,
    required Widget child,
    Color? valueColor,
  }) {
    final isExpanded = vm.expandedSection == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isExpanded
            ? Colors.white.withValues(alpha: 0.07)
            : Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isExpanded
              ? AppColors.primary.withValues(alpha: 0.3)
              : Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        children: [
          // Header (her zaman görünür)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => vm.toggleSection(index),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(icon,
                      color: isExpanded ? AppColors.primary : Colors.white54,
                      size: 20),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: TextStyle(
                      color: isExpanded ? Colors.white : Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: (valueColor ?? Colors.white)
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: valueColor ?? Colors.white60,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: isExpanded ? AppColors.primary : Colors.white38,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Content (açılır)
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 250),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: child,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Chip builder ───

  Widget _buildChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isLast,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: EdgeInsets.only(right: isLast ? 0 : 8),
          height: 42,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary.withValues(alpha: 0.2)
                : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : Colors.white.withValues(alpha: 0.1),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Center(
            child: Text(
              label,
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
  }

  // ─── Token Summary ───

  Widget _buildTokenSummary(GenerateVideoViewModel vm) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.tokenYellow.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.tokenYellow.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt_rounded,
                  color: AppColors.tokenYellow, size: 16),
              const SizedBox(width: 4),
              Text(
                '${vm.selectedQuality} / ${vm.selectedDuration}',
                style: const TextStyle(
                  color: AppColors.tokenYellow,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Text(
            AppLocalizations.of(context).generateTokenCount(vm.totalTokenCost),
            style: const TextStyle(
              color: AppColors.tokenYellow,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // ─── STEP 3: Generating (Modern) ───

  Widget _buildGeneratingStep(GenerateVideoViewModel vm) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),

          // Animated gradient ring with pulse
          AnimatedBuilder(
            animation: Listenable.merge([_rotateController, _pulseController]),
            builder: (context, child) {
              final pulse = 1.0 + (_pulseController.value * 0.08);
              return Transform.scale(
                scale: pulse,
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Outer rotating gradient ring
                      Transform.rotate(
                        angle: _rotateController.value * 2 * pi,
                        child: Container(
                          width: 160,
                          height: 160,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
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
                      // Inner dark circle (creates the ring effect)
                      Container(
                        width: 140,
                        height: 140,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF0A0A0F),
                        ),
                      ),
                      // Inner gradient circle
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFF8B5CF6).withValues(alpha: 0.25),
                              const Color(0xFFEC4899).withValues(alpha: 0.1),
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
                ? AppLocalizations.of(context).generateProcessingTemplate(vm.template!.title)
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
                      AppLocalizations.of(context).progressPercent((vm.generationProgress * 100).toInt()),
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
                                  begin: Alignment(-1.0 + 2.0 * _shimmerController.value, 0),
                                  end: Alignment(1.0 + 2.0 * _shimmerController.value, 0),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF8B5CF6).withValues(alpha: 0.5),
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

          const Spacer(flex: 3),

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
                Icon(Icons.schedule_rounded, color: Colors.white.withValues(alpha: 0.4), size: 16),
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

          const SizedBox(height: 16),

          // Ana sayfaya dön butonu
          GestureDetector(
            onTap: () {
              NavigationHelper.popUntil((route) => route.isFirst);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.home_rounded, color: Colors.white.withValues(alpha: 0.6), size: 18),
                  const SizedBox(width: 8),
                  Text(
                    AppLocalizations.of(context).generateGoHome,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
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
      _StepData(l10n.generateStepLabelAnalyze, Icons.search_rounded, progress >= 0.2),
      _StepData(l10n.generateStepLabelAiModel, Icons.psychology_rounded, progress >= 0.45),
      _StepData(l10n.generateStepLabelRender, Icons.movie_creation_rounded, progress >= 0.7),
      _StepData(l10n.generateStepLabelFinish, Icons.check_circle_rounded, progress >= 0.95),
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
                color: isActive ? const Color(0xFF8B5CF6) : Colors.white.withValues(alpha: 0.3),
                size: 18,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              step.label,
              style: TextStyle(
                color: isActive ? Colors.white.withValues(alpha: 0.8) : Colors.white.withValues(alpha: 0.3),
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
                    border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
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
                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                    ),
                    child: Icon(
                      vm.isResultMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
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
                              color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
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
                      ? AppLocalizations.of(context).generateResultSubtitleTemplate(vm.template!.title)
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
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
                                label: AppLocalizations.of(context).generateActionShare,
                                onTap: () async {
                                  if (vm.cachedVideoFile == null) return;
                                  final box = btnContext.findRenderObject() as RenderBox?;
                                  await Share.shareXFiles(
                                    [XFile(vm.cachedVideoFile!.path, mimeType: 'video/mp4')],
                                    text: vm.template != null
                                        ? '${vm.template!.title} - Vibe AI'
                                        : 'Vibe AI',
                                    sharePositionOrigin: box != null
                                        ? box.localToGlobal(Offset.zero) & box.size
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
                            label: vm.isSaving ? AppLocalizations.of(context).generateActionSaving : AppLocalizations.of(context).generateActionSave,
                            onTap: vm.isSaving
                                ? () {}
                                : () async {
                                    final ctx = context;
                                    final success = await vm.saveVideoToGallery();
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
                  success ? AppLocalizations.of(context).generateSavedTitle : AppLocalizations.of(context).generateSaveFailedTitle,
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
                      color: success ? Colors.white.withValues(alpha: 0.1) : null,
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
        child: Image.file(
          vm.selectedImage!,
          fit: BoxFit.cover,
        ),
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
