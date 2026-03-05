import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/services/revenue_cat_service.dart';

class TokenPackage {
  final String id;
  final String title;
  final int tokens;
  String price;
  final int videoCount;
  StoreProduct? storeProduct; // RC ürün referansı

  TokenPackage({
    required this.id,
    required this.title,
    required this.tokens,
    required this.price,
    required this.videoCount,
    this.storeProduct,
  });
}

class TokenShopViewModel extends BaseViewModel {
  final RevenueCatService _rc = RevenueCatService();

  bool _isPurchasing = false;
  String? _errorMessage;
  bool get isPurchasing => _isPurchasing;
  @override
  String? get errorMessage => _errorMessage;
  int get tokenCount => _rc.cachedTokenBalance;

  @override
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // App Store Connect'te tanımlı product ID'ler
  // Bu ID'leri kendi App Store Connect'inizdeki ID'lerle değiştirin
  static const String _tokenSmallId = 'vibe_ai_token_200';
  static const String _tokenMediumId = 'vibe_ai_token_500';
  static const String _tokenLargeId = 'vibe_ai_token_1000';

  final List<TokenPackage> packages = [
    TokenPackage(
      id: _tokenSmallId,
      title: 'Starter',
      tokens: 200,
      price: '\$4.99',
      videoCount: 1,
    ),
    TokenPackage(
      id: _tokenMediumId,
      title: 'Popular',
      tokens: 500,
      price: '\$9.99',
      videoCount: 2,
    ),
    TokenPackage(
      id: _tokenLargeId,
      title: 'Best Value',
      tokens: 1000,
      price: '\$19.99',
      videoCount: 5,
    ),
  ];

  /// RC'den ürün fiyatlarını yükle
  Future<void> loadProducts() async {
    try {
      final productIds = packages.map((p) => p.id).toList();
      final products = await Purchases.getProducts(productIds);

      for (final product in products) {
        final pkg = packages.firstWhere(
          (p) => p.id == product.identifier,
          orElse: () => packages.first,
        );
        pkg.storeProduct = product;
        pkg.price = product.priceString;
      }
      debugPrint('TokenShopVM: ${products.length} ürün yüklendi');
      notifyListeners();
    } catch (e) {
      debugPrint('TokenShopVM: Ürünler yüklenemedi: $e');
    }
  }

  Future<bool> purchasePackage(TokenPackage package) async {
    if (_isPurchasing) return false;
    _isPurchasing = true;
    notifyListeners();

    try {
      if (package.storeProduct != null) {
        // RevenueCat ile gerçek satın alma
        final result =
            await _rc.purchaseStoreProduct(package.storeProduct!);
        if (result.success) {
          _isPurchasing = false;
          notifyListeners();
          return true;
        } else {
          debugPrint('TokenShopVM: Satın alma hatası: ${result.error}');
          _errorMessage = result.error ?? 'errorGeneric';
        }
      } else {
        // RC ürünü yüklenemedi — satın alma yapılamaz
        debugPrint('TokenShopVM: RC ürün yok, satın alma yapılamıyor');
        _errorMessage = 'errorGeneric';
        _isPurchasing = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      debugPrint('TokenShopVM: purchase error: $e');
      _errorMessage = 'errorUnexpected';
    }

    _isPurchasing = false;
    notifyListeners();
    return false;
  }
}
