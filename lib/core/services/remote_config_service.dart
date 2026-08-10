import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';

/// Firebase Remote Config sarmalayıcısı — A/B testleri buradan yönetilir.
///
/// Firebase Console'da "A/B Testing" ile bu parametreleri deneye alabilirsin.
/// Config yoksa (Firebase kurulu değilse) her zaman aşağıdaki default'lar döner.
class RemoteConfigService {
  static final RemoteConfigService _instance = RemoteConfigService._internal();
  factory RemoteConfigService() => _instance;
  RemoteConfigService._internal();

  FirebaseRemoteConfig? _rc;
  bool _enabled = false;

  // ─── A/B parametre anahtarları ───
  static const _kPaywallVariant = 'paywall_variant';
  static const _kPaywallDefaultPlan = 'paywall_default_plan';
  static const _kOnboardingVariant = 'onboarding_variant';
  static const _kShowFreeTrial = 'show_free_trial';

  /// Güvenli default'lar — deney yayında değilken bunlar geçerli.
  static final Map<String, dynamic> _defaults = {
    _kPaywallVariant: 'A',
    _kPaywallDefaultPlan: 'yearly',
    _kOnboardingVariant: 'A',
    _kShowFreeTrial: false,
  };

  /// Firebase.initializeApp başarılı olduktan SONRA çağrılmalı.
  Future<void> init() async {
    try {
      _rc = FirebaseRemoteConfig.instance;
      await _rc!.setConfigSettings(RemoteConfigSettings(
        fetchTimeout: const Duration(seconds: 10),
        minimumFetchInterval: const Duration(hours: 1),
      ));
      await _rc!.setDefaults(_defaults);
      await _rc!.fetchAndActivate();
      _enabled = true;
    } catch (e) {
      _enabled = false;
      debugPrint('RemoteConfigService: devre dışı, default kullanılıyor ($e)');
    }
  }

  String get paywallVariant =>
      _enabled ? _rc!.getString(_kPaywallVariant) : _defaults[_kPaywallVariant] as String;

  /// Paywall'da önseçili plan: 'weekly' | 'monthly' | 'yearly'
  String get paywallDefaultPlan => _enabled
      ? _rc!.getString(_kPaywallDefaultPlan)
      : _defaults[_kPaywallDefaultPlan] as String;

  String get onboardingVariant => _enabled
      ? _rc!.getString(_kOnboardingVariant)
      : _defaults[_kOnboardingVariant] as String;

  bool get showFreeTrial =>
      _enabled ? _rc!.getBool(_kShowFreeTrial) : _defaults[_kShowFreeTrial] as bool;
}
