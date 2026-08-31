import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
import '../../core/services/analytics_service.dart';
import '../../core/services/revenue_cat_service.dart';

class PaywallViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  int _selectedPlanIndex = 2; // Yearly selected by default
  bool _isPurchasing = false;
  List<Package?> _packages = List<Package?>.filled(3, null);

  int get selectedPlanIndex => _selectedPlanIndex;
  bool get isPurchasing => _isPurchasing;
  List<Package?> get packages => _packages;

  // Token miktarları (RC offering'e göre belirlenir)
  int get currentTokens {
    switch (_selectedPlanIndex) {
      case 0:
        return 1350;
      case 1:
        return 2500;
      case 2:
        return 10500;
      default:
        return 2500;
    }
  }

  // Fallback plan bilgileri (RC yüklenemezse)
  final List<SubscriptionPlan> fallbackPlans = [
    SubscriptionPlan(
      title: 'Weekly',
      subtitle: 'Auto-renewable',
      price: '\$4.99',
      tokens: 1350,
      isBestOffer: false,
      isPopular: false,
    ),
    SubscriptionPlan(
      title: 'Monthly',
      subtitle: 'Save 50%  •  Auto-renewable',
      price: '\$9.99',
      tokens: 2500,
      isBestOffer: false,
      isPopular: true,
    ),
    SubscriptionPlan(
      title: 'Yearly',
      subtitle: 'Save 75%  •  Auto-renewable',
      price: '\$29.99',
      tokens: 10500,
      isBestOffer: true,
      isPopular: false,
    ),
  ];

  bool get hasRCPackages => _packages[_selectedPlanIndex] != null;

  Future<void> loadOfferings() async {
    try {
      final offerings = await _rc.getOfferings();
      if (offerings?.current != null) {
        final allPackages = offerings!.current!.availablePackages;
        // UI sırasına göre eşleştir: [0] = weekly, [1] = monthly, [2] = yearly
        Package? weeklyPkg;
        Package? monthlyPkg;
        Package? yearlyPkg;
        for (final pkg in allPackages) {
          final id = pkg.storeProduct.identifier.toLowerCase();
          if (id.contains('weekly') || pkg.packageType == PackageType.weekly) {
            weeklyPkg = pkg;
          } else if (id.contains('monthly') ||
              pkg.packageType == PackageType.monthly) {
            monthlyPkg = pkg;
          } else if (id.contains('yearly') ||
              id.contains('annual') ||
              pkg.packageType == PackageType.annual) {
            yearlyPkg = pkg;
          }
        }
        // Indeksleri sabit tut: eksik bir paket sonraki planı yanlış karta
        // kaydırıp farklı abonelik satın alınmasına yol açmamalı.
        _packages = [weeklyPkg, monthlyPkg, yearlyPkg];
        debugPrint(
          'PaywallVM: ${_packages.length} paket yüklendi (weekly=${weeklyPkg != null}, monthly=${monthlyPkg != null}, yearly=${yearlyPkg != null})',
        );
      }
    } catch (e) {
      debugPrint('PaywallVM: Offerings yüklenemedi: $e');
    }
    notifyListeners();
  }

  void selectPlan(int index) {
    _selectedPlanIndex = index;
    AnalyticsService().paywallPlanSelect(_planName(index));
    notifyListeners();
  }

  String _planName(int index) {
    switch (index) {
      case 0:
        return 'weekly';
      case 1:
        return 'monthly';
      case 2:
        return 'yearly';
      default:
        return 'unknown';
    }
  }

  Future<bool> subscribe() async {
    if (_isPurchasing) return false;
    _isPurchasing = true;
    notifyListeners();

    final plan = _planName(_selectedPlanIndex);
    AnalyticsService().purchaseStart(plan);
    try {
      final selectedPackage = _packages[_selectedPlanIndex];
      if (selectedPackage != null) {
        // RevenueCat ile gerçek satın alma
        final result = await _rc.purchasePackage(selectedPackage);
        if (result.success && result.isPremium) {
          _storageHelper.isPremium = true;
          _isPurchasing = false;
          AnalyticsService().purchaseSuccess(plan);
          notifyListeners();
          return true;
        } else {
          AnalyticsService().purchaseFail(plan, result.error ?? 'unknown');
          debugPrint('PaywallVM: Satın alma başarısız: ${result.error}');
        }
      } else {
        // RC paket yüklenemedi — satın alma yapılamaz
        AnalyticsService().purchaseFail(plan, 'no_package');
        debugPrint('PaywallVM: RC paket yok, satın alma yapılamıyor');
        _isPurchasing = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      AnalyticsService().purchaseFail(plan, e.toString());
      debugPrint('PaywallVM: subscribe error: $e');
    }

    _isPurchasing = false;
    notifyListeners();
    return false;
  }

  Future<bool> restorePurchases() async {
    _isPurchasing = true;
    AnalyticsService().restorePurchase();
    notifyListeners();

    try {
      final result = await _rc.restorePurchases();
      _isPurchasing = false;
      notifyListeners();
      return result.success;
    } catch (e) {
      _isPurchasing = false;
      notifyListeners();
      return false;
    }
  }

  // RC paket bilgilerinden fiyat al
  String getPackagePrice(int index) {
    return _packages[index]?.storeProduct.priceString ?? '—';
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
  final bool isPopular;

  SubscriptionPlan({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.tokens,
    required this.isBestOffer,
    this.isPopular = false,
  });
}
