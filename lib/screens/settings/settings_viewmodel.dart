import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/revenue_cat_service.dart';
import '../paywall/paywall_view.dart';

class SettingsViewModel extends BaseViewModel {
  static const _privacyUrl = 'https://appifystudio.net/privacy/vibe-ai-privacy.html';
  static const _termsUrl = 'https://appifystudio.net/terms/vibe-ai-terms.html';
  static const _appStoreUrl = 'https://apps.apple.com/us/app/vibe-ai-photo-to-video-maker/id6759715005';
  static const _appId = '6759715005';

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
      Uri.parse('mailto:support@appifyteam.com'),
    );
  }

  Future<void> rateApp() async {
    final inAppReview = InAppReview.instance;
    if (await inAppReview.isAvailable()) {
      await inAppReview.requestReview();
    } else {
      await inAppReview.openStoreListing(appStoreId: _appId);
    }
  }

  Future<void> shareApp() async {
    await Share.share('Vibe AI: Photo to Video Maker\n$_appStoreUrl');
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
