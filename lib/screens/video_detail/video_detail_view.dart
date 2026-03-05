import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../l10n/app_localizations.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/video_template.dart';
import '../generate_video/generate_video_view.dart';
import 'video_detail_viewmodel.dart';

class VideoDetailView extends StatefulWidget {
  final List<VideoTemplate> templates;
  final int initialIndex;

  const VideoDetailView({
    super.key,
    required this.templates,
    required this.initialIndex,
  });

  @override
  State<VideoDetailView> createState() => _VideoDetailViewState();
}

class _VideoDetailViewState extends State<VideoDetailView>
    with SingleTickerProviderStateMixin {
  late VideoDetailViewModel viewModel;
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();
    viewModel = VideoDetailViewModel(
      templates: widget.templates,
      initialIndex: widget.initialIndex,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      viewModel.initVideo();
    });
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<VideoDetailViewModel>(
        builder: (context, vm, child) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Stack(
              fit: StackFit.expand,
              children: [
                // Swipeable pages
                PageView.builder(
                  controller: vm.pageController,
                  itemCount: vm.totalCount,
                  onPageChanged: vm.onPageChanged,
                  itemBuilder: (context, index) {
                    final template = vm.templates[index];
                    final isCurrentPage = index == vm.currentIndex;
                    return GestureDetector(
                      onTap: vm.togglePlayPause,
                      child: _buildVideoPage(vm, template, isCurrentPage),
                    );
                  },
                ),
                // Gradient overlay
                _buildGradientOverlay(),
                // Play/pause indicator
                if (vm.isVideoInitialized &&
                    !(vm.videoController?.value.isPlaying ?? false))
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 44,
                      ),
                    ),
                  ),
                // Top buttons + page indicator
                _buildTopButtons(vm),
                // Bottom content
                _buildBottomContent(vm),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildVideoPage(
      VideoDetailViewModel vm, VideoTemplate template, bool isCurrentPage) {
    // Sadece aktif sayfa için video göster
    if (isCurrentPage && vm.isVideoInitialized && vm.videoController != null) {
      return SizedBox.expand(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: vm.videoController!.value.size.width,
            height: vm.videoController!.value.size.height,
            child: VideoPlayer(vm.videoController!),
          ),
        ),
      );
    }
    // Thumbnail placeholder
    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(
          imageUrl: template.thumbnailUrl,
          fit: BoxFit.cover,
          errorWidget: (context, url, error) =>
              Container(color: Colors.black),
        ),
        if (isCurrentPage)
          const Center(
            child: CircularProgressIndicator(
              color: AppColors.primary,
            ),
          ),
      ],
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned.fill(
      child: IgnorePointer(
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
                Colors.black,
              ],
              stops: const [0.0, 0.15, 0.4, 0.65, 0.8, 1.0],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopButtons(VideoDetailViewModel vm) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 12,
      left: 16,
      right: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          _buildCircleButton(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: () {
              vm.videoController?.pause();
              NavigationHelper.pop();
            },
          ),
          // Page indicator
          if (vm.totalCount > 1)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.15),
                  width: 1,
                ),
              ),
              child: Text(
                '${vm.currentIndex + 1} / ${vm.totalCount}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          // Mute button
          _buildCircleButton(
            icon: vm.isMuted
                ? Icons.volume_off_rounded
                : Icons.volume_up_rounded,
            onTap: vm.toggleMute,
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.4),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Icon(
          icon,
          color: iconColor,
          size: 22,
        ),
      ),
    );
  }

  Widget _buildBottomContent(VideoDetailViewModel vm) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: IgnorePointer(
        ignoring: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: MediaQuery.of(context).padding.bottom + 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Template badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.auto_awesome,
                        color: AppColors.primary, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context).videoDetailTemplateBadge,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // Title
              Text(
                vm.currentTemplate.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              // Description
              Text(
                AppLocalizations.of(context).videoDetailDescription,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              // Token cost badge + swipe hint
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.bolt_rounded,
                            color: AppColors.tokenYellow, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          AppLocalizations.of(context).videoDetailTokenCost(vm.currentTemplate.tokenCost),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (vm.totalCount > 1) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.swipe_rounded,
                              color: Colors.white.withValues(alpha: 0.5),
                              size: 14),
                          const SizedBox(width: 4),
                          Text(
                            AppLocalizations.of(context).videoDetailSwipeHint,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 20),
              // Create button
              GestureDetector(
                onTap: () {
                  if (!vm.hasEnoughTokens) {
                    vm.generateVideo();
                    return;
                  }
                  vm.videoController?.pause();
                  NavigationHelper.push(
                          GenerateVideoView(template: vm.currentTemplate))
                      ?.then((_) {
                    vm.videoController?.play();
                  });
                },
                child: AnimatedBuilder(
                  animation: _shimmerController,
                  builder: (context, child) {
                    final glowPhase =
                        ((_shimmerController.value * 2) % 1.0);
                    final glowOpacity = 0.25 +
                        (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) *
                            0.3;
                    final glowBlur = 16.0 +
                        (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) *
                            16.0;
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
                              -0.5),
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
                      child: Center(
                        child: vm.isGenerating
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.auto_awesome,
                                      color: Colors.white, size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    AppLocalizations.of(context).videoDetailCreateButton,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
