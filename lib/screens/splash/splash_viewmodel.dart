import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../onboard/onboard_view.dart';
import '../paywall/paywall_view.dart';
import '../main_tab/main_tab_view.dart';

class SplashViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();

  Future<void> init() async {
    await Future.delayed(const Duration(seconds: 2));
    _navigate();
  }

  void _navigate() {
    if (_storageHelper.isOnboardCompleted) {
      // Show paywall first, then main tab
      NavigationHelper.pushAndRemoveUntil(const MainTabView());
      NavigationHelper.push(const PaywallView());
    } else {
      NavigationHelper.pushAndRemoveUntil(const OnboardView());
    }
  }
}
