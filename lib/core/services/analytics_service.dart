import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

import '../constants/analytics_events.dart';

/// Firebase Analytics sarmalayıcısı.
/// Firebase henüz yapılandırılmamışsa (config dosyaları yoksa) sessizce no-op olur,
/// böylece uygulama yine de çalışır.
class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  FirebaseAnalytics? _analytics;
  bool _enabled = false;

  /// Firebase.initializeApp başarılı olduktan SONRA çağrılmalı.
  void init() {
    try {
      _analytics = FirebaseAnalytics.instance;
      _enabled = true;
    } catch (e) {
      _enabled = false;
      debugPrint('AnalyticsService: devre dışı ($e)');
    }
  }

  /// MaterialApp.navigatorObservers içine eklenir → otomatik ekran takibi.
  FirebaseAnalyticsObserver? get observer =>
      _enabled && _analytics != null ? FirebaseAnalyticsObserver(analytics: _analytics!) : null;

  Future<void> setUserId(String? id) async {
    if (!_enabled) return;
    try {
      await _analytics?.setUserId(id: id);
    } catch (_) {}
  }

  Future<void> setUserProperty(String name, String? value) async {
    if (!_enabled) return;
    try {
      await _analytics?.setUserProperty(name: name, value: value);
    } catch (_) {}
  }

  Future<void> log(String name, [Map<String, Object>? params]) async {
    if (!_enabled) return;
    try {
      await _analytics?.logEvent(name: name, parameters: params);
    } catch (_) {}
  }

  // ─── Onboarding ───
  void onboardingStart() => log(AnalyticsEvents.onboardingStart);
  void onboardingSlideView(int index) =>
      log(AnalyticsEvents.onboardingSlideView, {AnalyticsEvents.pIndex: index});
  void onboardingComplete() => log(AnalyticsEvents.onboardingComplete);

  // ─── Paywall ───
  void paywallView(String source) =>
      log(AnalyticsEvents.paywallView, {AnalyticsEvents.pSource: source});
  void paywallPlanSelect(String plan) =>
      log(AnalyticsEvents.paywallPlanSelect, {AnalyticsEvents.pPlan: plan});
  void purchaseStart(String plan) =>
      log(AnalyticsEvents.purchaseStart, {AnalyticsEvents.pPlan: plan});
  void purchaseSuccess(String plan) =>
      log(AnalyticsEvents.purchaseSuccess, {AnalyticsEvents.pPlan: plan});
  void purchaseFail(String plan, String error) => log(AnalyticsEvents.purchaseFail,
      {AnalyticsEvents.pPlan: plan, AnalyticsEvents.pError: error});
  void paywallDismiss(String source) =>
      log(AnalyticsEvents.paywallDismiss, {AnalyticsEvents.pSource: source});
  void restorePurchase() => log(AnalyticsEvents.restorePurchase);

  // ─── Home / Keşif ───
  void homeView() => log(AnalyticsEvents.homeView);
  void categorySelect(String category) =>
      log(AnalyticsEvents.categorySelect, {AnalyticsEvents.pCategory: category});
  void templateSelect(String templateId, String templateName) => log(
      AnalyticsEvents.templateSelect, {
    AnalyticsEvents.pTemplateId: templateId,
    AnalyticsEvents.pTemplateName: templateName
  });

  // ─── Üretim funnel ───
  void createStart() => log(AnalyticsEvents.createStart);
  void photoSelected(String photoSource) =>
      log(AnalyticsEvents.photoSelected, {AnalyticsEvents.pPhotoSource: photoSource});
  void generateStart(String templateId, int tokenCost) => log(AnalyticsEvents.generateStart,
      {AnalyticsEvents.pTemplateId: templateId, AnalyticsEvents.pTokenCost: tokenCost});
  void generateSuccess(String templateId) =>
      log(AnalyticsEvents.generateSuccess, {AnalyticsEvents.pTemplateId: templateId});
  void generateFail(String templateId, String error) => log(AnalyticsEvents.generateFail,
      {AnalyticsEvents.pTemplateId: templateId, AnalyticsEvents.pError: error});

  // ─── Çıktı ───
  void videoShare() => log(AnalyticsEvents.videoShare);
  void videoSave() => log(AnalyticsEvents.videoSave);
  void videoFavorite() => log(AnalyticsEvents.videoFavorite);

  // ─── Token ───
  void tokenShopView() => log(AnalyticsEvents.tokenShopView);
  void tokenPurchaseSuccess(String plan) =>
      log(AnalyticsEvents.tokenPurchaseSuccess, {AnalyticsEvents.pPlan: plan});

  // ─── Ayarlar ───
  void rateApp() => log(AnalyticsEvents.rateApp);
  void shareApp() => log(AnalyticsEvents.shareApp);
}
