import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/helpers/navigation_helper.dart';
import '../main_tab/main_tab_view.dart';

class PaywallViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  int _selectedPlanIndex = 1; // Yearly selected by default

  int get selectedPlanIndex => _selectedPlanIndex;

  // Weekly: 1350 tokens, Yearly: 10500 tokens
  int get currentTokens => _selectedPlanIndex == 0 ? 1350 : 10500;

  final List<SubscriptionPlan> plans = [
    SubscriptionPlan(
      title: 'Haftalık',
      subtitle: 'Otomatik yenilenir',
      price: '₺249,99',
      tokens: 1350,
      isBestOffer: false,
    ),
    SubscriptionPlan(
      title: 'Yıllık',
      subtitle: '₺25,00 / hafta  •  Otomatik yenilenir',
      price: '₺1.299,99',
      tokens: 10500,
      isBestOffer: true,
    ),
  ];

  void selectPlan(int index) {
    _selectedPlanIndex = index;
    notifyListeners();
  }

  void subscribe() {
    final selectedPlan = plans[_selectedPlanIndex];
    _storageHelper.addTokens(selectedPlan.tokens);
  }

  void restorePurchases() {
    // Mock restore - in real app, handle restore here
  }
}

class SubscriptionPlan {
  final String title;
  final String subtitle;
  final String price;
  final int tokens;
  final bool isBestOffer;

  SubscriptionPlan({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.tokens,
    required this.isBestOffer,
  });
}
