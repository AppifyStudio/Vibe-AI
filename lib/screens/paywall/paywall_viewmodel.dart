import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../main_tab/main_tab_view.dart';

class PaywallViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  int _selectedPlanIndex = 1;

  int get selectedPlanIndex => _selectedPlanIndex;

  final List<SubscriptionPlan> plans = [
    SubscriptionPlan(
      title: 'Weekly',
      price: '\$4.99',
      period: '/week',
      tokens: 100,
      isPopular: false,
    ),
    SubscriptionPlan(
      title: 'Monthly',
      price: '\$9.99',
      period: '/month',
      tokens: 500,
      isPopular: true,
    ),
    SubscriptionPlan(
      title: 'Yearly',
      price: '\$49.99',
      period: '/year',
      tokens: 5000,
      isPopular: false,
      savings: 'Save 60%',
    ),
  ];

  void selectPlan(int index) {
    _selectedPlanIndex = index;
    notifyListeners();
  }

  void subscribe() {
    // Mock subscription - in real app, handle IAP here
    final selectedPlan = plans[_selectedPlanIndex];
    _storageHelper.addTokens(selectedPlan.tokens);
    _completeOnboarding();
  }

  void continueFree() {
    _completeOnboarding();
  }

  void restorePurchases() {
    // Mock restore - in real app, handle restore here
  }

  void _completeOnboarding() {
    _storageHelper.isOnboardCompleted = true;
    NavigationHelper.pushAndRemoveUntil(const MainTabView());
  }
}

class SubscriptionPlan {
  final String title;
  final String price;
  final String period;
  final int tokens;
  final bool isPopular;
  final String? savings;

  SubscriptionPlan({
    required this.title,
    required this.price,
    required this.period,
    required this.tokens,
    required this.isPopular,
    this.savings,
  });
}
