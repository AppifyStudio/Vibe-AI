import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../helpers/get_storage_helper.dart';
import 'api_service.dart';
import 'stable_user_id_service.dart';

class RevenueCatService {
  static final RevenueCatService _instance = RevenueCatService._internal();
  factory RevenueCatService() => _instance;
  RevenueCatService._internal();

  // ─── RevenueCat API Keys ───
  static final String _appleApiKey =
      dotenv.env['REVENUECAT_APPLE_API_KEY'] ?? '';
  static final String _googleApiKey =
      dotenv.env['REVENUECAT_GOOGLE_API_KEY'] ?? '';

  static String get _apiKey =>
      Platform.isAndroid ? _googleApiKey : _appleApiKey;

  // RevenueCat Entitlement ID (Dashboard'dan)
  static const String _premiumEntitlementId = 'pro';

  // RC Virtual Currency kodu (Dashboard'da tanımlı)
  static const String _currencyCode = 'tokens';

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  // Cached token balance (sync erişim için)
  int _cachedTokenBalance = 0;
  int get cachedTokenBalance => _cachedTokenBalance;

  // ─── Initialization ───

  Future<void> init() async {
    if (_isInitialized) return;

    try {
      await Purchases.setLogLevel(LogLevel.debug);

      var stableUserId = await StableUserIdService.read();
      CustomerInfo customerInfo;

      if (stableUserId == null || stableUserId.isEmpty) {
        // First migration: start with RC's cached anonymous customer, then
        // alias it to a Keychain-backed ID so existing purchases/tokens stay.
        await Purchases.configure(PurchasesConfiguration(_apiKey));
        stableUserId = await StableUserIdService.create();
        final loginResult = await Purchases.logIn(stableUserId);
        customerInfo = loginResult.customerInfo;
      } else {
        final configuration = PurchasesConfiguration(_apiKey)
          ..appUserID = stableUserId;
        await Purchases.configure(configuration);
        customerInfo = await Purchases.getCustomerInfo();
      }

      // Stable customer ID'yi local storage'a da yansıt.
      final storage = GetStorageHelper();
      storage.userId = stableUserId;
      debugPrint('RevenueCat: Initialized, userId=$stableUserId');

      // Premium durumunu senkronize et
      _syncPremiumStatus(customerInfo);

      // Değişiklikleri dinle
      Purchases.addCustomerInfoUpdateListener((info) {
        _syncPremiumStatus(info);
        debugPrint('RevenueCat: Customer info updated');
      });

      // Virtual Currencies bakiyesini yükle
      await getAvailableTokens();

      _isInitialized = true;
    } catch (e) {
      debugPrint('RevenueCat: Init error: $e');
    }
  }

  // ─── Premium Status ───

  void _syncPremiumStatus(CustomerInfo info) {
    final storage = GetStorageHelper();
    final isPremium =
        info.entitlements.all[_premiumEntitlementId]?.isActive ?? false;
    storage.isPremium = isPremium;
    debugPrint('RevenueCat: isPremium=$isPremium');
  }

  Future<bool> checkPremiumStatus() async {
    try {
      final info = await Purchases.getCustomerInfo();
      final isPremium =
          info.entitlements.all[_premiumEntitlementId]?.isActive ?? false;
      GetStorageHelper().isPremium = isPremium;
      return isPremium;
    } catch (e) {
      debugPrint('RevenueCat: checkPremium error: $e');
      return false;
    }
  }

  // ─── Customer ID ───

  Future<String?> getCustomerId() async {
    try {
      final info = await Purchases.getCustomerInfo();
      return info.originalAppUserId;
    } catch (e) {
      debugPrint('RevenueCat: getCustomerId error: $e');
      return null;
    }
  }

  // ─── Offerings (Ürün listesi) ───

  Future<Offerings?> getOfferings() async {
    try {
      final offerings = await Purchases.getOfferings();
      return offerings;
    } catch (e) {
      debugPrint('RevenueCat: getOfferings error: $e');
      return null;
    }
  }

  // ─── Purchase Subscription ───

  Future<RCPurchaseResult> purchasePackage(Package package) async {
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      _syncPremiumStatus(result.customerInfo);

      final isPremium =
          result
              .customerInfo
              .entitlements
              .all[_premiumEntitlementId]
              ?.isActive ??
          false;

      // Satın alma sonucunu bekletmeden token bakiyesini arka planda yenile.
      unawaited(_refreshBalanceAfterPurchase());

      return RCPurchaseResult(success: true, isPremium: isPremium);
    } on PurchasesErrorCode catch (e) {
      if (e == PurchasesErrorCode.purchaseCancelledError) {
        return RCPurchaseResult(
          success: false,
          error: 'Satın alma iptal edildi',
        );
      }
      return RCPurchaseResult(success: false, error: 'Satın alma hatası: $e');
    } catch (e) {
      return RCPurchaseResult(success: false, error: 'Beklenmeyen hata: $e');
    }
  }

  // ─── Purchase Consumable (Token paketleri) ───

  Future<RCPurchaseResult> purchaseStoreProduct(StoreProduct product) async {
    try {
      final result = await Purchases.purchase(
        PurchaseParams.storeProduct(product),
      );
      _syncPremiumStatus(result.customerInfo);

      // Satın alma sonucunu bekletmeden token bakiyesini arka planda yenile.
      unawaited(_refreshBalanceAfterPurchase());

      return RCPurchaseResult(success: true);
    } on PurchasesErrorCode catch (e) {
      if (e == PurchasesErrorCode.purchaseCancelledError) {
        return RCPurchaseResult(
          success: false,
          error: 'Satın alma iptal edildi',
        );
      }
      return RCPurchaseResult(success: false, error: 'Satın alma hatası: $e');
    } catch (e) {
      return RCPurchaseResult(success: false, error: 'Beklenmeyen hata: $e');
    }
  }

  /// Satın alma sonrası RC'nin token eklemesini bekle ve bakiyeyi yenile
  Future<void> _refreshBalanceAfterPurchase() async {
    final oldBalance = _cachedTokenBalance;

    for (int i = 0; i < 5; i++) {
      await Future.delayed(Duration(seconds: i == 0 ? 1 : 2));
      await Purchases.invalidateVirtualCurrenciesCache();
      await getAvailableTokens();

      if (_cachedTokenBalance > oldBalance) {
        debugPrint('RevenueCat: Bakiye güncellendi (deneme ${i + 1})');
        return;
      }
    }
    debugPrint(
      'RevenueCat: Bakiye güncellenmedi, eski=$oldBalance yeni=$_cachedTokenBalance',
    );
  }

  // ─── Virtual Currencies (RC SDK) ───

  /// RC Virtual Currencies SDK ile bakiye oku
  Future<int> getAvailableTokens() async {
    try {
      final vc = await Purchases.getVirtualCurrencies();
      final tokens = vc.all[_currencyCode];
      _cachedTokenBalance = tokens?.balance ?? 0;
      debugPrint('RevenueCat: VC balance=$_cachedTokenBalance');
      return _cachedTokenBalance;
    } catch (e) {
      debugPrint('RevenueCat: getAvailableTokens error: $e');
      return _cachedTokenBalance;
    }
  }

  /// Cache'i invalidate edip güncel bakiyeyi çek
  Future<int> refreshBalance() async {
    try {
      await Purchases.invalidateVirtualCurrenciesCache();
      return await getAvailableTokens();
    } catch (e) {
      debugPrint('RevenueCat: refreshBalance error: $e');
      return _cachedTokenBalance;
    }
  }

  /// Backend üzerinden RC API v2 ile token harca
  Future<bool> spendTokens(int amount) async {
    try {
      final result = await ApiService().spendTokens(amount);
      if (result.isSuccess) {
        await Purchases.invalidateVirtualCurrenciesCache();
        await getAvailableTokens();
        debugPrint('RevenueCat: $amount token harcandı');
        return true;
      }
      debugPrint('RevenueCat: spendTokens failed: ${result.error}');
      return false;
    } catch (e) {
      debugPrint('RevenueCat: spendTokens error: $e');
      return false;
    }
  }

  // ─── Restore Purchases ───

  Future<RCPurchaseResult> restorePurchases() async {
    try {
      final info = await Purchases.restorePurchases();
      _syncPremiumStatus(info);

      // Restore sonrası VC cache'i yenile
      await Purchases.invalidateVirtualCurrenciesCache();
      await getAvailableTokens();

      final isPremium =
          info.entitlements.all[_premiumEntitlementId]?.isActive ?? false;

      return RCPurchaseResult(
        success: true,
        isPremium: isPremium,
        message: isPremium
            ? 'Premium aboneliğiniz geri yüklendi!'
            : 'Aktif abonelik bulunamadı',
      );
    } catch (e) {
      return RCPurchaseResult(success: false, error: 'Geri yükleme hatası: $e');
    }
  }
}

class RCPurchaseResult {
  final bool success;
  final bool isPremium;
  final String? error;
  final String? message;

  RCPurchaseResult({
    required this.success,
    this.isPremium = false,
    this.error,
    this.message,
  });
}
