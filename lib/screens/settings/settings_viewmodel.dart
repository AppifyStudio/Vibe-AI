import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/revenue_cat_service.dart';
import '../paywall/paywall_view.dart';

class SettingsViewModel extends BaseViewModel {
  static const _privacyUrl = 'https://cdn.appifystudio.net/files/Vidova/Vidova-AI-Video-Generator-privacy-v3.html';
  static const _termsUrl = 'https://cdn.appifystudio.net/files/Vidova/Vidova-AI-Video-Generator-terms-v3.html';
  static const _appStoreUrl = 'https://apps.apple.com/us/app/vidova-ai-video-generator/id6799873787';
  static const _appId = '6799873787';

  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  int get tokenCount => _rc.cachedTokenBalance;
  bool get isPremium => _storageHelper.isPremium;
  String get userId => _storageHelper.userId ?? '';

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
      Uri.parse('mailto:support@appifystudio.net'),
    );
  }

  Future<void> rateApp() async {
    AnalyticsService().rateApp();
    final inAppReview = InAppReview.instance;
    if (await inAppReview.isAvailable()) {
      await inAppReview.requestReview();
    } else {
      await inAppReview.openStoreListing(appStoreId: _appId);
    }
  }

  Future<void> shareApp(String message) async {
    AnalyticsService().shareApp();
    await Share.share('$message\n$_appStoreUrl');
  }

  Future<bool> restorePurchases() async {
    final result = await _rc.restorePurchases();
    notifyListeners();
    return result.success;
  }

  Future<void> refreshTokens() async {
    await _rc.refreshBalance();
    notifyListeners();
  }
}
