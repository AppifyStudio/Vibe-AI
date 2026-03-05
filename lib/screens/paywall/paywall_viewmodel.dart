import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/services/revenue_cat_service.dart';

class PaywallViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  int _selectedPlanIndex = 1; // Yearly selected by default
  bool _isPurchasing = false;
  List<Package> _packages = [];

  int get selectedPlanIndex => _selectedPlanIndex;
  bool get isPurchasing => _isPurchasing;
  List<Package> get packages => _packages;

  // Token miktarları (RC offering'e göre belirlenir)
  int get currentTokens => _selectedPlanIndex == 0 ? 1350 : 10500;

  // Fallback plan bilgileri (RC yüklenemezse)
  final List<SubscriptionPlan> fallbackPlans = [
    SubscriptionPlan(
      title: 'Weekly',
      subtitle: 'Auto-renewable',
      price: '₺249,99',
      tokens: 1350,
      isBestOffer: false,
    ),
    SubscriptionPlan(
      title: 'Yearly',
      subtitle: 'Save 90%  •  Auto-renewable',
      price: '₺1.299,99',
      tokens: 10500,
      isBestOffer: true,
    ),
  ];

  bool get hasRCPackages => _packages.isNotEmpty;

  Future<void> loadOfferings() async {
    try {
      final offerings = await _rc.getOfferings();
      if (offerings?.current != null) {
        final allPackages = offerings!.current!.availablePackages;
        // UI sırasına göre eşleştir: [0] = weekly, [1] = yearly
        Package? weeklyPkg;
        Package? yearlyPkg;
        for (final pkg in allPackages) {
          final id = pkg.storeProduct.identifier.toLowerCase();
          if (id.contains('weekly') || pkg.packageType == PackageType.weekly) {
            weeklyPkg = pkg;
          } else if (id.contains('yearly') || id.contains('annual') || pkg.packageType == PackageType.annual) {
            yearlyPkg = pkg;
          }
        }
        _packages = [
          if (weeklyPkg != null) weeklyPkg,
          if (yearlyPkg != null) yearlyPkg,
        ];
        debugPrint('PaywallVM: ${_packages.length} paket yüklendi (weekly=${weeklyPkg != null}, yearly=${yearlyPkg != null})');
      }
    } catch (e) {
      debugPrint('PaywallVM: Offerings yüklenemedi: $e');
    }
    notifyListeners();
  }

  void selectPlan(int index) {
    _selectedPlanIndex = index;
    notifyListeners();
  }

  Future<bool> subscribe() async {
    if (_isPurchasing) return false;
    _isPurchasing = true;
    notifyListeners();

    try {
      if (_packages.isNotEmpty && _selectedPlanIndex < _packages.length) {
        // RevenueCat ile gerçek satın alma
        final result =
            await _rc.purchasePackage(_packages[_selectedPlanIndex]);
        if (result.success && result.isPremium) {
          _storageHelper.isPremium = true;
          _isPurchasing = false;
          notifyListeners();
          return true;
        } else {
          debugPrint('PaywallVM: Satın alma başarısız: ${result.error}');
        }
      } else {
        // RC paket yüklenemedi — satın alma yapılamaz
        debugPrint('PaywallVM: RC paket yok, satın alma yapılamıyor');
        _isPurchasing = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      debugPrint('PaywallVM: subscribe error: $e');
    }

    _isPurchasing = false;
    notifyListeners();
    return false;
  }

  Future<String> restorePurchases() async {
    _isPurchasing = true;
    notifyListeners();

    try {
      final result = await _rc.restorePurchases();
      _isPurchasing = false;
      notifyListeners();
      return result.message ?? (result.success
          ? 'Restore completed'
          : 'No active subscription found');
    } catch (e) {
      _isPurchasing = false;
      notifyListeners();
      return 'Restore failed';
    }
  }

  // RC paket bilgilerinden fiyat al
  String getPackagePrice(int index) {
    if (_packages.isNotEmpty && index < _packages.length) {
      return _packages[index].storeProduct.priceString;
    }
    return fallbackPlans[index].price;
  }

  String getPackageTitle(int index) {
    if (index < fallbackPlans.length) {
      return fallbackPlans[index].title;
    }
    return '';
  }

  String getPackageSubtitle(int index) {
    if (index < fallbackPlans.length) {
      return fallbackPlans[index].subtitle;
    }
    return '';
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
