import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/base/base_view.dart';
import '../home/home_view.dart';
import '../history/history_view.dart';
import '../new_create_video/new_create_video_view.dart';
import '../my_favorites/my_favorites_view.dart';
import '../settings/settings_view.dart';
import 'main_tab_viewmodel.dart';

class MainTabView extends BaseView<MainTabViewModel> {
  const MainTabView({super.key});

  @override
  State<MainTabView> createState() => _MainTabViewState();
}

class _MainTabViewState extends BaseViewState<MainTabViewModel, MainTabView> {
  final List<Widget> _screens = [
    const HomeView(),
    const HistoryView(),
    const NewCreateVideoView(),
    const MyFavoritesView(),
    const SettingsView(),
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
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(
          height: 75,
          decoration: BoxDecoration(
            color: const Color(0xFF0A0A0F).withValues(alpha: 0.3),
            border: Border(
              top: BorderSide(
                color: Colors.white.withValues(alpha: 0.05),
                width: 0.5,
              ),
            ),
          ),
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 16,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.grid_view_rounded,
                index: 0,
                viewModel: viewModel,
              ),
              _buildNavItem(
                icon: Icons.access_time,
                index: 1,
                viewModel: viewModel,
              ),
              _buildCenterButton(viewModel),
              _buildNavItem(
                icon: Icons.favorite_border_rounded,
                index: 3,
                viewModel: viewModel,
              ),
              _buildNavItem(
                icon: Icons.settings_outlined,
                index: 4,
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
    required int index,
    required MainTabViewModel viewModel,
  }) {
    final isSelected = viewModel.currentIndex == index;
    return GestureDetector(
      onTap: () => viewModel.setCurrentIndex(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 44,
        height: 44,
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.4),
          size: 24,
        ),
      ),
    );
  }

  Widget _buildCenterButton(MainTabViewModel viewModel) {
    return GestureDetector(
      onTap: () => viewModel.setCurrentIndex(2),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF8B5CF6),
              Color(0xFFEC4899),
              Color(0xFF06B6D4),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.add,
          color: Colors.white,
          size: 22,
        ),
      ),
    );
  }
}
