import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../../core/services/api_service.dart';
import '../../core/services/force_update_service.dart';
import '../onboard/onboard_view.dart';
import '../paywall/paywall_view.dart';
import '../main_tab/main_tab_view.dart';

class SplashViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final ApiService _api = ApiService();

  bool _needsUpdate = false;
  bool get needsUpdate => _needsUpdate;

  Future<void> init() async {
    // Splash animasyonu + arka planda template'leri ve update kontrolünü yap
    bool updateRequired = false;
    await Future.wait([
      Future.delayed(const Duration(seconds: 2)),
      _prefetchData(),
      ForceUpdateService.checkForUpdate().then((v) => updateRequired = v),
    ]);

    if (updateRequired) {
      _needsUpdate = true;
      notifyListeners();
      return;
    }

    _navigate();
  }

  Future<void> _prefetchData() async {
    try {
      await _api.getTemplates();
    } catch (_) {
      // Sessiz hata - veriler ekranlar yüklenince tekrar çekilir
    }
  }

  void _navigate() {
    if (!_storageHelper.isOnboardCompleted) {
      NavigationHelper.pushAndRemoveUntil(const OnboardView());
    } else if (_storageHelper.isPremium) {
      // Premium user — go straight to main
      NavigationHelper.pushAndRemoveUntil(const MainTabView());
    } else {
      // Free user — show paywall on top of main
      NavigationHelper.pushAndRemoveUntil(const MainTabView());
      NavigationHelper.push(const PaywallView());
    }
  }
}
