/// Firebase Analytics event ve parametre isimleri.
/// Tek yerde tutulur ki isim tutarlılığı bozulmasın.
class AnalyticsEvents {
  AnalyticsEvents._();

  // ─── Onboarding ───
  static const onboardingStart = 'onboarding_start';
  static const onboardingSlideView = 'onboarding_slide_view';
  static const onboardingComplete = 'onboarding_complete';

  // ─── Paywall ───
  static const paywallView = 'paywall_view';
  static const paywallPlanSelect = 'paywall_plan_select';
  static const purchaseStart = 'purchase_start';
  static const purchaseSuccess = 'purchase_success';
  static const purchaseFail = 'purchase_fail';
  static const paywallDismiss = 'paywall_dismiss';
  static const restorePurchase = 'restore_purchase';

  // ─── Home / Keşif ───
  static const homeView = 'home_view';
  static const categorySelect = 'category_select';
  static const templateSelect = 'template_select';

  // ─── Üretim funnel ───
  static const createStart = 'create_start';
  static const photoSelected = 'photo_selected';
  static const generateStart = 'generate_start';
  static const generateSuccess = 'generate_success';
  static const generateFail = 'generate_fail';

  // ─── Çıktı ───
  static const videoShare = 'video_share';
  static const videoSave = 'video_save';
  static const videoFavorite = 'video_favorite';

  // ─── Token ───
  static const tokenShopView = 'token_shop_view';
  static const tokenPurchaseSuccess = 'token_purchase_success';

  // ─── Ayarlar ───
  static const rateApp = 'rate_app';
  static const shareApp = 'share_app';

  // ─── Parametre isimleri ───
  static const pSource = 'source';
  static const pPlan = 'plan';
  static const pCategory = 'category';
  static const pTemplateId = 'template_id';
  static const pTemplateName = 'template_name';
  static const pPhotoSource = 'photo_source'; // gallery | camera
  static const pIndex = 'index';
  static const pError = 'error';
  static const pIsPremium = 'is_premium';
  static const pTokenCost = 'token_cost';
}
