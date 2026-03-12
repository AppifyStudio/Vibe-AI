import 'dart:ui';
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
  final FocusNode _promptFocusNode = FocusNode();

  @override
  void onDispose() {
    _promptFocusNode.dispose();
    _promptController.dispose();
  }

  @override
  Widget buildView(BuildContext context, NewCreateVideoViewModel viewModel) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Row(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                    ).createShader(bounds),
                    child: Text(
                      AppLocalizations.of(context).createVideoTitle,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Token badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded, color: AppColors.tokenYellow, size: 14),
                        const SizedBox(width: 3),
                        Text(
                          '${viewModel.tokenCount}',
                          style: const TextStyle(
                            color: Colors.white,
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

            const SizedBox(height: 16),

            // Mode toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildModeToggle(context, viewModel),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: viewModel.selectedMode == 0
                    ? _buildImageMode(context, viewModel)
                    : _buildTextMode(context, viewModel),
              ),
            ),

            // Bottom: token info + generate button
            _buildBottomSection(context, viewModel),
          ],
        ),
      ),
    ),
    );
  }

  Widget _buildModeToggle(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Container(
      height: 48,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _buildModeTab(viewModel, 0, Icons.image_rounded,
              AppLocalizations.of(context).createVideoModeImage),
          _buildModeTab(viewModel, 1, Icons.text_fields_rounded,
              AppLocalizations.of(context).createVideoModeText),
        ],
      ),
    );
  }

  Widget _buildModeTab(
      NewCreateVideoViewModel viewModel, int index, IconData icon, String label) {
    final isSelected = viewModel.selectedMode == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => viewModel.selectMode(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)])
                : null,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon,
                    color: isSelected ? Colors.white : Colors.white38,
                    size: 17),
                const SizedBox(width: 6),
                Text(label,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white38,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    )),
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
        // Photo area - hero section
        if (viewModel.selectedImage != null)
          _buildSelectedImage(context, viewModel)
        else
          _buildImagePickerHero(context, viewModel),

        const SizedBox(height: 24),

        // Prompt
        Text(
          AppLocalizations.of(context).createVideoPromptOptionalLabel,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        _buildPromptInput(
          hint: AppLocalizations.of(context).createVideoPromptOptionalHint,
        ),

        const SizedBox(height: 24),

        // Settings circles
        _buildSettingsRow(context, viewModel),
      ],
    );
  }

  Widget _buildImagePickerHero(BuildContext context, NewCreateVideoViewModel viewModel) {
    return GestureDetector(
      onTap: () => _showImagePickerSheet(context, viewModel),
      child: Container(
        width: double.infinity,
        height: 280,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.08),
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Background gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF8B5CF6).withValues(alpha: 0.08),
                      const Color(0xFFEC4899).withValues(alpha: 0.05),
                      const Color(0xFF06B6D4).withValues(alpha: 0.04),
                    ],
                  ),
                ),
              ),
              // Decorative circles
              Positioned(
                top: -30,
                right: -30,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF8B5CF6).withValues(alpha: 0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: -20,
                left: -20,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFEC4899).withValues(alpha: 0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Content
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Upload icon with glow
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8B5CF6).withValues(alpha: 0.25),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add_photo_alternate_rounded,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    AppLocalizations.of(context).createVideoSelectPhoto,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      AppLocalizations.of(context).createVideoSelectPhotoSubtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.4),
                        fontSize: 13,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Gallery & Camera quick buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildQuickPickButton(
                        icon: Icons.photo_library_rounded,
                        label: AppLocalizations.of(context).createVideoSourceGallery,
                        onTap: () => viewModel.pickFromGallery(),
                      ),
                      const SizedBox(width: 12),
                      _buildQuickPickButton(
                        icon: Icons.camera_alt_rounded,
                        label: AppLocalizations.of(context).createVideoSourceCamera,
                        onTap: () => viewModel.pickFromCamera(),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickPickButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.12),
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white70, size: 16),
            const SizedBox(width: 6),
            Text(label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedImage(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 300,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.file(
              viewModel.selectedImage!,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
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
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.4),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.15),
                width: 0.5,
              ),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }

  // ─── Settings Row (Circles) ───

  Widget _buildSettingsRow(BuildContext context, NewCreateVideoViewModel viewModel) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildSettingCircle(
                icon: Icons.aspect_ratio_rounded,
                label: l10n.createVideoSettingAspectRatio,
                value: viewModel.selectedAspectRatio,
                color: const Color(0xFF8B5CF6),
                isExpanded: viewModel.expandedSection == 0,
                onTap: () => viewModel.toggleSection(0),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSettingCircle(
                icon: Icons.high_quality_rounded,
                label: l10n.createVideoSettingQuality,
                value: viewModel.selectedQuality,
                color: const Color(0xFFEC4899),
                isExpanded: viewModel.expandedSection == 1,
                onTap: () => viewModel.toggleSection(1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSettingCircle(
                icon: Icons.timer_rounded,
                label: l10n.createVideoSettingDuration,
                value: l10n.createVideoDurationSeconds(
                    viewModel.selectedDuration.replaceAll('s', '')),
                color: const Color(0xFF06B6D4),
                isExpanded: viewModel.expandedSection == 2,
                onTap: () => viewModel.toggleSection(2),
              ),
            ),
          ],
        ),
        // Expanded options
        AnimatedCrossFade(
          duration: const Duration(milliseconds: 250),
          crossFadeState: viewModel.expandedSection >= 0
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild: const SizedBox.shrink(),
          secondChild: _buildExpandedOptions(context, viewModel),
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
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isExpanded
              ? color.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isExpanded
                ? color.withValues(alpha: 0.4)
                : Colors.white.withValues(alpha: 0.06),
            width: isExpanded ? 1.5 : 0.5,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.35),
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedOptions(BuildContext context, NewCreateVideoViewModel viewModel) {
    final l10n = AppLocalizations.of(context);
    final section = viewModel.expandedSection;

    List<String> options;
    int selectedIndex;
    void Function(int) onSelect;

    if (section == 0) {
      options = viewModel.aspectRatios.map((e) => e['icon']!).toList();
      selectedIndex = viewModel.selectedAspectRatioIndex;
      onSelect = viewModel.selectAspectRatio;
    } else if (section == 1) {
      options = viewModel.qualities;
      selectedIndex = viewModel.selectedQualityIndex;
      onSelect = viewModel.selectQuality;
    } else {
      options = viewModel.durations.map((d) =>
          l10n.createVideoDurationSeconds(d.replaceAll('s', ''))).toList();
      selectedIndex = viewModel.selectedDurationIndex;
      onSelect = viewModel.selectDuration;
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

  // ─── Text Mode ───

  Widget _buildTextMode(BuildContext context, NewCreateVideoViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context).createVideoPromptLabel,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        _buildPromptInput(
          hint: AppLocalizations.of(context).createVideoPromptHint,
          minLines: 5,
        ),
        const SizedBox(height: 24),
        _buildSettingsRow(context, viewModel),
      ],
    );
  }

  Widget _buildPromptInput({required String hint, int minLines = 3}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: TextField(
        controller: _promptController,
        focusNode: _promptFocusNode,
        onChanged: viewModel.updatePrompt,
        minLines: minLines,
        maxLines: 6,
        style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.5),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.white.withValues(alpha: 0.2),
            fontSize: 14,
          ),
          contentPadding: const EdgeInsets.all(18),
          border: InputBorder.none,
        ),
      ),
    );
  }

  void _showImagePickerSheet(BuildContext context, NewCreateVideoViewModel viewModel) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1A1A2E),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _buildPickOption(
                        icon: Icons.photo_library_rounded,
                        label: AppLocalizations.of(context).createVideoSourceGallery,
                        color: const Color(0xFF8B5CF6),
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
                        color: const Color(0xFFEC4899),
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
      ),
    );
  }

  Widget _buildPickOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: color.withValues(alpha: 0.2), width: 0.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(label,
                style: const TextStyle(
                    color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  // ─── Bottom Section ───

  Widget _buildBottomSection(BuildContext context, NewCreateVideoViewModel viewModel) {
    final canTap = viewModel.canGenerate;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.05),
            width: 0.5,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Token cost row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.bolt_rounded, color: AppColors.tokenYellow, size: 14),
              const SizedBox(width: 4),
              Text(
                l10n.createVideoTokenCount(viewModel.totalTokenCost),
                style: const TextStyle(
                  color: AppColors.tokenYellow,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Text('·',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.3), fontSize: 14)),
              const SizedBox(width: 8),
              Text(
                '${viewModel.selectedQuality} / ${viewModel.selectedDuration}',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Generate button
          GestureDetector(
            onTap: canTap ? () async {
              _promptFocusNode.unfocus();
              await viewModel.startGeneration(context);
              // Geri dönüldüğünde keyboard'u tekrar kapat
              _promptFocusNode.unfocus();
            } : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: canTap
                    ? const LinearGradient(colors: [
                        Color(0xFFEC4899),
                        Color(0xFFA855F7),
                        Color(0xFF8B5CF6),
                      ])
                    : null,
                color: canTap ? null : Colors.white.withValues(alpha: 0.06),
                boxShadow: canTap
                    ? [
                        BoxShadow(
                          color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.auto_awesome,
                      color: canTap ? Colors.white : Colors.white24, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    l10n.createVideoGenerateButton,
                    style: TextStyle(
                      color: canTap ? Colors.white : Colors.white24,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
