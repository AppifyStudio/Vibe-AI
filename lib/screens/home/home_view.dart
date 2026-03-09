import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';
import '../../core/base/base_view.dart';
import '../../core/constants/app_colors.dart';
import '../../core/helpers/error_resolver.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/category.dart';
import '../../core/models/video_template.dart';
import '../../l10n/app_localizations.dart';
import '../paywall/paywall_view.dart';
import '../token_shop/token_shop_view.dart';
import '../video_detail/video_detail_view.dart';
import '../settings/settings_view.dart';
import 'category_detail_view.dart';
import 'home_viewmodel.dart';

class HomeView extends BaseView<HomeViewModel> {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends BaseViewState<HomeViewModel, HomeView> {
  @override
  void onInit() {
    viewModel.init();
  }

  @override
  Widget buildView(BuildContext context, HomeViewModel viewModel) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Stack(
        children: [
          // Subtle top gradient glow
          Positioned(
            top: -80,
            left: -40,
            right: -40,
            child: Container(
              height: 260,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.topCenter,
                  radius: 1.2,
                  colors: [
                    const Color(0xFF8B5CF6).withValues(alpha: 0.12),
                    const Color(0xFFEC4899).withValues(alpha: 0.05),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Stack(
              children: [
                // Scrollable content
                viewModel.isLoading
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.only(top: 120),
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        ),
                      )
                    : viewModel.errorMessage != null
                        ? _buildErrorState(viewModel)
                        : CustomScrollView(
                            controller: viewModel.scrollController,
                            slivers: [
                              const SliverToBoxAdapter(
                                child: SizedBox(height: 108),
                              ),
                              SliverToBoxAdapter(
                                child: Column(
                                  children: viewModel.visibleCategories
                                      .map((category) =>
                                          _buildCategorySection(
                                              category, viewModel))
                                      .toList(),
                                ),
                              ),
                              const SliverToBoxAdapter(
                                child: SizedBox(height: 100),
                              ),
                            ],
                          ),
                // Fixed header + category tabs
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildFixedHeader(viewModel),
                    if (!viewModel.isLoading &&
                        viewModel.errorMessage == null)
                      _buildCategoryTabs(viewModel),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(HomeViewModel viewModel) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 120),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              color: Colors.white.withValues(alpha: 0.3),
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)
                  .resolveError(viewModel.errorMessage),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: viewModel.refresh,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppLocalizations.of(context).commonRetry,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Header ───

  Widget _buildFixedHeader(HomeViewModel viewModel) {
    return Container(
      color: const Color(0xFF0A0A0F).withValues(alpha: 0.85),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          // Logo
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Center(
              child: Text(
                'V',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Vibe AI',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          _buildTokenBadge(viewModel.tokenCount),
          const SizedBox(width: 10),
          // Settings button
          GestureDetector(
            onTap: () {
              NavigationHelper.push(const SettingsView());
            },
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.tune_rounded,
                color: Colors.white.withValues(alpha: 0.7),
                size: 18,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTokenBadge(int tokenCount) {
    return GestureDetector(
      onTap: () {
        if (viewModel.isPremium) {
          TokenShopView.show(context)?.then((_) {
            viewModel.refreshTokenCount();
          });
        } else {
          NavigationHelper.push(const PaywallView())?.then((_) {
            viewModel.refreshTokenCount();
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.tokenYellow.withValues(alpha: 0.15),
              AppColors.tokenYellow.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.tokenYellow.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.bolt_rounded,
              color: AppColors.tokenYellow,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              tokenCount.toString(),
              style: const TextStyle(
                color: AppColors.tokenYellow,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Category Tabs ───

  Widget _buildCategoryTabs(HomeViewModel viewModel) {
    return Container(
      color: const Color(0xFF0A0A0F).withValues(alpha: 0.85),
      padding: const EdgeInsets.only(bottom: 8),
      height: 52,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: viewModel.categories.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            final isSelected = viewModel.selectedCategoryId == null;
            return _buildCategoryChip(
              name: AppLocalizations.of(context).homeAllCategory,
              isSelected: isSelected,
              onTap: () => viewModel.selectCategoryAndScroll(null),
            );
          }
          final category = viewModel.categories[index - 1];
          final isSelected =
              viewModel.selectedCategoryId == category.id;
          return _buildCategoryChip(
            name: category.name,
            isSelected: isSelected,
            onTap: () => viewModel.selectCategoryAndScroll(category.id),
          );
        },
      ),
    );
  }

  Widget _buildCategoryChip({
    required String name,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white.withValues(alpha: 0.12)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Colors.white.withValues(alpha: 0.25)
                : Colors.white.withValues(alpha: 0.06),
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.5),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // ─── Category Section ───

  Widget _buildCategorySection(
      Category category, HomeViewModel viewModel) {
    return Column(
      key: viewModel.categoryKeys[category.id],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 3,
                    height: 18,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    category.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -0.3,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  NavigationHelper.push(
                      CategoryDetailView(category: category));
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    AppLocalizations.of(context).homeSeeAll,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        _buildTemplateGrid(category, viewModel),
      ],
    );
  }

  // ─── 2-Column Grid (instead of horizontal scroll) ───

  Widget _buildTemplateGrid(
      Category category, HomeViewModel viewModel) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 20 - 20 - 10) / 2; // 2 columns
    final cardHeight = cardWidth * 1.35;
    final templates = category.templates;
    // Show max 4 in grid, rest via "See All"
    final displayTemplates =
        templates.length > 4 ? templates.sublist(0, 4) : templates;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: displayTemplates.asMap().entries.map((entry) {
          return SizedBox(
            width: cardWidth,
            height: cardHeight,
            child: _buildTemplateCard(
              entry.value,
              viewModel,
              cardWidth,
              cardHeight,
              categoryTemplates: templates,
              templateIndex: entry.key,
            ),
          );
        }).toList(),
      ),
    );
  }

  // ─── Template Card ───

  Widget _buildTemplateCard(
    VideoTemplate template,
    HomeViewModel viewModel,
    double cardWidth,
    double cardHeight, {
    required List<VideoTemplate> categoryTemplates,
    required int templateIndex,
  }) {
    return GestureDetector(
      onTap: () {
        NavigationHelper.push(VideoDetailView(
          templates: categoryTemplates,
          initialIndex: templateIndex,
        ))?.then((_) {
          viewModel.refreshTokenCount();
        });
      },
      child: VisibilityDetector(
        key: Key('video_card_${template.id}'),
        onVisibilityChanged: (info) {
          if (info.visibleFraction > 0.5) {
            viewModel.initVideoForTemplate(template);
          } else if (info.visibleFraction == 0) {
            viewModel.pauseVideo(template.id);
          }
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Stack(
              children: [
                // Thumbnail
                CachedNetworkImage(
                  imageUrl: template.thumbnailUrl,
                  width: cardWidth,
                  height: cardHeight,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: cardWidth,
                    height: cardHeight,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.surface,
                          AppColors.surface.withValues(alpha: 0.5),
                          AppColors.surface,
                        ],
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: cardWidth,
                    height: cardHeight,
                    color: AppColors.surface,
                    child: Icon(
                      Icons.image_not_supported_rounded,
                      color: Colors.white.withValues(alpha: 0.2),
                      size: 24,
                    ),
                  ),
                ),

                // Video player overlay
                if (viewModel.isVideoReady(template.id))
                  Positioned.fill(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: viewModel
                            .getVideoController(template.id)!
                            .value
                            .size
                            .width,
                        height: viewModel
                            .getVideoController(template.id)!
                            .value
                            .size
                            .height,
                        child: VideoPlayer(
                            viewModel.getVideoController(template.id)!),
                      ),
                    ),
                  ),

                // Bottom gradient overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.6),
                          Colors.black.withValues(alpha: 0.9),
                        ],
                        stops: const [0.0, 0.45, 0.75, 1.0],
                      ),
                    ),
                  ),
                ),

                // "NEW" badge
                if (template.marker == 'new')
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFEC4899),
                            Color(0xFF8B5CF6)
                          ],
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        AppLocalizations.of(context).homeNewBadge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),

                // Token cost badge
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: template.isPaid
                        ? const Icon(
                            Icons.lock_rounded,
                            color: Colors.white70,
                            size: 12,
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.bolt_rounded,
                                color: AppColors.tokenYellow,
                                size: 11,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                template.tokenCost.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),

                // Title at bottom
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Text(
                    template.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      shadows: [
                        Shadow(
                          color: Colors.black,
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
