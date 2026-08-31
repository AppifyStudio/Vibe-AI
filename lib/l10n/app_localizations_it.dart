// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Trasforma le tue foto in video AI in pochi secondi! 🎬 Prova Vidova:';

  @override
  String get categoryTrending => 'Tendenze';

  @override
  String get categoryFun => 'Divertimento';

  @override
  String get categoryLifestyle => 'Lifestyle';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Danza';

  @override
  String get categoryProduct => 'Prodotto';

  @override
  String get categoryHoliday => 'Festività';

  @override
  String get splashSubtitle => 'Da Foto a Video con IA';

  @override
  String get onboardSlide1Title => 'Baby Dance Virali';

  @override
  String get onboardSlide1Description =>
      'Crea video adorabili con milioni di visualizzazioni';

  @override
  String get onboardSlide2Title => 'Dai vita ai ricordi';

  @override
  String get onboardSlide2Description =>
      'Trasforma vecchie foto in video realistici';

  @override
  String get onboardSlide3Title => 'Mondo in miniatura';

  @override
  String get onboardSlide3Description =>
      'Trasforma tutto in un piccolo mondo stile LEGO';

  @override
  String get onboardSlide4Title => 'Mondo Ghibli';

  @override
  String get onboardSlide4Description => 'Trasformati in un personaggio anime';

  @override
  String get onboardButtonContinue => 'Continua';

  @override
  String get onboardButtonStart => 'Iniziamo';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Sblocca tutte le funzionalità';

  @override
  String get paywallFeatureTemplates => '100+ modelli';

  @override
  String get paywallFeatureTrends => 'Trend virali';

  @override
  String get paywallFeatureProcessing => 'Elaborazione rapida';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Token';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Settimanale';

  @override
  String get paywallPlanWeeklySubtitle => 'Rinnovo automatico';

  @override
  String get paywallPlanYearlyTitle => 'Annuale';

  @override
  String get paywallPlanMonthlyTitle => 'Mensile';

  @override
  String get paywallPlanMonthlySubtitle =>
      'Risparmia il 50%  ·  Rinnovo automatico';

  @override
  String get paywallPlanYearlySubtitle =>
      'Risparmia il 75%  ·  Rinnovo automatico';

  @override
  String get paywallBestOffer => 'Migliore offerta';

  @override
  String get paywallPopular => 'Popolare';

  @override
  String get paywallContinueButton => 'Continua';

  @override
  String get paywallRenewalDisclosure =>
      'Si rinnova automaticamente fino alla cancellazione. Gestisci o annulla nelle impostazioni dell’App Store.';

  @override
  String get paywallTermsOfUse => 'Termini di utilizzo';

  @override
  String get paywallPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get paywallRestorePurchases => 'Ripristina acquisti';

  @override
  String get paywallPurchaseUnavailableTitle => 'Acquisto non disponibile';

  @override
  String get paywallPurchaseUnavailableBody =>
      'L\'acquisto non è al momento disponibile, riprova più tardi.';

  @override
  String get paywallRestoreSuccess => 'Ripristino completato';

  @override
  String get paywallRestoreNotFound => 'Nessun abbonamento attivo trovato';

  @override
  String get homeAllCategory => 'Tutti';

  @override
  String get homeSeeAll => 'Vedi tutti';

  @override
  String get homeNewBadge => 'NUOVO';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count modelli';
  }

  @override
  String get historyTitle => 'Cronologia';

  @override
  String get historyEmptyTitle => 'Nessun video ancora';

  @override
  String get historyEmptySubtitle => 'I video che crei appariranno qui';

  @override
  String get historyStatusCompleted => 'Completato';

  @override
  String get historyDeleteTitle => 'Elimina video';

  @override
  String get historyDeleteMessage =>
      'Questo video verrà eliminato definitivamente. Questa azione non può essere annullata.';

  @override
  String get historyDeleteCancel => 'Annulla';

  @override
  String get historyDeleteConfirm => 'Elimina';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes min fa';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours ore fa';
  }

  @override
  String get historyTimeYesterday => 'Ieri';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days giorni fa';
  }

  @override
  String get createVideoTitle => 'Crea nuovo video';

  @override
  String get createVideoModeImage => 'Da immagine a video';

  @override
  String get createVideoModeText => 'Da testo a video';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Descrivi come vuoi che appaia il video...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Descrivi in dettaglio il video che vuoi creare...';

  @override
  String get createVideoSelectPhoto => 'Seleziona foto';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Carica una foto dalla galleria o dalla fotocamera';

  @override
  String get createVideoSourceGallery => 'Galleria';

  @override
  String get createVideoSourceCamera => 'Fotocamera';

  @override
  String get createVideoSettingAspectRatio => 'Proporzioni';

  @override
  String get createVideoSettingQuality => 'Qualità';

  @override
  String get createVideoSettingDuration => 'Durata';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds secondi';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count token';
  }

  @override
  String get createVideoGenerateButton => 'Crea';

  @override
  String get generateStepPickPhoto => 'Seleziona foto';

  @override
  String get generateStepConfigure => 'Impostazioni video';

  @override
  String get generateStepGenerating => 'Creazione';

  @override
  String get generateStepResult => 'Risultato';

  @override
  String get generateTemplateSelected => 'Modello selezionato';

  @override
  String get generateUploadTitle => 'Carica la tua foto';

  @override
  String get generateUploadSubtitle =>
      'Seleziona una foto per creare un video con IA';

  @override
  String get generateSourceGallery => 'Galleria';

  @override
  String get generateSourceCamera => 'Fotocamera';

  @override
  String get generateChangePhoto => 'Cambia';

  @override
  String get generateSettingQuality => 'Qualità';

  @override
  String get generateSettingDuration => 'Durata';

  @override
  String get generateSettingAspectRatio => 'Proporzioni';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds secondi';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Crea';

  @override
  String get aiConsentTitle => 'Conferma elaborazione IA';

  @override
  String get aiConsentBody =>
      'Le immagini selezionate verranno caricate sui nostri server e condivise con fornitori IA di terze parti esclusivamente per generare questo video. Vuoi continuare?';

  @override
  String get generateProcessingTitle => 'Creazione del tuo video IA';

  @override
  String generateProcessingTemplate(String name) {
    return 'L\'IA sta analizzando la tua foto e applicando\nl\'effetto $name';
  }

  @override
  String get generateProcessingFree =>
      'L\'IA sta analizzando la tua foto e\ncreando il video';

  @override
  String get generateProgressAnalyzing => 'Analisi della foto...';

  @override
  String get generateProgressApplyingModel => 'Applicazione del modello IA...';

  @override
  String get generateProgressRenderingFrames => 'Rendering dei fotogrammi...';

  @override
  String get generateProgressMerging => 'Unione del video...';

  @override
  String get generateProgressFinalTouches => 'Ultimi ritocchi...';

  @override
  String get generateEtaCompleting => 'Completamento...';

  @override
  String get generateEta25 => 'Circa 2-5 minuti';

  @override
  String get generateEta13 => 'Circa 1-3 minuti rimanenti';

  @override
  String get generateEta1 => 'Meno di 1 minuto rimanente';

  @override
  String get generateEtaAlmostDone => 'Quasi fatto...';

  @override
  String get generateStepLabelAnalyze => 'Analisi';

  @override
  String get generateStepLabelAiModel => 'Modello IA';

  @override
  String get generateStepLabelRender => 'Render';

  @override
  String get generateStepLabelFinish => 'Fine';

  @override
  String get generateResultTitle => 'Il tuo video è pronto!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return 'Effetto $name applicato con successo';
  }

  @override
  String get generateResultSubtitleFree => 'Video creato con successo';

  @override
  String get generateActionShare => 'Condividi';

  @override
  String get generateActionFavorite => 'Preferito';

  @override
  String get generateActionSave => 'Salva';

  @override
  String get generateActionSaving => 'Salvataggio';

  @override
  String get generateGoHome => 'Vai alla Home';

  @override
  String get generateSavedTitle => 'Salvato!';

  @override
  String get generateSaveFailedTitle => 'Salvataggio fallito';

  @override
  String get generateSavedBody => 'Video salvato nella galleria con successo';

  @override
  String get generateSaveFailedBody => 'Si è verificato un errore, riprova';

  @override
  String get generateOpenPhotos => 'Apri Foto';

  @override
  String get videoDetailTemplateBadge => 'Modello';

  @override
  String get videoDetailDescription =>
      'Trasforma la tua foto in uno straordinario video IA con questo effetto';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost token';
  }

  @override
  String get videoDetailSwipeHint => 'Scorri';

  @override
  String get videoDetailCreateButton => 'Crea con questo modello';

  @override
  String get favoritesTitle => 'Preferiti';

  @override
  String get favoritesEmptyTitle => 'Nessun preferito ancora';

  @override
  String get favoritesEmptySubtitle =>
      'Tocca l\'icona segnalibro per salvare i modelli';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsUpgradeToPremium => 'Passa a Premium';

  @override
  String get settingsUpgradeSubtitle => 'Accedi alle funzioni premium';

  @override
  String get settingsSectionGeneral => 'Generali';

  @override
  String get settingsRestorePurchases => 'Ripristina acquisti';

  @override
  String get settingsRateApp => 'Valuta l\'app';

  @override
  String get settingsShareApp => 'Condividi l\'app';

  @override
  String get settingsSupport => 'Assistenza';

  @override
  String get settingsSectionLegal => 'Legale';

  @override
  String get settingsPrivacyPolicy => 'Informativa sulla privacy';

  @override
  String get settingsTermsOfUse => 'Termini di utilizzo';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Token';

  @override
  String get tokenShopSubtitle => 'Crea più video';

  @override
  String tokenShopBalance(int count) {
    return 'Saldo: $count token';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Token';
  }

  @override
  String get tokenShopPopularBadge => 'Popolare';

  @override
  String tokenShopBuyButton(String price) {
    return 'Acquista ora  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Pagamento unico';

  @override
  String get tokenShopSuccessTitle => 'Successo';

  @override
  String get tokenShopSuccessBody => 'Token aggiunti al tuo account!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Acquisto fallito';

  @override
  String get tokenShopPurchaseUnavailable =>
      'L\'acquisto non è al momento disponibile, riprova più tardi';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get errorConnectionTimeout => 'Connessione scaduta';

  @override
  String get errorNoInternet => 'Nessuna connessione internet';

  @override
  String get errorRequestCancelled => 'Richiesta annullata';

  @override
  String get errorTooManyRequests => 'Troppe richieste, attendi un momento';

  @override
  String get errorGeneric => 'Si è verificato un errore';

  @override
  String get errorUnexpected => 'Si è verificato un errore imprevisto';

  @override
  String get errorVideoCreationFailed => 'Impossibile creare il video';

  @override
  String get errorVideoLoadFailed => 'Impossibile caricare il video';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Aggiornamento richiesto';

  @override
  String get forceUpdateBody =>
      'È disponibile una nuova versione con miglioramenti importanti. Aggiorna per continuare.';

  @override
  String get forceUpdateButton => 'Aggiorna ora';
}
