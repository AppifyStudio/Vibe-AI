import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../paywall/paywall_view.dart';

class SettingsViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();

  int get tokenCount => _storageHelper.tokenCount;

  void openPaywall() {
    NavigationHelper.push(const PaywallView());
  }

  void openPrivacyPolicy() {
    // Open privacy policy URL
  }

  void openTermsOfService() {
    // Open terms of service URL
  }

  void openSupport() {
    // Open support email or page
  }

  void rateApp() {
    // Open app store rating page
  }

  void shareApp() {
    // Share app
  }

  void restorePurchases() {
    // Restore IAP purchases
  }

  void refreshTokens() {
    notifyListeners();
  }
}
