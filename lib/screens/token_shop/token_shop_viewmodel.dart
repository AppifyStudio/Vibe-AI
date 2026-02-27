import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';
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
  final GetStorageHelper _storageHelper = GetStorageHelper();
  final RevenueCatService _rc = RevenueCatService();

  bool _isPurchasing = false;
  bool get isPurchasing => _isPurchasing;
  int get tokenCount => _storageHelper.tokenCount;

  // App Store Connect'te tanımlı product ID'ler
  // Bu ID'leri kendi App Store Connect'inizdeki ID'lerle değiştirin
  static const String _tokenSmallId = 'vibe_ai_token_200';
  static const String _tokenMediumId = 'vibe_ai_token_500';
  static const String _tokenLargeId = 'vibe_ai_token_1000';

  final List<TokenPackage> packages = [
    TokenPackage(
      id: _tokenSmallId,
      title: 'Başlangıç',
      tokens: 200,
      price: '₺99,99',
      videoCount: 1,
    ),
    TokenPackage(
      id: _tokenMediumId,
      title: 'Popüler',
      tokens: 500,
      price: '₺199,99',
      videoCount: 2,
    ),
    TokenPackage(
      id: _tokenLargeId,
      title: 'Avantajlı',
      tokens: 1000,
      price: '₺349,99',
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
          _storageHelper.addTokens(package.tokens);
          _isPurchasing = false;
          notifyListeners();
          return true;
        } else {
          debugPrint('TokenShopVM: Satın alma hatası: ${result.error}');
        }
      } else {
        // Fallback: RC yoksa mock satın alma
        debugPrint('TokenShopVM: RC ürün yok, fallback kullanılıyor');
        _storageHelper.addTokens(package.tokens);
        _isPurchasing = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('TokenShopVM: purchase error: $e');
    }

    _isPurchasing = false;
    notifyListeners();
    return false;
  }
}
