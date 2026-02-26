import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_view.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/mock_data.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/models/category.dart';
import '../../core/models/video_template.dart';
import '../main_tab/main_tab_viewmodel.dart';
import '../new_create_video/new_create_video_viewmodel.dart';
import '../paywall/paywall_view.dart';
import '../token_shop/token_shop_view.dart';
import '../video_detail/video_detail_view.dart';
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
              CustomScrollView(
                slivers: [
                  // Spacer for fixed header
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 70),
                  ),
                  SliverToBoxAdapter(
                    child: Column(
                      children: MockData.getCategories()
                          .map((category) => _buildCategorySection(category, viewModel))
                          .toList(),
                    ),
                  ),
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 100),
                  ),
                ],
              ),
              // Fixed header
              _buildFixedHeader(viewModel),
            ],
          ),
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
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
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
          TokenShopView.show(context);
        } else {
          NavigationHelper.push(const PaywallView());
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

  Widget _buildCategorySection(Category category, HomeViewModel viewModel) {
    // 3 kart sığacak şekilde boyutlar
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 24 - 24) / 3; // padding 12*2, margin 4*6
    final cardHeight = cardWidth * 1.45;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                  // Kategori seçip "Yeni Video Oluştur" tabına geç
                  context.read<NewCreateVideoViewModel>().selectCategory(category.id);
                  context.read<MainTabViewModel>().setCurrentIndex(2);
                },
                child: Row(
                  children: [
                    Text(
                      'Tümünü Gör',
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
              return _buildVideoCard(category.templates[index], viewModel, cardWidth, cardHeight);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildVideoCard(VideoTemplate template, HomeViewModel viewModel, double cardWidth, double cardHeight) {
    final controller = viewModel.getVideoController(template.id);

    return GestureDetector(
      onTap: () {
        NavigationHelper.push(VideoDetailView(template: template))?.then((_) {
          viewModel.refreshTokenCount();
        });
      },
      child: Container(
        width: cardWidth,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            children: [
              // Video
              Container(
                width: cardWidth,
                height: cardHeight,
                color: AppColors.surface,
                child: controller != null && controller.value.isInitialized
                    ? FittedBox(
                        fit: BoxFit.cover,
                        clipBehavior: Clip.hardEdge,
                        child: SizedBox(
                          width: controller.value.size.width,
                          height: controller.value.size.height,
                          child: VideoPlayer(controller),
                        ),
                      )
                    : const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 2,
                        ),
                      ),
              ),


              // Token badge
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.toll,
                        color: AppColors.primary,
                        size: 10,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        template.tokenCost.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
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
                        blurRadius: 4,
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
    );
  }
}
