import 'dart:ui';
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
      backgroundColor: AppColors.background,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0D0D1A),
              Color(0xFF0A0A0F),
              Color(0xFF0A0A0F),
            ],
            stops: [0.0, 0.3, 1.0],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Subtle top ambient glow
              Positioned(
                top: -60,
                left: -40,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF8B5CF6).withValues(alpha: 0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: -40,
                right: -60,
                child: Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFEC4899).withValues(alpha: 0.06),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Scrollable content
              viewModel.isLoading
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 120),
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2.5,
                        ),
                      ),
                    )
                  : viewModel.errorMessage != null
                      ? _buildErrorState(viewModel)
                      : CustomScrollView(
                          controller: viewModel.scrollController,
                          physics: const BouncingScrollPhysics(),
                          slivers: [
                            // Space for fixed header + tabs
                            const SliverToBoxAdapter(
                              child: SizedBox(height: 112),
                            ),
                            // Category sections
                            SliverToBoxAdapter(
                              child: Column(
                                children: viewModel.visibleCategories
                                    .asMap()
                                    .entries
                                    .map((entry) => _buildCategorySection(
                                        entry.value, viewModel,
                                        isFirst: entry.key == 0))
                                    .toList(),
                              ),
                            ),
                            const SliverToBoxAdapter(
                              child: SizedBox(height: 100),
                            ),
                          ],
                        ),
              // Fixed header + category tabs with blur
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildFixedHeader(viewModel),
                  if (!viewModel.isLoading && viewModel.errorMessage == null)
                    _buildCategoryTabs(viewModel),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(HomeViewModel viewModel) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 120, left: 40, right: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.cloud_off_rounded,
                color: Colors.white.withValues(alpha: 0.3),
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).resolveError(viewModel.errorMessage),
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: viewModel.refresh,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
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

  Widget _buildFixedHeader(HomeViewModel viewModel) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0F).withValues(alpha: 0.85),
            border: Border(
              bottom: BorderSide(
                color: Colors.white.withValues(alpha: 0.04),
                width: 0.5,
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                    ).createShader(bounds),
                    child: const Text(
                      'Vibe',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                      ),
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Text(
                      'AI',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              _buildTokenBadge(viewModel.tokenCount),
            ],
          ),
        ),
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.1),
              Colors.white.withValues(alpha: 0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.12),
            width: 0.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: const Icon(
                Icons.bolt_rounded,
                color: Colors.white,
                size: 12,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              tokenCount.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Category Tabs ───

  Widget _buildCategoryTabs(HomeViewModel viewModel) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          color: const Color(0xFF0A0A0F).withValues(alpha: 0.7),
          padding: const EdgeInsets.only(bottom: 8),
          height: 52,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            itemCount: viewModel.categories.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                final isSelected = viewModel.selectedCategoryId == null;
                return _buildCategoryPill(
                  name: AppLocalizations.of(context).homeAllCategory,
                  isSelected: isSelected,
                  onTap: () => viewModel.selectCategoryAndScroll(null),
                );
              }
              final category = viewModel.categories[index - 1];
              final isSelected =
                  viewModel.selectedCategoryId == category.id;
              return _buildCategoryPill(
                name: category.name,
                isSelected: isSelected,
                onTap: () => viewModel.selectCategoryAndScroll(category.id),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryPill({
    required String name,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                )
              : null,
          color: isSelected ? null : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(22),
          border: isSelected
              ? null
              : Border.all(
                  color: Colors.white.withValues(alpha: 0.08),
                  width: 0.5,
                ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF8B5CF6).withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.55),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }

  // ─── Category Section ───

  Widget _buildCategorySection(
      Category category, HomeViewModel viewModel,
      {bool isFirst = false}) {
    final screenWidth = MediaQuery.of(context).size.width;

    // First category gets featured 2-column layout
    if (isFirst && category.templates.length >= 2) {
      return _buildFeaturedSection(category, viewModel, screenWidth);
    }

    final cardWidth = (screenWidth - 48) / 2.5;
    final cardHeight = cardWidth * 1.55;

    return Column(
      key: viewModel.categoryKeys[category.id],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(category),
        SizedBox(
          height: cardHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: category.templates.length,
            itemBuilder: (context, index) {
              return _buildTemplateCard(
                category.templates[index],
                viewModel,
                cardWidth,
                cardHeight,
                categoryTemplates: category.templates,
                templateIndex: index,
              );
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildFeaturedSection(
      Category category, HomeViewModel viewModel, double screenWidth) {
    final featuredWidth = (screenWidth - 48) / 2;
    final featuredHeight = featuredWidth * 1.5;

    return Column(
      key: viewModel.categoryKeys[category.id],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(category),
        // Featured row - 2 large cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: _buildTemplateCard(
                  category.templates[0],
                  viewModel,
                  featuredWidth,
                  featuredHeight,
                  categoryTemplates: category.templates,
                  templateIndex: 0,
                  isFeatured: true,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildTemplateCard(
                  category.templates.length > 1
                      ? category.templates[1]
                      : category.templates[0],
                  viewModel,
                  featuredWidth,
                  featuredHeight,
                  categoryTemplates: category.templates,
                  templateIndex: category.templates.length > 1 ? 1 : 0,
                  isFeatured: true,
                ),
              ),
            ],
          ),
        ),
        // Remaining templates in horizontal scroll
        if (category.templates.length > 2) ...[
          const SizedBox(height: 10),
          SizedBox(
            height: (screenWidth - 48) / 2.5 * 1.55,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: category.templates.length - 2,
              itemBuilder: (context, index) {
                final cardWidth = (screenWidth - 48) / 2.5;
                final cardHeight = cardWidth * 1.55;
                return _buildTemplateCard(
                  category.templates[index + 2],
                  viewModel,
                  cardWidth,
                  cardHeight,
                  categoryTemplates: category.templates,
                  templateIndex: index + 2,
                );
              },
            ),
          ),
        ],
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildSectionHeader(Category category) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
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
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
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
                  letterSpacing: 0.3,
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
                  horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.08),
                  width: 0.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppLocalizations.of(context).homeSeeAll,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.white.withValues(alpha: 0.4),
                    size: 10,
                  ),
                ],
              ),
            ),
          ),
        ],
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
    bool isFeatured = false,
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
          width: isFeatured ? null : cardWidth,
          height: isFeatured ? cardHeight : null,
          margin: isFeatured
              ? EdgeInsets.zero
              : const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Stack(
              children: [
                // Thumbnail
                CachedNetworkImage(
                  imageUrl: template.thumbnailUrl,
                  width: isFeatured ? double.infinity : cardWidth,
                  height: isFeatured ? cardHeight : cardHeight,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: isFeatured ? double.infinity : cardWidth,
                    height: cardHeight,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF1A1A2E),
                          const Color(0xFF16162A),
                          const Color(0xFF1A1A2E),
                        ],
                      ),
                    ),
                    child: Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white.withValues(alpha: 0.15),
                          strokeWidth: 1.5,
                        ),
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: isFeatured ? double.infinity : cardWidth,
                    height: cardHeight,
                    color: AppColors.surface,
                    child: Icon(
                      Icons.image_not_supported_rounded,
                      color: Colors.white.withValues(alpha: 0.15),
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
                          Colors.black.withValues(alpha: 0.5),
                          Colors.black.withValues(alpha: 0.85),
                        ],
                        stops: const [0.0, 0.35, 0.7, 1.0],
                      ),
                    ),
                  ),
                ),

                // Subtle top vignette
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [
                          Colors.black.withValues(alpha: 0.2),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                // NEW badge
                if (template.marker == 'new')
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                        ),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFEC4899).withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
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

                // Token badge
                Positioned(
                    top: 8,
                    right: 8,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.12),
                              width: 0.5,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.bolt_rounded,
                                color: AppColors.tokenYellow,
                                size: 10,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                template.tokenCost.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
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
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isFeatured ? 13 : 11,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      shadows: const [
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
