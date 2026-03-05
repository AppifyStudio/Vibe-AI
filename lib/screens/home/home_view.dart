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
        color: const Color(0xFF0A0A0F),
        child: SafeArea(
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
                            // Boşluk (header + kategori tab'ları için)
                            const SliverToBoxAdapter(
                              child: SizedBox(height: 108),
                            ),
                            // Kategori bölümleri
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
              // Fixed header + kategori tab'ları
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
              AppLocalizations.of(context).resolveError(viewModel.errorMessage),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  AppLocalizations.of(context).commonRetry,
                  style: TextStyle(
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
    return Container(
      color: const Color(0xFF0A0A0F),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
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
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Text(
                  'AI',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          _buildTokenBadge(viewModel.tokenCount),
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withValues(alpha: 0.15),
              Colors.white.withValues(alpha: 0.08),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.bolt,
              color: AppColors.tokenYellow,
              size: 14,
            ),
            const SizedBox(width: 3),
            Text(
              tokenCount.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Kategori Tab'ları ───

  Widget _buildCategoryTabs(HomeViewModel viewModel) {
    return Container(
      color: const Color(0xFF0A0A0F),
      padding: const EdgeInsets.only(bottom: 8),
      height: 54,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: viewModel.categories.length + 1, // +1 "Tümü" için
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
          final isSelected = viewModel.selectedCategoryId == category.id;
          return _buildCategoryPill(
            name: category.name,
            isSelected: isSelected,
            onTap: () => viewModel.selectCategoryAndScroll(category.id),
          );
        },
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
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                )
              : null,
          color: isSelected ? null : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? null
              : Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                  width: 1,
                ),
        ),
        child: Center(
          child: Text(
            name,
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.6),
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // ─── Kategori Bölümü ───

  Widget _buildCategorySection(
      Category category, HomeViewModel viewModel) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 24 - 24) / 3;
    final cardHeight = cardWidth * 1.45;

    return Column(
      key: viewModel.categoryKeys[category.id],
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              GestureDetector(
                onTap: () {
                  NavigationHelper.push(
                      CategoryDetailView(category: category));
                },
                child: Row(
                  children: [
                    Text(
                      AppLocalizations.of(context).homeSeeAll,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.5),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white.withValues(alpha: 0.5),
                      size: 10,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: cardHeight,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: category.templates.length,
            itemBuilder: (context, index) {
              return _buildTemplateCard(
                  category.templates[index], viewModel, cardWidth, cardHeight,
                  categoryTemplates: category.templates, templateIndex: index);
            },
          ),
        ),
      ],
    );
  }

  // ─── Template Kartı (Video + Thumbnail) ───

  Widget _buildTemplateCard(VideoTemplate template,
      HomeViewModel viewModel, double cardWidth, double cardHeight,
      {required List<VideoTemplate> categoryTemplates, required int templateIndex}) {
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
          width: cardWidth,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              children: [
                // Thumbnail (anında yüklenir)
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

                // Video player overlay (yüklenince thumbnail üzerine oturur)
                if (viewModel.isVideoReady(template.id))
                  Positioned.fill(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: viewModel.getVideoController(template.id)!.value.size.width,
                        height: viewModel.getVideoController(template.id)!.value.size.height,
                        child: VideoPlayer(viewModel.getVideoController(template.id)!),
                      ),
                    ),
                  ),

                // Alt gradient overlay (title okunabilirliği)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                          Colors.black.withValues(alpha: 0.9),
                        ],
                        stops: const [0.0, 0.4, 0.75, 1.0],
                      ),
                    ),
                  ),
                ),

                // "YENİ" badge
                if (template.marker == 'new')
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        AppLocalizations.of(context).homeNewBadge,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 7,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),

                // Kilit ikonu (premium template)
                if (template.isPaid)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lock_rounded,
                        color: Colors.white,
                        size: 11,
                      ),
                    ),
                  ),

                // Token badge (premium değilse)
                if (!template.isPaid)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.bolt_rounded,
                            color: AppColors.tokenYellow,
                            size: 9,
                          ),
                          const SizedBox(width: 1),
                          Text(
                            template.tokenCost.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Title at bottom
                Positioned(
                  left: 6,
                  right: 6,
                  bottom: 8,
                  child: Text(
                    template.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      shadows: [
                        Shadow(
                          color: Colors.black,
                          blurRadius: 6,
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
