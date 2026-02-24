import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import '../../core/constants/app_colors.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/video_template.dart';
import '../generate_video/generate_video_view.dart';
import 'video_detail_viewmodel.dart';

class VideoDetailView extends StatefulWidget {
  final VideoTemplate template;

  const VideoDetailView({super.key, required this.template});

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
    viewModel = VideoDetailViewModel(template: widget.template);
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
                // Full screen video background
                GestureDetector(
                  onTap: vm.togglePlayPause,
                  child: _buildVideoBackground(vm),
                ),
                // Gradient overlay for bottom content
                _buildGradientOverlay(),
                // Play/pause indicator
                if (vm.isVideoInitialized && !(vm.videoController?.value.isPlaying ?? false))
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
                // Top buttons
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

  Widget _buildVideoBackground(VideoDetailViewModel vm) {
    if (vm.isVideoInitialized && vm.videoController != null) {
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
    return Container(
      color: Colors.black,
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned.fill(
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
          Row(
            children: [
              // Mute button
              _buildCircleButton(
                icon: vm.isMuted
                    ? Icons.volume_off_rounded
                    : Icons.volume_up_rounded,
                onTap: vm.toggleMute,
              ),
              const SizedBox(width: 12),
              // Favorite button
              _buildCircleButton(
                icon: vm.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                onTap: vm.toggleFavorite,
                iconColor: vm.isFavorite ? const Color(0xFFEF4444) : Colors.white,
              ),
            ],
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome, color: AppColors.primary, size: 14),
                  SizedBox(width: 4),
                  Text(
                    'Şablon',
                    style: TextStyle(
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
              vm.template.title,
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
              'Fotoğrafını bu efektle muhteşem bir AI videoya dönüştür',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.7),
                fontSize: 15,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            // Token cost badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                  const Icon(Icons.bolt_rounded, color: AppColors.tokenYellow, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '${vm.template.tokenCost} jeton',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Create button with smooth animated gradient
            GestureDetector(
              onTap: () {
                if (!vm.hasEnoughTokens) {
                  vm.generateVideo();
                  return;
                }
                vm.videoController?.pause();
                NavigationHelper.push(GenerateVideoView(template: vm.template))?.then((_) {
                  vm.videoController?.play();
                });
              },
              child: AnimatedBuilder(
                animation: _shimmerController,
                builder: (context, child) {
                  final glowPhase = ((_shimmerController.value * 2) % 1.0);
                  final glowOpacity = 0.25 + (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) * 0.3;
                  final glowBlur = 16.0 + (glowPhase < 0.5 ? glowPhase : 1.0 - glowPhase) * 16.0;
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
                        begin: Alignment(-1.5 + 3.0 * _shimmerController.value, -0.5),
                        end: Alignment(0.5 + 3.0 * _shimmerController.value, 0.5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFA855F7).withValues(alpha: glowOpacity),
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
                          : const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Bu Şablonla Oluştur',
                                  style: TextStyle(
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
    );
  }
}
