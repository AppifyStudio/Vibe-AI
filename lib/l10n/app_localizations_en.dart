// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Turn your photos into AI videos in seconds! 🎬 Try it now with Vidova:';

  @override
  String get categoryTrending => 'Trending';

  @override
  String get categoryFun => 'Fun';

  @override
  String get categoryLifestyle => 'Lifestyle';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Dance';

  @override
  String get categoryProduct => 'Product';

  @override
  String get categoryHoliday => 'Holiday';

  @override
  String get splashSubtitle => 'Photo to Video Maker';

  @override
  String get onboardSlide1Title => 'Viral Baby Dances';

  @override
  String get onboardSlide1Description =>
      'Create adorable videos with millions of views';

  @override
  String get onboardSlide2Title => 'Bring Memories to Life';

  @override
  String get onboardSlide2Description =>
      'Transform old photos into realistic videos';

  @override
  String get onboardSlide3Title => 'Miniature World';

  @override
  String get onboardSlide3Description =>
      'Turn everything into a tiny LEGO-like world';

  @override
  String get onboardSlide4Title => 'Ghibli World';

  @override
  String get onboardSlide4Description =>
      'Transform yourself into an anime character';

  @override
  String get onboardButtonContinue => 'Continue';

  @override
  String get onboardButtonStart => 'Get Started';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Unlock All Features';

  @override
  String get paywallFeatureTemplates => '100+ Templates';

  @override
  String get paywallFeatureTrends => 'Viral Trends';

  @override
  String get paywallFeatureProcessing => 'Fast Processing';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Tokens';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Weekly';

  @override
  String get paywallPlanWeeklySubtitle => 'Auto-renewable';

  @override
  String get paywallPlanYearlyTitle => 'Yearly';

  @override
  String get paywallPlanMonthlyTitle => 'Monthly';

  @override
  String get paywallPlanMonthlySubtitle => 'Save 50%  ·  Auto-renewable';

  @override
  String get paywallPlanYearlySubtitle => 'Save 75%  ·  Auto-renewable';

  @override
  String get paywallBestOffer => 'Best Offer';

  @override
  String get paywallPopular => 'Popular';

  @override
  String get paywallContinueButton => 'Continue';

  @override
  String get paywallRenewalDisclosure =>
      'Renews automatically until canceled. Manage or cancel in App Store settings.';

  @override
  String get paywallTermsOfUse => 'Terms of Use';

  @override
  String get paywallPrivacyPolicy => 'Privacy Policy';

  @override
  String get paywallRestorePurchases => 'Restore Purchases';

  @override
  String get paywallPurchaseUnavailableTitle => 'Purchase Unavailable';

  @override
  String get paywallPurchaseUnavailableBody =>
      'Purchase is currently unavailable, please try again later.';

  @override
  String get paywallRestoreSuccess => 'Restore completed';

  @override
  String get paywallRestoreNotFound => 'No active subscription found';

  @override
  String get homeAllCategory => 'All';

  @override
  String get homeSeeAll => 'See All';

  @override
  String get homeNewBadge => 'NEW';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count templates';
  }

  @override
  String get historyTitle => 'History';

  @override
  String get historyEmptyTitle => 'No Videos Yet';

  @override
  String get historyEmptySubtitle => 'Videos you create will appear here';

  @override
  String get historyStatusCompleted => 'Completed';

  @override
  String get historyDeleteTitle => 'Delete Video';

  @override
  String get historyDeleteMessage =>
      'This video will be permanently deleted. This action cannot be undone.';

  @override
  String get historyDeleteCancel => 'Cancel';

  @override
  String get historyDeleteConfirm => 'Delete';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes min ago';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours hr ago';
  }

  @override
  String get historyTimeYesterday => 'Yesterday';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days days ago';
  }

  @override
  String get createVideoTitle => 'Create New Video';

  @override
  String get createVideoModeImage => 'Image to Video';

  @override
  String get createVideoModeText => 'Text to Video';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Describe how you want the video to look...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Describe the video you want to create in detail...';

  @override
  String get createVideoSelectPhoto => 'Select Photo';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Upload a photo from gallery or camera';

  @override
  String get createVideoSourceGallery => 'Gallery';

  @override
  String get createVideoSourceCamera => 'Camera';

  @override
  String get createVideoSettingAspectRatio => 'Aspect Ratio';

  @override
  String get createVideoSettingQuality => 'Quality';

  @override
  String get createVideoSettingDuration => 'Duration';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Seconds';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count tokens';
  }

  @override
  String get createVideoGenerateButton => 'Create';

  @override
  String get generateStepPickPhoto => 'Select Photo';

  @override
  String get generateStepConfigure => 'Video Settings';

  @override
  String get generateStepGenerating => 'Creating';

  @override
  String get generateStepResult => 'Result';

  @override
  String get generateTemplateSelected => 'Template selected';

  @override
  String get generateUploadTitle => 'Upload Your Photo';

  @override
  String get generateUploadSubtitle => 'Select a photo to create an AI video';

  @override
  String get generateSourceGallery => 'Gallery';

  @override
  String get generateSourceCamera => 'Camera';

  @override
  String get generateChangePhoto => 'Change';

  @override
  String get generateSettingQuality => 'Quality';

  @override
  String get generateSettingDuration => 'Duration';

  @override
  String get generateSettingAspectRatio => 'Aspect Ratio';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Seconds';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Create';

  @override
  String get aiConsentTitle => 'Confirm AI Processing';

  @override
  String get aiConsentBody =>
      'Your selected images will be uploaded to our servers and shared with third-party AI providers only to generate this video. Do you want to continue?';

  @override
  String get generateProcessingTitle => 'Creating Your AI Video';

  @override
  String generateProcessingTemplate(String name) {
    return 'AI is analyzing your photo and applying the\n$name effect';
  }

  @override
  String get generateProcessingFree =>
      'AI is analyzing your photo and\ncreating the video';

  @override
  String get generateProgressAnalyzing => 'Analyzing photo...';

  @override
  String get generateProgressApplyingModel => 'Applying AI model...';

  @override
  String get generateProgressRenderingFrames => 'Rendering video frames...';

  @override
  String get generateProgressMerging => 'Merging video...';

  @override
  String get generateProgressFinalTouches => 'Final touches...';

  @override
  String get generateEtaCompleting => 'Completing...';

  @override
  String get generateEta25 => 'Estimated 2-5 minutes';

  @override
  String get generateEta13 => 'Estimated 1-3 minutes remaining';

  @override
  String get generateEta1 => 'Less than 1 minute remaining';

  @override
  String get generateEtaAlmostDone => 'Almost done...';

  @override
  String get generateStepLabelAnalyze => 'Analyze';

  @override
  String get generateStepLabelAiModel => 'AI Model';

  @override
  String get generateStepLabelRender => 'Render';

  @override
  String get generateStepLabelFinish => 'Finish';

  @override
  String get generateResultTitle => 'Your Video is Ready!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return '$name effect successfully applied';
  }

  @override
  String get generateResultSubtitleFree => 'Video created successfully';

  @override
  String get generateActionShare => 'Share';

  @override
  String get generateActionFavorite => 'Favorite';

  @override
  String get generateActionSave => 'Save';

  @override
  String get generateActionSaving => 'Saving';

  @override
  String get generateGoHome => 'Go to Home';

  @override
  String get generateSavedTitle => 'Saved!';

  @override
  String get generateSaveFailedTitle => 'Could Not Save';

  @override
  String get generateSavedBody => 'Video saved to gallery successfully';

  @override
  String get generateSaveFailedBody => 'An error occurred, please try again';

  @override
  String get generateOpenPhotos => 'Open Photos';

  @override
  String get videoDetailTemplateBadge => 'Template';

  @override
  String get videoDetailDescription =>
      'Transform your photo into a stunning AI video with this effect';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost tokens';
  }

  @override
  String get videoDetailSwipeHint => 'Swipe';

  @override
  String get videoDetailCreateButton => 'Create with This Template';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmptyTitle => 'No Favorites Yet';

  @override
  String get favoritesEmptySubtitle =>
      'Tap the bookmark icon to save templates';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsUpgradeToPremium => 'Upgrade to Premium';

  @override
  String get settingsUpgradeSubtitle => 'Access premium features';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsRestorePurchases => 'Restore Purchases';

  @override
  String get settingsRateApp => 'Rate App';

  @override
  String get settingsShareApp => 'Share App';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsSectionLegal => 'Legal';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsTermsOfUse => 'Terms of Use';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Tokens';

  @override
  String get tokenShopSubtitle => 'Create More Videos';

  @override
  String tokenShopBalance(int count) {
    return 'Balance: $count tokens';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Tokens';
  }

  @override
  String get tokenShopPopularBadge => 'Popular';

  @override
  String tokenShopBuyButton(String price) {
    return 'Buy Now  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'One-time payment';

  @override
  String get tokenShopSuccessTitle => 'Success';

  @override
  String get tokenShopSuccessBody => 'Tokens added to your account!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Purchase Failed';

  @override
  String get tokenShopPurchaseUnavailable =>
      'Purchase is currently unavailable, please try again later';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Retry';

  @override
  String get errorConnectionTimeout => 'Connection timed out';

  @override
  String get errorNoInternet => 'No internet connection';

  @override
  String get errorRequestCancelled => 'Request cancelled';

  @override
  String get errorTooManyRequests => 'Too many requests, please wait a moment';

  @override
  String get errorGeneric => 'An error occurred';

  @override
  String get errorUnexpected => 'An unexpected error occurred';

  @override
  String get errorVideoCreationFailed => 'Video could not be created';

  @override
  String get errorVideoLoadFailed => 'Video could not be loaded';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Update Required';

  @override
  String get forceUpdateBody =>
      'A new version is available with important improvements. Please update to continue.';

  @override
  String get forceUpdateButton => 'Update Now';
}
