import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../helpers/get_storage_helper.dart';

class RevenueCatService {
  static final RevenueCatService _instance = RevenueCatService._internal();
  factory RevenueCatService() => _instance;
  RevenueCatService._internal();

  // ─── RevenueCat API Keys ───
  // App Store Connect'ten oluşturulan RevenueCat API key'i buraya yaz
  static const String _appleApiKey = 'appl_vFkHUxJlIeValjLIsBeZgHEupmN';

  // RevenueCat Entitlement ID (Dashboard'dan)
  static const String _premiumEntitlementId = 'premium';

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  // ─── Initialization ───

  Future<void> init() async {
    if (_isInitialized) return;

    try {
      await Purchases.setLogLevel(LogLevel.debug);

      final configuration = PurchasesConfiguration(_appleApiKey);
      await Purchases.configure(configuration);

      // Customer ID'yi al ve storage'a kaydet
      final customerInfo = await Purchases.getCustomerInfo();
      final rcUserId = customerInfo.originalAppUserId;
      final storage = GetStorageHelper();
      storage.userId = rcUserId;
      debugPrint('RevenueCat: Initialized, userId=$rcUserId');

      // Premium durumunu senkronize et
      _syncPremiumStatus(customerInfo);

      // Değişiklikleri dinle
      Purchases.addCustomerInfoUpdateListener((info) {
        _syncPremiumStatus(info);
        debugPrint('RevenueCat: Customer info updated');
      });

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

      final isPremium = result.customerInfo.entitlements
              .all[_premiumEntitlementId]?.isActive ??
          false;

      return RCPurchaseResult(success: true, isPremium: isPremium);
    } on PurchasesErrorCode catch (e) {
      if (e == PurchasesErrorCode.purchaseCancelledError) {
        return RCPurchaseResult(
            success: false, error: 'Satın alma iptal edildi');
      }
      return RCPurchaseResult(
          success: false, error: 'Satın alma hatası: $e');
    } catch (e) {
      return RCPurchaseResult(
          success: false, error: 'Beklenmeyen hata: $e');
    }
  }

  // ─── Purchase Consumable (Token paketleri) ───

  Future<RCPurchaseResult> purchaseStoreProduct(StoreProduct product) async {
    try {
      final result =
          await Purchases.purchase(PurchaseParams.storeProduct(product));
      _syncPremiumStatus(result.customerInfo);
      return RCPurchaseResult(success: true);
    } on PurchasesErrorCode catch (e) {
      if (e == PurchasesErrorCode.purchaseCancelledError) {
        return RCPurchaseResult(
            success: false, error: 'Satın alma iptal edildi');
      }
      return RCPurchaseResult(
          success: false, error: 'Satın alma hatası: $e');
    } catch (e) {
      return RCPurchaseResult(
          success: false, error: 'Beklenmeyen hata: $e');
    }
  }

  // ─── Restore Purchases ───

  Future<RCPurchaseResult> restorePurchases() async {
    try {
      final info = await Purchases.restorePurchases();
      _syncPremiumStatus(info);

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
      return RCPurchaseResult(
          success: false, error: 'Geri yükleme hatası: $e');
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
