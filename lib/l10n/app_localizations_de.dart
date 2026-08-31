// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Verwandle deine Fotos in Sekunden in KI-Videos! 🎬 Jetzt mit Vidova ausprobieren:';

  @override
  String get categoryTrending => 'Angesagt';

  @override
  String get categoryFun => 'Spaß';

  @override
  String get categoryLifestyle => 'Lifestyle';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Tanz';

  @override
  String get categoryProduct => 'Produkt';

  @override
  String get categoryHoliday => 'Feiertage';

  @override
  String get splashSubtitle => 'Foto-zu-Video-Generator';

  @override
  String get onboardSlide1Title => 'Virale Baby-Tänze';

  @override
  String get onboardSlide1Description =>
      'Erstelle süße Videos mit Millionen von Aufrufen';

  @override
  String get onboardSlide2Title => 'Erinnerungen zum Leben erwecken';

  @override
  String get onboardSlide2Description =>
      'Verwandle alte Fotos in realistische Videos';

  @override
  String get onboardSlide3Title => 'Miniaturwelt';

  @override
  String get onboardSlide3Description =>
      'Verwandle alles in eine kleine LEGO-artige Welt';

  @override
  String get onboardSlide4Title => 'Ghibli-Welt';

  @override
  String get onboardSlide4Description => 'Verwandle dich in eine Anime-Figur';

  @override
  String get onboardButtonContinue => 'Weiter';

  @override
  String get onboardButtonStart => 'Los geht\'s';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Alle Funktionen freischalten';

  @override
  String get paywallFeatureTemplates => '100+ Vorlagen';

  @override
  String get paywallFeatureTrends => 'Virale Trends';

  @override
  String get paywallFeatureProcessing => 'Schnelle Verarbeitung';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Tokens';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Wöchentlich';

  @override
  String get paywallPlanWeeklySubtitle => 'Automatisch verlängerbar';

  @override
  String get paywallPlanYearlyTitle => 'Jährlich';

  @override
  String get paywallPlanMonthlyTitle => 'Monatlich';

  @override
  String get paywallPlanMonthlySubtitle =>
      '50 % sparen  ·  Automatisch verlängerbar';

  @override
  String get paywallPlanYearlySubtitle =>
      '75 % sparen  ·  Automatisch verlängerbar';

  @override
  String get paywallBestOffer => 'Bestes Angebot';

  @override
  String get paywallPopular => 'Beliebt';

  @override
  String get paywallContinueButton => 'Weiter';

  @override
  String get paywallRenewalDisclosure =>
      'Verlängert sich automatisch bis zur Kündigung. Verwaltung oder Kündigung in den App Store-Einstellungen.';

  @override
  String get paywallTermsOfUse => 'Nutzungsbedingungen';

  @override
  String get paywallPrivacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get paywallRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get paywallPurchaseUnavailableTitle => 'Kauf nicht verfügbar';

  @override
  String get paywallPurchaseUnavailableBody =>
      'Der Kauf ist derzeit nicht möglich, bitte versuche es später erneut.';

  @override
  String get paywallRestoreSuccess => 'Wiederherstellung abgeschlossen';

  @override
  String get paywallRestoreNotFound => 'Kein aktives Abo gefunden';

  @override
  String get homeAllCategory => 'Alle';

  @override
  String get homeSeeAll => 'Alle ansehen';

  @override
  String get homeNewBadge => 'NEU';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count Vorlagen';
  }

  @override
  String get historyTitle => 'Verlauf';

  @override
  String get historyEmptyTitle => 'Noch keine Videos';

  @override
  String get historyEmptySubtitle => 'Erstellte Videos werden hier angezeigt';

  @override
  String get historyStatusCompleted => 'Fertig';

  @override
  String get historyDeleteTitle => 'Video löschen';

  @override
  String get historyDeleteMessage =>
      'Dieses Video wird dauerhaft gelöscht. Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get historyDeleteCancel => 'Abbrechen';

  @override
  String get historyDeleteConfirm => 'Löschen';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String get historyTimeYesterday => 'Gestern';

  @override
  String historyTimeDaysAgo(int days) {
    return 'vor $days Tagen';
  }

  @override
  String get createVideoTitle => 'Neues Video erstellen';

  @override
  String get createVideoModeImage => 'Bild zu Video';

  @override
  String get createVideoModeText => 'Text zu Video';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Beschreibe, wie das Video aussehen soll...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Beschreibe das gewünschte Video im Detail...';

  @override
  String get createVideoSelectPhoto => 'Foto auswählen';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Lade ein Foto aus der Galerie oder Kamera hoch';

  @override
  String get createVideoSourceGallery => 'Galerie';

  @override
  String get createVideoSourceCamera => 'Kamera';

  @override
  String get createVideoSettingAspectRatio => 'Seitenverhältnis';

  @override
  String get createVideoSettingQuality => 'Qualität';

  @override
  String get createVideoSettingDuration => 'Dauer';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Sekunden';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count Tokens';
  }

  @override
  String get createVideoGenerateButton => 'Erstellen';

  @override
  String get generateStepPickPhoto => 'Foto auswählen';

  @override
  String get generateStepConfigure => 'Video-Einstellungen';

  @override
  String get generateStepGenerating => 'Wird erstellt';

  @override
  String get generateStepResult => 'Ergebnis';

  @override
  String get generateTemplateSelected => 'Vorlage ausgewählt';

  @override
  String get generateUploadTitle => 'Lade dein Foto hoch';

  @override
  String get generateUploadSubtitle =>
      'Wähle ein Foto, um ein KI-Video zu erstellen';

  @override
  String get generateSourceGallery => 'Galerie';

  @override
  String get generateSourceCamera => 'Kamera';

  @override
  String get generateChangePhoto => 'Ändern';

  @override
  String get generateSettingQuality => 'Qualität';

  @override
  String get generateSettingDuration => 'Dauer';

  @override
  String get generateSettingAspectRatio => 'Seitenverhältnis';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Sekunden';
  }

  @override
  String generateTokenCount(int count) {
    return '$count Token';
  }

  @override
  String get generateCreateButton => 'Erstellen';

  @override
  String get aiConsentTitle => 'KI-Verarbeitung bestätigen';

  @override
  String get aiConsentBody =>
      'Deine ausgewählten Bilder werden auf unsere Server hochgeladen und nur zur Erstellung dieses Videos mit externen KI-Anbietern geteilt. Möchtest du fortfahren?';

  @override
  String get generateProcessingTitle => 'Dein KI-Video wird erstellt';

  @override
  String generateProcessingTemplate(String name) {
    return 'Die KI analysiert dein Foto und wendet den\n$name-Effekt an';
  }

  @override
  String get generateProcessingFree =>
      'Die KI analysiert dein Foto und\nerstellt das Video';

  @override
  String get generateProgressAnalyzing => 'Foto wird analysiert...';

  @override
  String get generateProgressApplyingModel => 'KI-Modell wird angewendet...';

  @override
  String get generateProgressRenderingFrames =>
      'Video-Frames werden gerendert...';

  @override
  String get generateProgressMerging => 'Video wird zusammengeführt...';

  @override
  String get generateProgressFinalTouches => 'Letzte Feinschliffe...';

  @override
  String get generateEtaCompleting => 'Wird abgeschlossen...';

  @override
  String get generateEta25 => 'Geschätzt 2–5 Minuten';

  @override
  String get generateEta13 => 'Geschätzt noch 1–3 Minuten';

  @override
  String get generateEta1 => 'Weniger als 1 Minute verbleibend';

  @override
  String get generateEtaAlmostDone => 'Fast fertig...';

  @override
  String get generateStepLabelAnalyze => 'Analyse';

  @override
  String get generateStepLabelAiModel => 'KI-Modell';

  @override
  String get generateStepLabelRender => 'Rendern';

  @override
  String get generateStepLabelFinish => 'Fertig';

  @override
  String get generateResultTitle => 'Dein Video ist fertig!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return '$name-Effekt erfolgreich angewendet';
  }

  @override
  String get generateResultSubtitleFree => 'Video erfolgreich erstellt';

  @override
  String get generateActionShare => 'Teilen';

  @override
  String get generateActionFavorite => 'Favorit';

  @override
  String get generateActionSave => 'Speichern';

  @override
  String get generateActionSaving => 'Wird gespeichert';

  @override
  String get generateGoHome => 'Zur Startseite';

  @override
  String get generateSavedTitle => 'Gespeichert!';

  @override
  String get generateSaveFailedTitle => 'Speichern fehlgeschlagen';

  @override
  String get generateSavedBody =>
      'Video erfolgreich in der Galerie gespeichert';

  @override
  String get generateSaveFailedBody =>
      'Ein Fehler ist aufgetreten, bitte versuche es erneut';

  @override
  String get generateOpenPhotos => 'Fotos öffnen';

  @override
  String get videoDetailTemplateBadge => 'Vorlage';

  @override
  String get videoDetailDescription =>
      'Verwandle dein Foto mit diesem Effekt in ein beeindruckendes KI-Video';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost Tokens';
  }

  @override
  String get videoDetailSwipeHint => 'Wischen';

  @override
  String get videoDetailCreateButton => 'Mit dieser Vorlage erstellen';

  @override
  String get favoritesTitle => 'Favoriten';

  @override
  String get favoritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoritesEmptySubtitle =>
      'Tippe auf das Lesezeichen-Symbol, um Vorlagen zu speichern';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsUpgradeToPremium => 'Auf Premium upgraden';

  @override
  String get settingsUpgradeSubtitle => 'Premium-Funktionen nutzen';

  @override
  String get settingsSectionGeneral => 'Allgemein';

  @override
  String get settingsRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get settingsRateApp => 'App bewerten';

  @override
  String get settingsShareApp => 'App teilen';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsSectionLegal => 'Rechtliches';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get settingsTermsOfUse => 'Nutzungsbedingungen';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Tokens';

  @override
  String get tokenShopSubtitle => 'Erstelle mehr Videos';

  @override
  String tokenShopBalance(int count) {
    return 'Guthaben: $count Tokens';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Tokens';
  }

  @override
  String get tokenShopPopularBadge => 'Beliebt';

  @override
  String tokenShopBuyButton(String price) {
    return 'Jetzt kaufen  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Einmalzahlung';

  @override
  String get tokenShopSuccessTitle => 'Erfolg';

  @override
  String get tokenShopSuccessBody =>
      'Tokens wurden deinem Konto gutgeschrieben!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Kauf fehlgeschlagen';

  @override
  String get tokenShopPurchaseUnavailable =>
      'Der Kauf ist derzeit nicht möglich, bitte versuche es später erneut';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get errorConnectionTimeout => 'Zeitüberschreitung der Verbindung';

  @override
  String get errorNoInternet => 'Keine Internetverbindung';

  @override
  String get errorRequestCancelled => 'Anfrage abgebrochen';

  @override
  String get errorTooManyRequests =>
      'Zu viele Anfragen, bitte warte einen Moment';

  @override
  String get errorGeneric => 'Ein Fehler ist aufgetreten';

  @override
  String get errorUnexpected => 'Ein unerwarteter Fehler ist aufgetreten';

  @override
  String get errorVideoCreationFailed => 'Video konnte nicht erstellt werden';

  @override
  String get errorVideoLoadFailed => 'Video konnte nicht geladen werden';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Update erforderlich';

  @override
  String get forceUpdateBody =>
      'Eine neue Version mit wichtigen Verbesserungen ist verfügbar. Bitte aktualisieren Sie, um fortzufahren.';

  @override
  String get forceUpdateButton => 'Jetzt aktualisieren';
}
