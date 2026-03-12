import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/base/base_view.dart';
import '../../core/services/revenue_cat_service.dart';
import '../home/home_view.dart';
import '../home/home_viewmodel.dart';
import '../history/history_view.dart';
import '../new_create_video/new_create_video_view.dart';
import '../settings/settings_view.dart';
import '../settings/settings_viewmodel.dart';
import 'main_tab_viewmodel.dart';

class MainTabView extends BaseView<MainTabViewModel> {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends BaseViewState<MainTabViewModel, MainTabView>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  final List<Widget> _screens = [
    const HomeView(),
    const HistoryView(),
    const NewCreateVideoView(),
    const SettingsView(),
  ];

  late AnimationController _indicatorController;
  late AnimationController _createButtonController;
  late Animation<double> _indicatorAnimation;
  double _currentSlot = 0;

  int _slotForIndex(int index) {
    if (index == 0) return 0;
    if (index == 1) return 1;
    if (index == 3) return 2;
    return -1;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _indicatorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _indicatorAnimation = Tween<double>(begin: 0, end: 0).animate(
      CurvedAnimation(parent: _indicatorController, curve: Curves.easeOutBack),
    );
    _createButtonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _indicatorController.dispose();
    _createButtonController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshTokenBalance();
    }
  }

  Future<void> _refreshTokenBalance() async {
    await RevenueCatService().refreshBalance();
    if (!mounted) return;
    context.read<HomeViewModel>().notifyListeners();
    context.read<SettingsViewModel>().notifyListeners();
  }

  void _animateToTab(int index) {
    final slot = _slotForIndex(index);
    if (slot >= 0) {
      _indicatorAnimation = Tween<double>(
        begin: _currentSlot,
        end: slot.toDouble(),
      ).animate(
        CurvedAnimation(parent: _indicatorController, curve: Curves.easeOutBack),
      );
      _indicatorController.forward(from: 0).then((_) {
        _currentSlot = slot.toDouble();
      });
    }
  }

  void _animateCreateButton() {
    _createButtonController.forward(from: 0);
  }

  @override
  Widget buildView(BuildContext context, MainTabViewModel viewModel) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: IndexedStack(
        index: viewModel.currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildFloatingTabBar(viewModel),
      extendBody: true,
    );
  }

  Widget _buildFloatingTabBar(MainTabViewModel viewModel) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        bottom: bottomPadding > 0 ? bottomPadding : 16,
      ),
      child: Row(
        children: [
          // Tab bar
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                child: Container(
                  height: 58,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E).withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.08),
                      width: 0.5,
                    ),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final slotWidth = constraints.maxWidth / 3;
                      final currentSlot = _slotForIndex(viewModel.currentIndex);

                      return Stack(
                        children: [
                          // Sliding indicator
                          if (currentSlot >= 0)
                            AnimatedBuilder(
                              animation: _indicatorAnimation,
                              builder: (context, child) {
                                final pos = _indicatorAnimation.value;
                                return Positioned(
                                  left: pos * slotWidth + (slotWidth - 44) / 2,
                                  top: (58 - 44) / 2,
                                  child: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                );
                              },
                            ),
                          // Tab icons
                          Row(
                            children: [
                              _buildTabIcon(
                                icon: Icons.home_rounded,
                                index: 0,
                                viewModel: viewModel,
                              ),
                              _buildTabIcon(
                                icon: Icons.schedule_rounded,
                                index: 1,
                                viewModel: viewModel,
                              ),
                              _buildTabIcon(
                                icon: Icons.settings_rounded,
                                index: 3,
                                viewModel: viewModel,
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Create (+) button
          _buildCreateButton(viewModel),
        ],
      ),
    );
  }

  Widget _buildTabIcon({
    required IconData icon,
    required int index,
    required MainTabViewModel viewModel,
  }) {
    final isSelected = viewModel.currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          _animateToTab(index);
          viewModel.setCurrentIndex(index);
        },
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          height: 58,
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: isSelected ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Transform.scale(
                  scale: 1.0 + value * 0.1,
                  child: Icon(
                    icon,
                    color: Color.lerp(
                      Colors.white.withValues(alpha: 0.35),
                      Colors.white,
                      value,
                    ),
                    size: 23,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCreateButton(MainTabViewModel viewModel) {
    final isSelected = viewModel.currentIndex == 2;

    return GestureDetector(
      onTap: () {
        _animateCreateButton();
        viewModel.setCurrentIndex(2);
      },
      child: AnimatedBuilder(
        animation: _createButtonController,
        builder: (context, child) {
          final rotateValue = _createButtonController.value;
          final scale = 1.0 +
              math.sin(rotateValue * math.pi) * 0.1;
          final rotation = rotateValue * math.pi * 0.5; // 90 degree rotation

          return Transform.scale(
            scale: scale,
            child: Transform.rotate(
              angle: rotation,
              child: Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8B5CF6)
                          .withValues(alpha: isSelected ? 0.5 : 0.3),
                      blurRadius: isSelected ? 16 : 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
