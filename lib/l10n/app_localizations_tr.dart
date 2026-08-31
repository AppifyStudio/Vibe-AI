// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Fotoğraflarını saniyeler içinde yapay zeka videolarına dönüştür! 🎬 Vidova ile hemen dene:';

  @override
  String get categoryTrending => 'Trend';

  @override
  String get categoryFun => 'Eğlence';

  @override
  String get categoryLifestyle => 'Yaşam';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Dans';

  @override
  String get categoryProduct => 'Ürün';

  @override
  String get categoryHoliday => 'Tatil';

  @override
  String get splashSubtitle => 'Fotoğraftan Video Oluşturucu';

  @override
  String get onboardSlide1Title => 'Viral Bebek Dansları';

  @override
  String get onboardSlide1Description =>
      'Milyonlarca izlenen sevimli videolar oluştur';

  @override
  String get onboardSlide2Title => 'Anıları Canlandır';

  @override
  String get onboardSlide2Description =>
      'Eski fotoğrafları gerçekçi videolara dönüştür';

  @override
  String get onboardSlide3Title => 'Minyatür Dünya';

  @override
  String get onboardSlide3Description =>
      'Her şeyi LEGO gibi minik bir dünyaya çevir';

  @override
  String get onboardSlide4Title => 'Ghibli Dünyası';

  @override
  String get onboardSlide4Description => 'Kendini anime karakterine dönüştür';

  @override
  String get onboardButtonContinue => 'Devam Et';

  @override
  String get onboardButtonStart => 'Başla';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Tüm Özellikleri Aç';

  @override
  String get paywallFeatureTemplates => '100+ Şablon';

  @override
  String get paywallFeatureTrends => 'Viral Trendler';

  @override
  String get paywallFeatureProcessing => 'Hızlı İşleme';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Token';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Haftalık';

  @override
  String get paywallPlanWeeklySubtitle => 'Otomatik yenilenir';

  @override
  String get paywallPlanYearlyTitle => 'Yıllık';

  @override
  String get paywallPlanMonthlyTitle => 'Aylık';

  @override
  String get paywallPlanMonthlySubtitle =>
      '%50 Tasarruf  ·  Otomatik yenilenir';

  @override
  String get paywallPlanYearlySubtitle => '%75 Tasarruf  ·  Otomatik yenilenir';

  @override
  String get paywallBestOffer => 'En İyi Teklif';

  @override
  String get paywallPopular => 'Popüler';

  @override
  String get paywallContinueButton => 'Devam Et';

  @override
  String get paywallRenewalDisclosure =>
      'İptal edilene kadar otomatik yenilenir. App Store ayarlarından yönetebilir veya iptal edebilirsiniz.';

  @override
  String get paywallTermsOfUse => 'Kullanım Koşulları';

  @override
  String get paywallPrivacyPolicy => 'Gizlilik Politikası';

  @override
  String get paywallRestorePurchases => 'Satın Alımları Geri Yükle';

  @override
  String get paywallPurchaseUnavailableTitle => 'Satın Alma Kullanılamıyor';

  @override
  String get paywallPurchaseUnavailableBody =>
      'Satın alma şu anda kullanılamıyor, lütfen daha sonra tekrar deneyin.';

  @override
  String get paywallRestoreSuccess => 'Geri yükleme tamamlandı';

  @override
  String get paywallRestoreNotFound => 'Aktif abonelik bulunamadı';

  @override
  String get homeAllCategory => 'Tümü';

  @override
  String get homeSeeAll => 'Tümünü Gör';

  @override
  String get homeNewBadge => 'YENİ';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count şablon';
  }

  @override
  String get historyTitle => 'Geçmiş';

  @override
  String get historyEmptyTitle => 'Henüz video yok';

  @override
  String get historyEmptySubtitle => 'Oluşturduğun videolar burada görünecek';

  @override
  String get historyStatusCompleted => 'Tamamlandı';

  @override
  String get historyDeleteTitle => 'Videoyu Sil';

  @override
  String get historyDeleteMessage =>
      'Bu video kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get historyDeleteCancel => 'İptal';

  @override
  String get historyDeleteConfirm => 'Sil';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes dk önce';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours saat önce';
  }

  @override
  String get historyTimeYesterday => 'Dün';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days gün önce';
  }

  @override
  String get createVideoTitle => 'Yeni Video Oluştur';

  @override
  String get createVideoModeImage => 'Fotoğraftan Video';

  @override
  String get createVideoModeText => 'Metinden Video';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Videonun nasıl olmasını istediğinizi yazın...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Oluşturmak istediğiniz videoyu detaylıca anlatın...';

  @override
  String get createVideoSelectPhoto => 'Fotoğraf Seç';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Galeri veya kameradan fotoğraf yükle';

  @override
  String get createVideoSourceGallery => 'Galeri';

  @override
  String get createVideoSourceCamera => 'Kamera';

  @override
  String get createVideoSettingAspectRatio => 'En Boy Oranı';

  @override
  String get createVideoSettingQuality => 'Kalite';

  @override
  String get createVideoSettingDuration => 'Süre';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Saniye';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count token';
  }

  @override
  String get createVideoGenerateButton => 'Oluştur';

  @override
  String get generateStepPickPhoto => 'Fotoğraf Seç';

  @override
  String get generateStepConfigure => 'Video Ayarları';

  @override
  String get generateStepGenerating => 'Oluşturuluyor';

  @override
  String get generateStepResult => 'Sonuç';

  @override
  String get generateTemplateSelected => 'Şablon seçildi';

  @override
  String get generateUploadTitle => 'Fotoğrafını Yükle';

  @override
  String get generateUploadSubtitle =>
      'AI video oluşturmak için bir fotoğraf seç';

  @override
  String get generateSourceGallery => 'Galeri';

  @override
  String get generateSourceCamera => 'Kamera';

  @override
  String get generateChangePhoto => 'Değiştir';

  @override
  String get generateSettingQuality => 'Kalite';

  @override
  String get generateSettingDuration => 'Süre';

  @override
  String get generateSettingAspectRatio => 'En Boy Oranı';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Saniye';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Oluştur';

  @override
  String get aiConsentTitle => 'Yapay Zekâ İşlem Onayı';

  @override
  String get aiConsentBody =>
      'Seçtiğiniz görseller, yalnızca bu videoyu oluşturmak için sunucularımıza yüklenecek ve üçüncü taraf yapay zekâ sağlayıcılarıyla paylaşılacaktır. Devam etmek istiyor musunuz?';

  @override
  String get generateProcessingTitle => 'AI Videon Oluşturuluyor';

  @override
  String generateProcessingTemplate(String name) {
    return 'Yapay zeka fotoğrafını analiz ediyor ve\n$name efektini uyguluyor';
  }

  @override
  String get generateProcessingFree =>
      'Yapay zeka fotoğrafını analiz ediyor ve\nvideo oluşturuyor';

  @override
  String get generateProgressAnalyzing => 'Fotoğraf analiz ediliyor...';

  @override
  String get generateProgressApplyingModel => 'AI modeli uygulanıyor...';

  @override
  String get generateProgressRenderingFrames =>
      'Video kareleri oluşturuluyor...';

  @override
  String get generateProgressMerging => 'Video birleştiriliyor...';

  @override
  String get generateProgressFinalTouches => 'Son rötuşlar yapılıyor...';

  @override
  String get generateEtaCompleting => 'Tamamlanıyor...';

  @override
  String get generateEta25 => 'Tahmini 2-5 dakika';

  @override
  String get generateEta13 => 'Tahmini 1-3 dakika kaldı';

  @override
  String get generateEta1 => 'Tahmini 1 dakikadan az';

  @override
  String get generateEtaAlmostDone => 'Neredeyse bitti...';

  @override
  String get generateStepLabelAnalyze => 'Analiz';

  @override
  String get generateStepLabelAiModel => 'AI Model';

  @override
  String get generateStepLabelRender => 'Render';

  @override
  String get generateStepLabelFinish => 'Bitir';

  @override
  String get generateResultTitle => 'Videon Hazır!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return '$name efekti başarıyla uygulandı';
  }

  @override
  String get generateResultSubtitleFree => 'Video başarıyla oluşturuldu';

  @override
  String get generateActionShare => 'Paylaş';

  @override
  String get generateActionFavorite => 'Favori';

  @override
  String get generateActionSave => 'Kaydet';

  @override
  String get generateActionSaving => 'Kaydediliyor';

  @override
  String get generateGoHome => 'Ana Sayfaya Dön';

  @override
  String get generateSavedTitle => 'Kaydedildi!';

  @override
  String get generateSaveFailedTitle => 'Kaydedilemedi';

  @override
  String get generateSavedBody => 'Video galeriye başarıyla kaydedildi';

  @override
  String get generateSaveFailedBody => 'Bir hata oluştu, tekrar deneyin';

  @override
  String get generateOpenPhotos => 'Fotoğraflar\'ı Aç';

  @override
  String get videoDetailTemplateBadge => 'Şablon';

  @override
  String get videoDetailDescription =>
      'Fotoğrafını bu efektle muhteşem bir AI videoya dönüştür';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost jeton';
  }

  @override
  String get videoDetailSwipeHint => 'Kaydır';

  @override
  String get videoDetailCreateButton => 'Bu Şablonla Oluştur';

  @override
  String get favoritesTitle => 'Favoriler';

  @override
  String get favoritesEmptyTitle => 'Henüz favori yok';

  @override
  String get favoritesEmptySubtitle =>
      'Şablonları kaydetmek için yer imi ikonuna dokun';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsUpgradeToPremium => 'Premium\'a Yükselt';

  @override
  String get settingsUpgradeSubtitle => 'Premium özelliklere erişin';

  @override
  String get settingsSectionGeneral => 'Genel';

  @override
  String get settingsRestorePurchases => 'Satın Alımları Geri Yükle';

  @override
  String get settingsRateApp => 'Uygulamayı Değerlendir';

  @override
  String get settingsShareApp => 'Uygulamayı Paylaş';

  @override
  String get settingsSupport => 'Destek';

  @override
  String get settingsSectionLegal => 'Yasal';

  @override
  String get settingsPrivacyPolicy => 'Gizlilik Politikası';

  @override
  String get settingsTermsOfUse => 'Kullanım Koşulları';

  @override
  String get tokenShopTitle => 'Ekstra ';

  @override
  String get tokenShopTitleHighlight => 'Token';

  @override
  String get tokenShopSubtitle => 'Daha Fazla Video Oluştur';

  @override
  String tokenShopBalance(int count) {
    return 'Bakiye: $count token';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Token';
  }

  @override
  String get tokenShopPopularBadge => 'Popüler';

  @override
  String tokenShopBuyButton(String price) {
    return 'Satın Al  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Tek seferlik ödeme';

  @override
  String get tokenShopSuccessTitle => 'Başarılı';

  @override
  String get tokenShopSuccessBody => 'Token\'lar hesabınıza eklendi!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Satın Alma Başarısız';

  @override
  String get tokenShopPurchaseUnavailable =>
      'Satın alma şu anda kullanılamıyor, lütfen daha sonra tekrar deneyin';

  @override
  String get commonOk => 'Tamam';

  @override
  String get commonRetry => 'Tekrar Dene';

  @override
  String get errorConnectionTimeout => 'Bağlantı zaman aşımına uğradı';

  @override
  String get errorNoInternet => 'İnternet bağlantısı yok';

  @override
  String get errorRequestCancelled => 'İstek iptal edildi';

  @override
  String get errorTooManyRequests =>
      'Çok fazla istek gönderdiniz, lütfen biraz bekleyin';

  @override
  String get errorGeneric => 'Bir hata oluştu';

  @override
  String get errorUnexpected => 'Beklenmeyen bir hata oluştu';

  @override
  String get errorVideoCreationFailed => 'Video oluşturulamadı';

  @override
  String get errorVideoLoadFailed => 'Video yüklenemedi';

  @override
  String progressPercent(int value) {
    return '%$value';
  }

  @override
  String get forceUpdateTitle => 'Güncelleme Gerekli';

  @override
  String get forceUpdateBody =>
      'Önemli iyileştirmeler içeren yeni bir sürüm mevcut. Devam etmek için lütfen güncelleyin.';

  @override
  String get forceUpdateButton => 'Şimdi Güncelle';
}
