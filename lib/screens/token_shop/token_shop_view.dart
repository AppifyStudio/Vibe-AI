import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../core/constants/app_colors.dart';
import '../../core/helpers/error_resolver.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../l10n/app_localizations.dart';
import '../main_tab/main_tab_view.dart';
import 'token_shop_viewmodel.dart';

class TokenShopView extends StatefulWidget {
  const TokenShopView({super.key});

  /// Full-screen push navigation
  static Future<dynamic>? show(BuildContext context) {
    return NavigationHelper.push(const TokenShopView());
  }

  @override
  State<TokenShopView> createState() => _TokenShopViewState();
}

class _TokenShopViewState extends State<TokenShopView>
    with TickerProviderStateMixin {
  final TokenShopViewModel _vm = TokenShopViewModel();
  late VideoPlayerController _videoController;
  bool _isVideoInitialized = false;
  late final AnimationController _shimmerController;
  late final AnimationController _glowController;
  int _selectedPackageIndex = 1; // Popüler varsayılan
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _vm.loadProducts(); // RC ürünlerini yükle
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _videoController =
        VideoPlayerController.asset('assets/videos/token_shop_bg.mp4')
          ..initialize()
              .then((_) {
                debugPrint(
                  'TokenShop video initialized: ${_videoController.value.size}',
                );
                if (mounted) {
                  setState(() => _isVideoInitialized = true);
                  _videoController.setLooping(true);
                  _videoController.setVolume(1);
                  _videoController.play();
                  _videoController.addListener(() {
                    if (_isVideoInitialized &&
                        !_videoController.value.isPlaying &&
                        !_videoController.value.isBuffering &&
                        _videoController.value.isInitialized) {
                      _videoController.play();
                    }
                  });
                }
              })
              .catchError((e) {
                debugPrint('TokenShop video ERROR: $e');
              });
  }

  @override
  void dispose() {
    _isVideoInitialized = false;
    _shimmerController.stop();
    _glowController.stop();
    _shimmerController.dispose();
    _glowController.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              // Video Background
              if (_isVideoInitialized)
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _videoController.value.size.width,
                      height: _videoController.value.size.height,
                      child: VideoPlayer(_videoController),
                    ),
                  ),
                )
              else
                Container(color: Colors.black),

              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.6),
                      Colors.black.withValues(alpha: 0.9),
                      Colors.black,
                    ],
                    stops: const [0.0, 0.5, 0.65, 0.78, 0.9],
                  ),
                ),
              ),

              // Content
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    // Top bar: mute + close
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Mute/unmute button
                          GestureDetector(
                            onTap: () {
                              setState(() => _isMuted = !_isMuted);
                              _videoController.setVolume(_isMuted ? 0 : 1);
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isMuted
                                    ? Icons.volume_off_rounded
                                    : Icons.volume_up_rounded,
                                color: Colors.white70,
                                size: 20,
                              ),
                            ),
                          ),
                          // Close button
                          GestureDetector(
                            onTap: () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              } else {
                                NavigationHelper.pushAndRemoveUntil(
                                  const MainTabView(),
                                );
                              }
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white70,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Bottom content
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          // Title
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: AppLocalizations.of(
                                    context,
                                  ).tokenShopTitle,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),
                                TextSpan(
                                  text: AppLocalizations.of(
                                    context,
                                  ).tokenShopTitleHighlight,
                                  style: const TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.tokenYellow,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppLocalizations.of(context).tokenShopSubtitle,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.6),
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Current balance badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.tokenYellow.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: AppColors.tokenYellow.withValues(
                                  alpha: 0.2,
                                ),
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
                                const SizedBox(width: 6),
                                Text(
                                  AppLocalizations.of(
                                    context,
                                  ).tokenShopBalance(_vm.tokenCount),
                                  style: const TextStyle(
                                    color: AppColors.tokenYellow,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Package cards
                          ...List.generate(_vm.packages.length, (i) {
                            return Padding(
                              padding: EdgeInsets.only(
                                bottom: i < _vm.packages.length - 1 ? 10 : 0,
                              ),
                              child: _buildPackageCard(i),
                            );
                          }),

                          const SizedBox(height: 14),

                          // Buy button
                          GestureDetector(
                            onTap: _vm.isPurchasing
                                ? null
                                : () async {
                                    final success = await _vm.purchasePackage(
                                      _vm.packages[_selectedPackageIndex],
                                    );
                                    if (!context.mounted) return;
                                    if (success) {
                                      if (Navigator.of(context).canPop()) {
                                        Navigator.of(context).pop();
                                      }
                                    } else if (_vm.errorMessage != null) {
                                      final l10n = AppLocalizations.of(context);
                                      showCupertinoDialog(
                                        context: context,
                                        builder: (ctx) => CupertinoAlertDialog(
                                          title: Text(
                                            l10n.tokenShopPurchaseFailedTitle,
                                          ),
                                          content: Text(
                                            l10n.resolveError(_vm.errorMessage),
                                          ),
                                          actions: [
                                            CupertinoDialogAction(
                                              child: Text(l10n.commonOk),
                                              onPressed: () {
                                                _vm.clearError();
                                                Navigator.of(ctx).pop();
                                              },
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                  },
                            child: AnimatedBuilder(
                              animation: Listenable.merge([
                                _shimmerController,
                                _glowController,
                              ]),
                              builder: (context, child) {
                                final glowOpacity =
                                    0.25 + (_glowController.value * 0.2);
                                final glowBlur =
                                    16.0 + (_glowController.value * 12.0);
                                return Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(28),
                                    gradient: LinearGradient(
                                      colors: const [
                                        Color(0xFFF59E0B),
                                        Color(0xFFEF4444),
                                        Color(0xFFF59E0B),
                                      ],
                                      begin: Alignment(
                                        -1.5 + 3.0 * _shimmerController.value,
                                        -0.5,
                                      ),
                                      end: Alignment(
                                        0.5 + 3.0 * _shimmerController.value,
                                        0.5,
                                      ),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFF59E0B,
                                        ).withValues(alpha: glowOpacity),
                                        blurRadius: glowBlur,
                                        spreadRadius: 1,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Text(
                                      AppLocalizations.of(
                                        context,
                                      ).tokenShopBuyButton(
                                        _vm
                                            .packages[_selectedPackageIndex]
                                            .price,
                                      ),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Info text
                          Text(
                            AppLocalizations.of(
                              context,
                            ).tokenShopOneTimePayment,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.4),
                              fontSize: 12,
                            ),
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPackageCard(int index) {
    final pkg = _vm.packages[index];
    final isSelected = _selectedPackageIndex == index;
    final isPopular = index == 1;

    return GestureDetector(
      onTap: () => setState(() => _selectedPackageIndex = index),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: EdgeInsets.all(isSelected ? 2 : 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF1a1a2e)
                    : Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(isSelected ? 14 : 16),
                border: isSelected
                    ? null
                    : Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                        width: 1,
                      ),
              ),
              child: Row(
                children: [
                  // Radio
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
                            )
                          : null,
                      border: isSelected
                          ? null
                          : Border.all(color: Colors.white30, width: 2),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 14)
                        : null,
                  ),
                  const SizedBox(width: 12),
                  // Token icon
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.tokenYellow.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.bolt_rounded,
                        color: AppColors.tokenYellow,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppLocalizations.of(
                            context,
                          ).tokenShopTokenCount(pkg.tokens),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Price
                  Text(
                    pkg.price,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Popular badge
          if (isPopular)
            Positioned(
              top: -10,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_fire_department_rounded,
                      color: Colors.white,
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      AppLocalizations.of(context).tokenShopPopularBadge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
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
