import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/revenue_cat_service.dart';
import '../paywall/paywall_view.dart';

class SettingsViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  int get tokenCount => _rc.cachedTokenBalance;
  bool get isPremium => _storageHelper.isPremium;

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

  Future<String> restorePurchases() async {
    final result = await _rc.restorePurchases();
    notifyListeners();
    return result.message ?? 'Geri yükleme tamamlandı';
  }

  Future<void> refreshTokens() async {
    await _rc.getAvailableTokens();
    notifyListeners();
  }
}
