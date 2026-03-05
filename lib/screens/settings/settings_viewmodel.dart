import 'package:url_launcher/url_launcher.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/revenue_cat_service.dart';
import '../paywall/paywall_view.dart';

class SettingsViewModel extends BaseViewModel {
  static const _privacyUrl = 'https://appifystudio.net/privacy/vibe-ai-privacy.html';
  static const _termsUrl = 'https://appifystudio.net/terms/vibe-ai-terms.html';

  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  int get tokenCount => _rc.cachedTokenBalance;
  bool get isPremium => _storageHelper.isPremium;

  void openPaywall() {
    NavigationHelper.push(const PaywallView());
  }

  Future<void> openPrivacyPolicy() async {
    await launchUrl(
      Uri.parse(_privacyUrl),
      mode: LaunchMode.inAppBrowserView,
    );
  }

  Future<void> openTermsOfService() async {
    await launchUrl(
      Uri.parse(_termsUrl),
      mode: LaunchMode.inAppBrowserView,
    );
  }

  Future<void> openSupport() async {
    await launchUrl(
      Uri.parse('mailto:support@appifyteam.com'),
    );
  }

  void rateApp() {
    // Open app store rating page
  }

  void shareApp() {
    // Share app
  }

  Future<bool> restorePurchases() async {
    final result = await _rc.restorePurchases();
    notifyListeners();
    return result.success;
  }

  Future<void> refreshTokens() async {
    await _rc.getAvailableTokens();
    notifyListeners();
  }
}
