import 'package:flutter/material.dart';
import '../../core/base/base_view.dart';
import '../../core/constants/app_colors.dart';
import '../../l10n/app_localizations.dart';
import 'new_create_video_viewmodel.dart';

class NewCreateVideoView extends BaseView<NewCreateVideoViewModel> {
  const NewCreateVideoView({super.key});

  @override
  State<NewCreateVideoView> createState() => _NewCreateVideoViewState();
}

class _NewCreateVideoViewState
    extends BaseViewState<NewCreateVideoViewModel, NewCreateVideoView> {
  final TextEditingController _promptController = TextEditingController();

  @override
  void onDispose() {
    _promptController.dispose();
  }

  @override
  Widget buildView(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    _buildModeToggle(context, viewModel),
                    const SizedBox(height: 24),
                    if (viewModel.selectedMode == 0)
                      _buildImageMode(context, viewModel)
                    else
                      _buildTextMode(context, viewModel),
                    const SizedBox(height: 24),
                    _buildSettingsSection(context, viewModel),
                    const SizedBox(height: 16),
                    _buildTokenSummary(context, viewModel),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildGenerateButton(context, viewModel),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Center(
        child: Text(
          AppLocalizations.of(context).createVideoTitle,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ─── Mode Toggle ───

  Widget _buildModeToggle(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Container(
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Row(
        children: [
          _buildModeTab(
            viewModel: viewModel,
            index: 0,
            icon: Icons.image_rounded,
            label: AppLocalizations.of(context).createVideoModeImage,
          ),
          _buildModeTab(
            viewModel: viewModel,
            index: 1,
            icon: Icons.text_fields_rounded,
            label: AppLocalizations.of(context).createVideoModeText,
          ),
        ],
      ),
    );
  }

  Widget _buildModeTab({
    required NewCreateVideoViewModel viewModel,
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = viewModel.selectedMode == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => viewModel.selectMode(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                  )
                : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: isSelected ? Colors.white : Colors.white38,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white38,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Image Mode ───

  Widget _buildImageMode(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (viewModel.selectedImage != null)
          _buildSelectedImage(context, viewModel)
        else
          _buildImagePickerArea(context, viewModel),
        const SizedBox(height: 20),
        _buildSectionLabel(AppLocalizations.of(context).createVideoPromptOptionalLabel),
        const SizedBox(height: 8),
        _buildPromptInput(
          hint: AppLocalizations.of(context).createVideoPromptOptionalHint,
        ),
      ],
    );
  }

  Widget _buildImagePickerArea(BuildContext context, NewCreateVideoViewModel viewModel) {
    return GestureDetector(
      onTap: () => _showImagePickerSheet(context, viewModel),
      child: Container(
        width: double.infinity,
        height: 180,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_photo_alternate_rounded,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context).createVideoSelectPhoto,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(context).createVideoSelectPhotoSubtitle,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.4),
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedImage(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            width: double.infinity,
            height: 200,
            child: Image.file(
              viewModel.selectedImage!,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 10,
          right: 10,
          child: Row(
            children: [
              _buildImageActionButton(
                icon: Icons.swap_horiz_rounded,
                onTap: () => _showImagePickerSheet(context, viewModel),
              ),
              const SizedBox(width: 8),
              _buildImageActionButton(
                icon: Icons.close_rounded,
                onTap: viewModel.removeImage,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageActionButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.6),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  void _showImagePickerSheet(BuildContext context, NewCreateVideoViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _buildPickOption(
                      icon: Icons.photo_library_rounded,
                      label: AppLocalizations.of(context).createVideoSourceGallery,
                      onTap: () {
                        Navigator.pop(ctx);
                        viewModel.pickFromGallery();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildPickOption(
                      icon: Icons.camera_alt_rounded,
                      label: AppLocalizations.of(context).createVideoSourceCamera,
                      onTap: () {
                        Navigator.pop(ctx);
                        viewModel.pickFromCamera();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPickOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Text Mode ───

  Widget _buildTextMode(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(AppLocalizations.of(context).createVideoPromptLabel),
        const SizedBox(height: 8),
        _buildPromptInput(
          hint: AppLocalizations.of(context).createVideoPromptHint,
          minLines: 5,
        ),
      ],
    );
  }

  // ─── Shared ───

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.7),
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildPromptInput({
    required String hint,
    int minLines = 3,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: TextField(
        controller: _promptController,
        onChanged: viewModel.updatePrompt,
        minLines: minLines,
        maxLines: 6,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          height: 1.5,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.25),
            fontSize: 14,
          ),
          contentPadding: const EdgeInsets.all(16),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // ─── Settings (Accordion) ───

  Widget _buildSettingsSection(BuildContext context, NewCreateVideoViewModel viewModel) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        // 0: Aspect Ratio
        _buildAccordion(
          viewModel: viewModel,
          index: 0,
          icon: Icons.aspect_ratio_rounded,
          title: l10n.createVideoSettingAspectRatio,
          value: viewModel.selectedAspectRatio,
          child: Row(
            children: List.generate(
              viewModel.aspectRatios.length,
              (i) => _buildChip(
                label: viewModel.aspectRatios[i]['icon']!,
                isSelected: viewModel.selectedAspectRatioIndex == i,
                onTap: () => viewModel.selectAspectRatio(i),
                isLast: i == viewModel.aspectRatios.length - 1,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // 1: Quality
        _buildAccordion(
          viewModel: viewModel,
          index: 1,
          icon: Icons.high_quality_rounded,
          title: l10n.createVideoSettingQuality,
          value: viewModel.selectedQuality,
          child: Row(
            children: List.generate(
              viewModel.qualities.length,
              (i) => _buildChip(
                label: viewModel.qualities[i],
                isSelected: viewModel.selectedQualityIndex == i,
                onTap: () => viewModel.selectQuality(i),
                isLast: i == viewModel.qualities.length - 1,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // 2: Duration
        _buildAccordion(
          viewModel: viewModel,
          index: 2,
          icon: Icons.timer_rounded,
          title: l10n.createVideoSettingDuration,
          value: l10n.createVideoDurationSeconds(
              viewModel.selectedDuration.replaceAll('s', '')),
          child: Row(
            children: List.generate(
              viewModel.durations.length,
              (i) => _buildChip(
                label: l10n.createVideoDurationSeconds(
                    viewModel.durations[i].replaceAll('s', '')),
                isSelected: viewModel.selectedDurationIndex == i,
                onTap: () => viewModel.selectDuration(i),
                isLast: i == viewModel.durations.length - 1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAccordion({
    required NewCreateVideoViewModel viewModel,
    required int index,
    required IconData icon,
    required String title,
    required String value,
    required Widget child,
  }) {
    final isExpanded = viewModel.expandedSection == index;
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
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => viewModel.toggleSection(index),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(icon,
                      color:
                          isExpanded ? AppColors.primary : Colors.white54,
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      value,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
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
                      color: isExpanded
                          ? AppColors.primary
                          : Colors.white38,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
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

  Widget _buildTokenSummary(BuildContext context, NewCreateVideoViewModel viewModel) {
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
                '${viewModel.selectedQuality} / ${viewModel.selectedDuration}',
                style: const TextStyle(
                  color: AppColors.tokenYellow,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                AppLocalizations.of(context).createVideoTokenCount(viewModel.totalTokenCost),
                style: const TextStyle(
                  color: AppColors.tokenYellow,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: viewModel.hasEnoughTokens
                      ? AppColors.success.withValues(alpha: 0.15)
                      : AppColors.error.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${viewModel.tokenCount}',
                  style: TextStyle(
                    color: viewModel.hasEnoughTokens
                        ? AppColors.success
                        : AppColors.error,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Generate Button ───

  Widget _buildGenerateButton(BuildContext context, NewCreateVideoViewModel viewModel) {
    final canTap = viewModel.canGenerate;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: GestureDetector(
        onTap: canTap ? () => viewModel.startGeneration(context) : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: canTap
                ? const LinearGradient(
                    colors: [
                      Color(0xFFEC4899),
                      Color(0xFFA855F7),
                      Color(0xFF8B5CF6),
                    ],
                  )
                : null,
            color: canTap ? null : Colors.white.withValues(alpha: 0.08),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.auto_awesome,
                color: canTap ? Colors.white : Colors.white30,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context).createVideoGenerateButton,
                style: TextStyle(
                  color: canTap ? Colors.white : Colors.white30,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
