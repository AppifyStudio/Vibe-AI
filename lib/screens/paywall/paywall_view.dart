import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import '../../core/base/base_view.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../l10n/app_localizations.dart';
import '../main_tab/main_tab_view.dart';
import 'paywall_viewmodel.dart';

class PaywallView extends BaseView<PaywallViewModel> {
  final bool showCloseButton;

  const PaywallView({super.key, this.showCloseButton = true});

  @override
  State<PaywallView> createState() => _PaywallViewState();
}

class _PaywallViewState extends BaseViewState<PaywallViewModel, PaywallView>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late VideoPlayerController _videoController;
  bool _isVideoInitialized = false;
  late final AnimationController _shimmerController;
  late final AnimationController _glowController;
  bool _isMuted = false;
  bool _isForeground = true;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _isForeground = state == AppLifecycleState.resumed;
    if (!_isVideoInitialized) return;
    if (_isForeground) {
      _videoController.play();
    } else {
      // Uygulama arka plana geçince videoyu (ve sesini) durdur
      _videoController.pause();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    )..repeat();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void onInit() {
    viewModel.loadOfferings();
    _videoController =
        VideoPlayerController.asset('assets/videos/paywall_bg.mp4')
          ..initialize().then((_) {
            setState(() {
              _isVideoInitialized = true;
            });
            _videoController.setLooping(true);
            _videoController.setVolume(1);
            _videoController.play();
            _videoController.addListener(() {
              if (_isForeground &&
                  _isVideoInitialized &&
                  !_videoController.value.isPlaying &&
                  !_videoController.value.isBuffering &&
                  _videoController.value.isInitialized) {
                _videoController.play();
              }
            });
          });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _isVideoInitialized = false;
    _shimmerController.stop();
    _glowController.stop();
    _shimmerController.dispose();
    _glowController.dispose();
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget buildView(BuildContext context, PaywallViewModel viewModel) {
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

          // Gradient overlay - starts later to show more video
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
                      if (widget.showCloseButton)
                        GestureDetector(
                          onTap: () {
                            NavigationHelper.pushAndRemoveUntil(
                              const MainTabView(),
                            );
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
                        )
                      else
                        const SizedBox(width: 36),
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
                              text: AppLocalizations.of(context).paywallTitle,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                            TextSpan(
                              text: AppLocalizations.of(
                                context,
                              ).paywallTitleHighlight,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFE879F9),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppLocalizations.of(context).paywallSubtitle,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Features - 2x2 Grid
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildFeatureChip(
                            AppLocalizations.of(
                              context,
                            ).paywallFeatureTemplates,
                          ),
                          const SizedBox(width: 8),
                          _buildFeatureChip(
                            AppLocalizations.of(context).paywallFeatureTrends,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildFeatureChip(
                            AppLocalizations.of(
                              context,
                            ).paywallFeatureProcessing,
                          ),
                          const SizedBox(width: 8),
                          _buildFeatureChip(
                            AppLocalizations.of(
                              context,
                            ).paywallFeatureTokens(viewModel.currentTokens),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // Plans
                      _buildPlanCard(context, viewModel, 0),
                      const SizedBox(height: 10),
                      _buildPlanCard(context, viewModel, 1),
                      const SizedBox(height: 10),
                      _buildPlanCard(context, viewModel, 2),

                      const SizedBox(height: 14),

                      // Continue button with smooth animated gradient
                      GestureDetector(
                        onTap: viewModel.isPurchasing
                            ? null
                            : () async {
                                final success = await viewModel.subscribe();
                                if (!context.mounted) return;
                                if (success) {
                                  if (Navigator.of(context).canPop()) {
                                    Navigator.of(context).pop();
                                  } else {
                                    NavigationHelper.pushAndRemoveUntil(
                                      const MainTabView(),
                                    );
                                  }
                                } else if (!viewModel.hasRCPackages) {
                                  showCupertinoDialog(
                                    context: context,
                                    builder: (ctx) => CupertinoAlertDialog(
                                      title: Text(
                                        AppLocalizations.of(
                                          context,
                                        ).paywallPurchaseUnavailableTitle,
                                      ),
                                      content: Text(
                                        AppLocalizations.of(
                                          context,
                                        ).paywallPurchaseUnavailableBody,
                                      ),
                                      actions: [
                                        CupertinoDialogAction(
                                          child: Text(
                                            AppLocalizations.of(
                                              context,
                                            ).commonOk,
                                          ),
                                          onPressed: () =>
                                              Navigator.of(ctx).pop(),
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
                              padding: const EdgeInsets.symmetric(vertical: 12),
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
                                      0xFFA855F7,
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
                                  ).paywallContinueButton,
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

                      const SizedBox(height: 7),

                      Text(
                        AppLocalizations.of(context).paywallRenewalDisclosure,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.48),
                          fontSize: 10,
                          height: 1.25,
                        ),
                      ),

                      const SizedBox(height: 7),

                      // Links
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () => launchUrl(
                                Uri.parse(
                                  'https://cdn.appifystudio.net/files/Vidova/Vidova-AI-Video-Generator-terms-v3.html',
                                ),
                                mode: LaunchMode.inAppBrowserView,
                              ),
                              child: Text(
                                AppLocalizations.of(context).paywallTermsOfUse,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Text(
                              '  |  ',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => launchUrl(
                                Uri.parse(
                                  'https://cdn.appifystudio.net/files/Vidova/Vidova-AI-Video-Generator-privacy-v3.html',
                                ),
                                mode: LaunchMode.inAppBrowserView,
                              ),
                              child: Text(
                                AppLocalizations.of(
                                  context,
                                ).paywallPrivacyPolicy,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            Text(
                              '  |  ',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.3),
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                final l10n = AppLocalizations.of(context);
                                final success = await viewModel
                                    .restorePurchases();
                                if (!context.mounted) return;
                                if (success) {
                                  // Başarılı restore - dialog göster ve paywall kapat
                                  await showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (ctx) => Dialog(
                                      backgroundColor: const Color(0xFF1A1A2E),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(24),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 52,
                                              height: 52,
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Color(0xFF10B981),
                                                    Color(0xFF059669),
                                                  ],
                                                ),
                                              ),
                                              child: const Icon(
                                                Icons.check_rounded,
                                                color: Colors.white,
                                                size: 28,
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              l10n.paywallRestoreSuccess,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            const SizedBox(height: 20),
                                            GestureDetector(
                                              onTap: () => Navigator.pop(ctx),
                                              child: Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 12,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withValues(alpha: 0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: const Text(
                                                  'OK',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                  if (!context.mounted) return;
                                  // Dialog kapandıktan sonra paywall'ı kapat
                                  if (Navigator.of(context).canPop()) {
                                    Navigator.of(context).pop();
                                  } else {
                                    NavigationHelper.pushAndRemoveUntil(
                                      const MainTabView(),
                                    );
                                  }
                                } else {
                                  // Başarısız restore - sadece dialog göster
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (ctx) => Dialog(
                                      backgroundColor: const Color(0xFF1A1A2E),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(24),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 52,
                                              height: 52,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.white.withValues(
                                                  alpha: 0.1,
                                                ),
                                              ),
                                              child: Icon(
                                                Icons.info_outline_rounded,
                                                color: Colors.white.withValues(
                                                  alpha: 0.6,
                                                ),
                                                size: 28,
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            Text(
                                              l10n.paywallRestoreNotFound,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                            const SizedBox(height: 20),
                                            GestureDetector(
                                              onTap: () => Navigator.pop(ctx),
                                              child: Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 12,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withValues(alpha: 0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: const Text(
                                                  'OK',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Text(
                                AppLocalizations.of(
                                  context,
                                ).paywallRestorePurchases,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.5),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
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
  }

  Widget _buildFeatureChip(String text) {
    return Container(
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
          const Icon(Icons.check_circle, color: Color(0xFFE879F9), size: 14),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard(
    BuildContext context,
    PaywallViewModel viewModel,
    int index,
  ) {
    final l10n = AppLocalizations.of(context);
    final plan = viewModel.fallbackPlans[index];
    final isSelected = viewModel.selectedPlanIndex == index;
    // RC'den gerçek fiyat varsa onu kullan
    final displayPrice = viewModel.getPackagePrice(index);
    String title;
    String subtitle;
    switch (index) {
      case 0:
        title = l10n.paywallPlanWeeklyTitle;
        subtitle = l10n.paywallPlanWeeklySubtitle;
        break;
      case 1:
        title = l10n.paywallPlanMonthlyTitle;
        subtitle = l10n.paywallPlanMonthlySubtitle;
        break;
      default:
        title = l10n.paywallPlanYearlyTitle;
        subtitle = l10n.paywallPlanYearlySubtitle;
    }

    return GestureDetector(
      onTap: () => viewModel.selectPlan(index),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Gradient border container for selected state
          Container(
            padding: EdgeInsets.all(isSelected ? 2 : 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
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
                  // Radio button with gradient
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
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
                  // Plan info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.45),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Price
                  Text(
                    displayPrice,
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
          // Best Offer badge
          if (plan.isBestOffer)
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
                    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.star, color: Colors.white, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      l10n.paywallBestOffer,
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
          // Popular badge
          if (plan.isPopular)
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
                    colors: [Color(0xFF3B82F6), Color(0xFF06B6D4)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.local_fire_department,
                      color: Colors.white,
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.paywallPopular,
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
