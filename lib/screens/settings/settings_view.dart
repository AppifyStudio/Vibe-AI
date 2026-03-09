import 'package:flutter/material.dart';
import '../../core/base/base_view.dart';
import '../../core/constants/app_colors.dart';
import '../../l10n/app_localizations.dart';
import 'settings_viewmodel.dart';

class SettingsView extends BaseView<SettingsViewModel> {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends BaseViewState<SettingsViewModel, SettingsView> {
  @override
  Widget buildView(BuildContext context, SettingsViewModel viewModel) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Container(
        color: const Color(0xFF0A0A0F),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                if (!viewModel.isPremium) ...[
                  _buildPremiumBanner(context, viewModel),
                  const SizedBox(height: 24),
                ],
                _buildSettingsSection(context, viewModel),
                const SizedBox(height: 24),
                _buildLegalSection(context, viewModel),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canPop = Navigator.of(context).canPop();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          if (canPop)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white, size: 20),
            )
          else
            const SizedBox(width: 16),
          Text(
            l10n.settingsTitle,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumBanner(BuildContext context, SettingsViewModel viewModel) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: viewModel.openPaywall,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20),
        padding: const EdgeInsets.all(16),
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
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.workspace_premium,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.settingsUpgradeToPremium,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.settingsUpgradeSubtitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white70,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context, SettingsViewModel viewModel) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.settingsSectionGeneral,
              style: const TextStyle(
                color: AppColors.greyLight,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _buildSettingItem(
            icon: Icons.restore,
            title: l10n.settingsRestorePurchases,
            onTap: () async {
              final success = await viewModel.restorePurchases();
              if (!context.mounted) return;
              final message = success
                  ? AppLocalizations.of(context).paywallRestoreSuccess
                  : AppLocalizations.of(context).paywallRestoreNotFound;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            },
          ),
          _buildSettingItem(
            icon: Icons.star_rate_rounded,
            title: l10n.settingsRateApp,
            onTap: viewModel.rateApp,
          ),
          _buildSettingItem(
            icon: Icons.share_rounded,
            title: l10n.settingsShareApp,
            onTap: viewModel.shareApp,
          ),
          _buildSettingItem(
            icon: Icons.help_outline_rounded,
            title: l10n.settingsSupport,
            onTap: viewModel.openSupport,
          ),
        ],
      ),
    );
  }

  Widget _buildLegalSection(BuildContext context, SettingsViewModel viewModel) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.settingsSectionLegal,
              style: const TextStyle(
                color: AppColors.greyLight,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _buildSettingItem(
            icon: Icons.privacy_tip_outlined,
            title: l10n.settingsPrivacyPolicy,
            onTap: viewModel.openPrivacyPolicy,
          ),
          _buildSettingItem(
            icon: Icons.description_outlined,
            title: l10n.settingsTermsOfUse,
            onTap: viewModel.openTermsOfService,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.surfaceLight,
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.greyLight,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppColors.grey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
