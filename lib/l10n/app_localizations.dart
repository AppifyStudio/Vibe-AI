import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Vidova'**
  String get appTitle;

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Turn your photos into AI videos in seconds! 🎬 Try it now with Vidova:'**
  String get shareAppMessage;

  /// No description provided for @categoryTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get categoryTrending;

  /// No description provided for @categoryFun.
  ///
  /// In en, this message translates to:
  /// **'Fun'**
  String get categoryFun;

  /// No description provided for @categoryLifestyle.
  ///
  /// In en, this message translates to:
  /// **'Lifestyle'**
  String get categoryLifestyle;

  /// No description provided for @category3d.
  ///
  /// In en, this message translates to:
  /// **'3D'**
  String get category3d;

  /// No description provided for @categoryDance.
  ///
  /// In en, this message translates to:
  /// **'Dance'**
  String get categoryDance;

  /// No description provided for @categoryProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get categoryProduct;

  /// No description provided for @categoryHoliday.
  ///
  /// In en, this message translates to:
  /// **'Holiday'**
  String get categoryHoliday;

  /// No description provided for @splashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Photo to Video Maker'**
  String get splashSubtitle;

  /// No description provided for @onboardSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Viral Baby Dances'**
  String get onboardSlide1Title;

  /// No description provided for @onboardSlide1Description.
  ///
  /// In en, this message translates to:
  /// **'Create adorable videos with millions of views'**
  String get onboardSlide1Description;

  /// No description provided for @onboardSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Bring Memories to Life'**
  String get onboardSlide2Title;

  /// No description provided for @onboardSlide2Description.
  ///
  /// In en, this message translates to:
  /// **'Transform old photos into realistic videos'**
  String get onboardSlide2Description;

  /// No description provided for @onboardSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Miniature World'**
  String get onboardSlide3Title;

  /// No description provided for @onboardSlide3Description.
  ///
  /// In en, this message translates to:
  /// **'Turn everything into a tiny LEGO-like world'**
  String get onboardSlide3Description;

  /// No description provided for @onboardSlide4Title.
  ///
  /// In en, this message translates to:
  /// **'Ghibli World'**
  String get onboardSlide4Title;

  /// No description provided for @onboardSlide4Description.
  ///
  /// In en, this message translates to:
  /// **'Transform yourself into an anime character'**
  String get onboardSlide4Description;

  /// No description provided for @onboardButtonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardButtonContinue;

  /// No description provided for @onboardButtonStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get onboardButtonStart;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Vidova '**
  String get paywallTitle;

  /// No description provided for @paywallTitleHighlight.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get paywallTitleHighlight;

  /// No description provided for @paywallSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock All Features'**
  String get paywallSubtitle;

  /// No description provided for @paywallFeatureTemplates.
  ///
  /// In en, this message translates to:
  /// **'100+ Templates'**
  String get paywallFeatureTemplates;

  /// No description provided for @paywallFeatureTrends.
  ///
  /// In en, this message translates to:
  /// **'Viral Trends'**
  String get paywallFeatureTrends;

  /// No description provided for @paywallFeatureProcessing.
  ///
  /// In en, this message translates to:
  /// **'Fast Processing'**
  String get paywallFeatureProcessing;

  /// No description provided for @paywallFeatureTokens.
  ///
  /// In en, this message translates to:
  /// **'{count} Tokens'**
  String paywallFeatureTokens(int count);

  /// No description provided for @paywallPlanWeeklyTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get paywallPlanWeeklyTitle;

  /// No description provided for @paywallPlanWeeklySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-renewable'**
  String get paywallPlanWeeklySubtitle;

  /// No description provided for @paywallPlanYearlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get paywallPlanYearlyTitle;

  /// No description provided for @paywallPlanMonthlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get paywallPlanMonthlyTitle;

  /// No description provided for @paywallPlanMonthlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save 50%  ·  Auto-renewable'**
  String get paywallPlanMonthlySubtitle;

  /// No description provided for @paywallPlanYearlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save 75%  ·  Auto-renewable'**
  String get paywallPlanYearlySubtitle;

  /// No description provided for @paywallBestOffer.
  ///
  /// In en, this message translates to:
  /// **'Best Offer'**
  String get paywallBestOffer;

  /// No description provided for @paywallPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get paywallPopular;

  /// No description provided for @paywallContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get paywallContinueButton;

  /// No description provided for @paywallRenewalDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Renews automatically until canceled. Manage or cancel in App Store settings.'**
  String get paywallRenewalDisclosure;

  /// No description provided for @paywallTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get paywallTermsOfUse;

  /// No description provided for @paywallPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get paywallPrivacyPolicy;

  /// No description provided for @paywallRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get paywallRestorePurchases;

  /// No description provided for @paywallPurchaseUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Unavailable'**
  String get paywallPurchaseUnavailableTitle;

  /// No description provided for @paywallPurchaseUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'Purchase is currently unavailable, please try again later.'**
  String get paywallPurchaseUnavailableBody;

  /// No description provided for @paywallRestoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Restore completed'**
  String get paywallRestoreSuccess;

  /// No description provided for @paywallRestoreNotFound.
  ///
  /// In en, this message translates to:
  /// **'No active subscription found'**
  String get paywallRestoreNotFound;

  /// No description provided for @homeAllCategory.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get homeAllCategory;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get homeSeeAll;

  /// No description provided for @homeNewBadge.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get homeNewBadge;

  /// No description provided for @categoryDetailTemplateCount.
  ///
  /// In en, this message translates to:
  /// **'{count} templates'**
  String categoryDetailTemplateCount(int count);

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Videos Yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Videos you create will appear here'**
  String get historyEmptySubtitle;

  /// No description provided for @historyStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get historyStatusCompleted;

  /// No description provided for @historyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Video'**
  String get historyDeleteTitle;

  /// No description provided for @historyDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This video will be permanently deleted. This action cannot be undone.'**
  String get historyDeleteMessage;

  /// No description provided for @historyDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get historyDeleteCancel;

  /// No description provided for @historyDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get historyDeleteConfirm;

  /// No description provided for @historyTimeMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min ago'**
  String historyTimeMinutesAgo(int minutes);

  /// No description provided for @historyTimeHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr ago'**
  String historyTimeHoursAgo(int hours);

  /// No description provided for @historyTimeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get historyTimeYesterday;

  /// No description provided for @historyTimeDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days} days ago'**
  String historyTimeDaysAgo(int days);

  /// No description provided for @createVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New Video'**
  String get createVideoTitle;

  /// No description provided for @createVideoModeImage.
  ///
  /// In en, this message translates to:
  /// **'Image to Video'**
  String get createVideoModeImage;

  /// No description provided for @createVideoModeText.
  ///
  /// In en, this message translates to:
  /// **'Text to Video'**
  String get createVideoModeText;

  /// No description provided for @createVideoPromptOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Prompt'**
  String get createVideoPromptOptionalLabel;

  /// No description provided for @createVideoPromptOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Describe how you want the video to look...'**
  String get createVideoPromptOptionalHint;

  /// No description provided for @createVideoPromptLabel.
  ///
  /// In en, this message translates to:
  /// **'Prompt'**
  String get createVideoPromptLabel;

  /// No description provided for @createVideoPromptHint.
  ///
  /// In en, this message translates to:
  /// **'Describe the video you want to create in detail...'**
  String get createVideoPromptHint;

  /// No description provided for @createVideoSelectPhoto.
  ///
  /// In en, this message translates to:
  /// **'Select Photo'**
  String get createVideoSelectPhoto;

  /// No description provided for @createVideoSelectPhotoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload a photo from gallery or camera'**
  String get createVideoSelectPhotoSubtitle;

  /// No description provided for @createVideoSourceGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get createVideoSourceGallery;

  /// No description provided for @createVideoSourceCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get createVideoSourceCamera;

  /// No description provided for @createVideoSettingAspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect Ratio'**
  String get createVideoSettingAspectRatio;

  /// No description provided for @createVideoSettingQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get createVideoSettingQuality;

  /// No description provided for @createVideoSettingDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get createVideoSettingDuration;

  /// No description provided for @createVideoDurationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} Seconds'**
  String createVideoDurationSeconds(String seconds);

  /// No description provided for @createVideoTokenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tokens'**
  String createVideoTokenCount(int count);

  /// No description provided for @createVideoGenerateButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get createVideoGenerateButton;

  /// No description provided for @generateStepPickPhoto.
  ///
  /// In en, this message translates to:
  /// **'Select Photo'**
  String get generateStepPickPhoto;

  /// No description provided for @generateStepConfigure.
  ///
  /// In en, this message translates to:
  /// **'Video Settings'**
  String get generateStepConfigure;

  /// No description provided for @generateStepGenerating.
  ///
  /// In en, this message translates to:
  /// **'Creating'**
  String get generateStepGenerating;

  /// No description provided for @generateStepResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get generateStepResult;

  /// No description provided for @generateTemplateSelected.
  ///
  /// In en, this message translates to:
  /// **'Template selected'**
  String get generateTemplateSelected;

  /// No description provided for @generateUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload Your Photo'**
  String get generateUploadTitle;

  /// No description provided for @generateUploadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select a photo to create an AI video'**
  String get generateUploadSubtitle;

  /// No description provided for @generateSourceGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get generateSourceGallery;

  /// No description provided for @generateSourceCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get generateSourceCamera;

  /// No description provided for @generateChangePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get generateChangePhoto;

  /// No description provided for @generateSettingQuality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get generateSettingQuality;

  /// No description provided for @generateSettingDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get generateSettingDuration;

  /// No description provided for @generateSettingAspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Aspect Ratio'**
  String get generateSettingAspectRatio;

  /// No description provided for @generateDurationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} Seconds'**
  String generateDurationSeconds(String seconds);

  /// No description provided for @generateTokenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} token'**
  String generateTokenCount(int count);

  /// No description provided for @generateCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get generateCreateButton;

  /// No description provided for @aiConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm AI Processing'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Your selected images will be uploaded to our servers and shared with third-party AI providers only to generate this video. Do you want to continue?'**
  String get aiConsentBody;

  /// No description provided for @generateProcessingTitle.
  ///
  /// In en, this message translates to:
  /// **'Creating Your AI Video'**
  String get generateProcessingTitle;

  /// No description provided for @generateProcessingTemplate.
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your photo and applying the\n{name} effect'**
  String generateProcessingTemplate(String name);

  /// No description provided for @generateProcessingFree.
  ///
  /// In en, this message translates to:
  /// **'AI is analyzing your photo and\ncreating the video'**
  String get generateProcessingFree;

  /// No description provided for @generateProgressAnalyzing.
  ///
  /// In en, this message translates to:
  /// **'Analyzing photo...'**
  String get generateProgressAnalyzing;

  /// No description provided for @generateProgressApplyingModel.
  ///
  /// In en, this message translates to:
  /// **'Applying AI model...'**
  String get generateProgressApplyingModel;

  /// No description provided for @generateProgressRenderingFrames.
  ///
  /// In en, this message translates to:
  /// **'Rendering video frames...'**
  String get generateProgressRenderingFrames;

  /// No description provided for @generateProgressMerging.
  ///
  /// In en, this message translates to:
  /// **'Merging video...'**
  String get generateProgressMerging;

  /// No description provided for @generateProgressFinalTouches.
  ///
  /// In en, this message translates to:
  /// **'Final touches...'**
  String get generateProgressFinalTouches;

  /// No description provided for @generateEtaCompleting.
  ///
  /// In en, this message translates to:
  /// **'Completing...'**
  String get generateEtaCompleting;

  /// No description provided for @generateEta25.
  ///
  /// In en, this message translates to:
  /// **'Estimated 2-5 minutes'**
  String get generateEta25;

  /// No description provided for @generateEta13.
  ///
  /// In en, this message translates to:
  /// **'Estimated 1-3 minutes remaining'**
  String get generateEta13;

  /// No description provided for @generateEta1.
  ///
  /// In en, this message translates to:
  /// **'Less than 1 minute remaining'**
  String get generateEta1;

  /// No description provided for @generateEtaAlmostDone.
  ///
  /// In en, this message translates to:
  /// **'Almost done...'**
  String get generateEtaAlmostDone;

  /// No description provided for @generateStepLabelAnalyze.
  ///
  /// In en, this message translates to:
  /// **'Analyze'**
  String get generateStepLabelAnalyze;

  /// No description provided for @generateStepLabelAiModel.
  ///
  /// In en, this message translates to:
  /// **'AI Model'**
  String get generateStepLabelAiModel;

  /// No description provided for @generateStepLabelRender.
  ///
  /// In en, this message translates to:
  /// **'Render'**
  String get generateStepLabelRender;

  /// No description provided for @generateStepLabelFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get generateStepLabelFinish;

  /// No description provided for @generateResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Video is Ready!'**
  String get generateResultTitle;

  /// No description provided for @generateResultSubtitleTemplate.
  ///
  /// In en, this message translates to:
  /// **'{name} effect successfully applied'**
  String generateResultSubtitleTemplate(String name);

  /// No description provided for @generateResultSubtitleFree.
  ///
  /// In en, this message translates to:
  /// **'Video created successfully'**
  String get generateResultSubtitleFree;

  /// No description provided for @generateActionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get generateActionShare;

  /// No description provided for @generateActionFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get generateActionFavorite;

  /// No description provided for @generateActionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get generateActionSave;

  /// No description provided for @generateActionSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get generateActionSaving;

  /// No description provided for @generateGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get generateGoHome;

  /// No description provided for @generateSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved!'**
  String get generateSavedTitle;

  /// No description provided for @generateSaveFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could Not Save'**
  String get generateSaveFailedTitle;

  /// No description provided for @generateSavedBody.
  ///
  /// In en, this message translates to:
  /// **'Video saved to gallery successfully'**
  String get generateSavedBody;

  /// No description provided for @generateSaveFailedBody.
  ///
  /// In en, this message translates to:
  /// **'An error occurred, please try again'**
  String get generateSaveFailedBody;

  /// No description provided for @generateOpenPhotos.
  ///
  /// In en, this message translates to:
  /// **'Open Photos'**
  String get generateOpenPhotos;

  /// No description provided for @videoDetailTemplateBadge.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get videoDetailTemplateBadge;

  /// No description provided for @videoDetailDescription.
  ///
  /// In en, this message translates to:
  /// **'Transform your photo into a stunning AI video with this effect'**
  String get videoDetailDescription;

  /// No description provided for @videoDetailTokenCost.
  ///
  /// In en, this message translates to:
  /// **'{cost} tokens'**
  String videoDetailTokenCost(int cost);

  /// No description provided for @videoDetailSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe'**
  String get videoDetailSwipeHint;

  /// No description provided for @videoDetailCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create with This Template'**
  String get videoDetailCreateButton;

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No Favorites Yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark icon to save templates'**
  String get favoritesEmptySubtitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsUpgradeToPremium.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get settingsUpgradeToPremium;

  /// No description provided for @settingsUpgradeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Access premium features'**
  String get settingsUpgradeSubtitle;

  /// No description provided for @settingsSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsSectionGeneral;

  /// No description provided for @settingsRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get settingsRestorePurchases;

  /// No description provided for @settingsRateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App'**
  String get settingsRateApp;

  /// No description provided for @settingsShareApp.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get settingsShareApp;

  /// No description provided for @settingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsSectionLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get settingsSectionLegal;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsTermsOfUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settingsTermsOfUse;

  /// No description provided for @tokenShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Extra '**
  String get tokenShopTitle;

  /// No description provided for @tokenShopTitleHighlight.
  ///
  /// In en, this message translates to:
  /// **'Tokens'**
  String get tokenShopTitleHighlight;

  /// No description provided for @tokenShopSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create More Videos'**
  String get tokenShopSubtitle;

  /// No description provided for @tokenShopBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance: {count} tokens'**
  String tokenShopBalance(int count);

  /// No description provided for @tokenShopTokenCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Tokens'**
  String tokenShopTokenCount(int count);

  /// No description provided for @tokenShopPopularBadge.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get tokenShopPopularBadge;

  /// No description provided for @tokenShopBuyButton.
  ///
  /// In en, this message translates to:
  /// **'Buy Now  ·  {price}'**
  String tokenShopBuyButton(String price);

  /// No description provided for @tokenShopOneTimePayment.
  ///
  /// In en, this message translates to:
  /// **'One-time payment'**
  String get tokenShopOneTimePayment;

  /// No description provided for @tokenShopSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get tokenShopSuccessTitle;

  /// No description provided for @tokenShopSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'Tokens added to your account!'**
  String get tokenShopSuccessBody;

  /// No description provided for @tokenShopPurchaseFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Failed'**
  String get tokenShopPurchaseFailedTitle;

  /// No description provided for @tokenShopPurchaseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Purchase is currently unavailable, please try again later'**
  String get tokenShopPurchaseUnavailable;

  /// No description provided for @commonOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get commonOk;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @errorConnectionTimeout.
  ///
  /// In en, this message translates to:
  /// **'Connection timed out'**
  String get errorConnectionTimeout;

  /// No description provided for @errorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get errorNoInternet;

  /// No description provided for @errorRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get errorRequestCancelled;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests, please wait a moment'**
  String get errorTooManyRequests;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorGeneric;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get errorUnexpected;

  /// No description provided for @errorVideoCreationFailed.
  ///
  /// In en, this message translates to:
  /// **'Video could not be created'**
  String get errorVideoCreationFailed;

  /// No description provided for @errorVideoLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Video could not be loaded'**
  String get errorVideoLoadFailed;

  /// No description provided for @progressPercent.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String progressPercent(int value);

  /// No description provided for @forceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Required'**
  String get forceUpdateTitle;

  /// No description provided for @forceUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'A new version is available with important improvements. Please update to continue.'**
  String get forceUpdateBody;

  /// No description provided for @forceUpdateButton.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get forceUpdateButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'id',
    'it',
    'ja',
    'ko',
    'pt',
    'ru',
    'tr',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
