import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_view.dart';
import '../../l10n/app_localizations.dart';
import 'onboard_viewmodel.dart';

class OnboardView extends BaseView<OnboardViewModel> {
  const OnboardView({super.key});

  @override
  State<OnboardView> createState() => _OnboardViewState();
}

class _OnboardViewState extends BaseViewState<OnboardViewModel, OnboardView> {
  @override
  void onInit() {
    viewModel.init();
  }

  @override
  Widget buildView(BuildContext context, OnboardViewModel viewModel) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Full screen PageView with videos
          PageView.builder(
            controller: viewModel.pageController,
            physics: const NeverScrollableScrollPhysics(),
            onPageChanged: viewModel.setCurrentPage,
            itemCount: viewModel.onboardItems.length,
            itemBuilder: (context, index) {
              final item = viewModel.onboardItems[index];
              return _buildOnboardPage(item, index, viewModel);
            },
          ),
          // Gradient overlay (dışarıda - geçişte titreme olmaz)
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.3),
                    Colors.black.withValues(alpha: 0.8),
                    Colors.black.withValues(alpha: 0.95),
                  ],
                  stops: const [0.0, 0.4, 0.7, 1.0],
                ),
              ),
            ),
          ),
          // Mute button - top right
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 20,
            child: GestureDetector(
              onTap: viewModel.toggleMute,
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
                  viewModel.isMuted
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ),
          // Bottom content overlay
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomContent(viewModel),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardPage(OnboardItem item, int index, OnboardViewModel viewModel) {
    final controller = viewModel.getVideoController(index);

    return Stack(
      fit: StackFit.expand,
      children: [
        // Video background
        if (viewModel.isInitialized && controller != null && controller.value.isInitialized)
          SizedBox.expand(
            child: FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: controller.value.size.width,
                height: controller.value.size.height,
                child: VideoPlayer(controller),
              ),
            ),
          )
        else
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: item.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBottomContent(OnboardViewModel viewModel) {
    final item = viewModel.onboardItems[viewModel.currentPage];

    return Container(
      padding: EdgeInsets.only(
        left: 32,
        right: 32,
        bottom: MediaQuery.of(context).padding.bottom + 40,
        top: 40,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title with gradient text
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: item.gradientColors,
            ).createShader(bounds),
            child: Text(
              _slideTitle(context, item.slide),
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1.15,
                letterSpacing: -0.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          // Description
          Text(
            _slideDescription(context, item.slide),
            style: TextStyle(
              fontSize: 17,
              color: Colors.white.withValues(alpha: 0.8),
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          // Page indicators
          _buildIndicators(viewModel),
          const SizedBox(height: 32),
          // Continue button
          _buildContinueButton(viewModel),
        ],
      ),
    );
  }

  Widget _buildIndicators(OnboardViewModel viewModel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        viewModel.onboardItems.length,
        (index) {
          final isSelected = viewModel.currentPage == index;
          final item = viewModel.onboardItems[viewModel.currentPage];
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isSelected ? 32 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: isSelected
                  ? LinearGradient(colors: item.gradientColors)
                  : null,
              color: isSelected ? null : Colors.white.withValues(alpha: 0.3),
            ),
          );
        },
      ),
    );
  }

  String _slideTitle(BuildContext context, OnboardSlide slide) {
    final l10n = AppLocalizations.of(context);
    switch (slide) {
      case OnboardSlide.babyDance: return l10n.onboardSlide1Title;
      case OnboardSlide.memories: return l10n.onboardSlide2Title;
      case OnboardSlide.miniature: return l10n.onboardSlide3Title;
      case OnboardSlide.ghibli: return l10n.onboardSlide4Title;
    }
  }

  String _slideDescription(BuildContext context, OnboardSlide slide) {
    final l10n = AppLocalizations.of(context);
    switch (slide) {
      case OnboardSlide.babyDance: return l10n.onboardSlide1Description;
      case OnboardSlide.memories: return l10n.onboardSlide2Description;
      case OnboardSlide.miniature: return l10n.onboardSlide3Description;
      case OnboardSlide.ghibli: return l10n.onboardSlide4Description;
    }
  }

  Widget _buildContinueButton(OnboardViewModel viewModel) {
    final item = viewModel.onboardItems[viewModel.currentPage];
    final isLastPage = viewModel.currentPage == viewModel.onboardItems.length - 1;

    return GestureDetector(
      onTap: viewModel.nextPage,
      child: Container(
        width: double.infinity,
        height: 60,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: item.gradientColors,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: item.gradientColors[0].withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isLastPage ? AppLocalizations.of(context).onboardButtonStart : AppLocalizations.of(context).onboardButtonContinue,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isLastPage ? Icons.rocket_launch_rounded : Icons.arrow_forward_rounded,
                color: Colors.white,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
