import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/base/base_view.dart';
import '../home/home_view.dart';
import '../history/history_view.dart';
import '../new_create_video/new_create_video_view.dart';
import 'main_tab_viewmodel.dart';

class MainTabView extends BaseView<MainTabViewModel> {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends BaseViewState<MainTabViewModel, MainTabView> {
  final List<Widget> _screens = [
    const HomeView(),
    const NewCreateVideoView(),
    const HistoryView(),
  ];

  @override
  Widget buildView(BuildContext context, MainTabViewModel viewModel) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: IndexedStack(
        index: viewModel.currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNavBar(viewModel),
      extendBody: true,
    );
  }

  Widget _buildBottomNavBar(MainTabViewModel viewModel) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0F).withValues(alpha: 0.6),
            border: Border(
              top: BorderSide(
                color: Colors.white.withValues(alpha: 0.06),
                width: 0.5,
              ),
            ),
          ),
          padding: const EdgeInsets.only(
            left: 48,
            right: 48,
            bottom: 20,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(
                icon: Icons.explore_outlined,
                activeIcon: Icons.explore_rounded,
                label: 'Explore',
                index: 0,
                viewModel: viewModel,
              ),
              _buildCenterButton(viewModel),
              _buildNavItem(
                icon: Icons.play_circle_outline_rounded,
                activeIcon: Icons.play_circle_rounded,
                label: 'My Videos',
                index: 2,
                viewModel: viewModel,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required MainTabViewModel viewModel,
  }) {
    final isSelected = viewModel.currentIndex == index;
    return GestureDetector(
      onTap: () => viewModel.setCurrentIndex(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 72,
        height: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.35),
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.9)
                    : Colors.white.withValues(alpha: 0.3),
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterButton(MainTabViewModel viewModel) {
    final isSelected = viewModel.currentIndex == 1;
    return GestureDetector(
      onTap: () => viewModel.setCurrentIndex(1),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF8B5CF6),
                  Color(0xFFEC4899),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8B5CF6).withValues(alpha: isSelected ? 0.5 : 0.25),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.add_rounded,
              color: Colors.white,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}
