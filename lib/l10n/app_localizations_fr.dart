// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Transforme tes photos en vidéos IA en quelques secondes ! 🎬 Essaie Vidova :';

  @override
  String get categoryTrending => 'Tendances';

  @override
  String get categoryFun => 'Fun';

  @override
  String get categoryLifestyle => 'Style de vie';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Danse';

  @override
  String get categoryProduct => 'Produit';

  @override
  String get categoryHoliday => 'Fêtes';

  @override
  String get splashSubtitle => 'Créateur de Vidéos à partir de Photos';

  @override
  String get onboardSlide1Title => 'Danses Virales de Bébés';

  @override
  String get onboardSlide1Description =>
      'Créez des vidéos adorables avec des millions de vues';

  @override
  String get onboardSlide2Title => 'Donnez Vie à vos Souvenirs';

  @override
  String get onboardSlide2Description =>
      'Transformez vos anciennes photos en vidéos réalistes';

  @override
  String get onboardSlide3Title => 'Monde Miniature';

  @override
  String get onboardSlide3Description =>
      'Transformez tout en un petit monde style LEGO';

  @override
  String get onboardSlide4Title => 'Monde Ghibli';

  @override
  String get onboardSlide4Description =>
      'Transformez-vous en personnage d\'anime';

  @override
  String get onboardButtonContinue => 'Continuer';

  @override
  String get onboardButtonStart => 'Commencer';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Débloquez Toutes les Fonctionnalités';

  @override
  String get paywallFeatureTemplates => '100+ Modèles';

  @override
  String get paywallFeatureTrends => 'Tendances Virales';

  @override
  String get paywallFeatureProcessing => 'Traitement Rapide';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Tokens';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Hebdomadaire';

  @override
  String get paywallPlanWeeklySubtitle => 'Renouvellement automatique';

  @override
  String get paywallPlanYearlyTitle => 'Annuel';

  @override
  String get paywallPlanMonthlyTitle => 'Mensuel';

  @override
  String get paywallPlanMonthlySubtitle =>
      'Économisez 50%  ·  Renouvellement automatique';

  @override
  String get paywallPlanYearlySubtitle =>
      'Économisez 75%  ·  Renouvellement automatique';

  @override
  String get paywallBestOffer => 'Meilleure Offre';

  @override
  String get paywallPopular => 'Populaire';

  @override
  String get paywallContinueButton => 'Continuer';

  @override
  String get paywallRenewalDisclosure =>
      'Renouvellement automatique jusqu’à résiliation. Gérez ou annulez dans les réglages de l’App Store.';

  @override
  String get paywallTermsOfUse => 'Conditions d\'Utilisation';

  @override
  String get paywallPrivacyPolicy => 'Politique de Confidentialité';

  @override
  String get paywallRestorePurchases => 'Restaurer les Achats';

  @override
  String get paywallPurchaseUnavailableTitle => 'Achat Non Disponible';

  @override
  String get paywallPurchaseUnavailableBody =>
      'L\'achat n\'est pas disponible pour le moment, veuillez réessayer plus tard.';

  @override
  String get paywallRestoreSuccess => 'Restauration terminée';

  @override
  String get paywallRestoreNotFound => 'Aucun abonnement actif trouvé';

  @override
  String get homeAllCategory => 'Tout';

  @override
  String get homeSeeAll => 'Voir Tout';

  @override
  String get homeNewBadge => 'NOUVEAU';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count modèles';
  }

  @override
  String get historyTitle => 'Historique';

  @override
  String get historyEmptyTitle => 'Aucune Vidéo Pour le Moment';

  @override
  String get historyEmptySubtitle =>
      'Les vidéos que vous créez apparaîtront ici';

  @override
  String get historyStatusCompleted => 'Terminé';

  @override
  String get historyDeleteTitle => 'Supprimer la vidéo';

  @override
  String get historyDeleteMessage =>
      'Cette vidéo sera définitivement supprimée. Cette action est irréversible.';

  @override
  String get historyDeleteCancel => 'Annuler';

  @override
  String get historyDeleteConfirm => 'Supprimer';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String get historyTimeYesterday => 'Hier';

  @override
  String historyTimeDaysAgo(int days) {
    return 'il y a $days jours';
  }

  @override
  String get createVideoTitle => 'Créer une Nouvelle Vidéo';

  @override
  String get createVideoModeImage => 'Image vers Vidéo';

  @override
  String get createVideoModeText => 'Texte vers Vidéo';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Décrivez comment vous voulez que la vidéo apparaisse...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Décrivez en détail la vidéo que vous souhaitez créer...';

  @override
  String get createVideoSelectPhoto => 'Sélectionner une Photo';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Importez une photo depuis la galerie ou l\'appareil photo';

  @override
  String get createVideoSourceGallery => 'Galerie';

  @override
  String get createVideoSourceCamera => 'Appareil photo';

  @override
  String get createVideoSettingAspectRatio => 'Format d\'Image';

  @override
  String get createVideoSettingQuality => 'Qualité';

  @override
  String get createVideoSettingDuration => 'Durée';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Secondes';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count tokens';
  }

  @override
  String get createVideoGenerateButton => 'Créer';

  @override
  String get generateStepPickPhoto => 'Sélectionner une Photo';

  @override
  String get generateStepConfigure => 'Paramètres Vidéo';

  @override
  String get generateStepGenerating => 'Création';

  @override
  String get generateStepResult => 'Résultat';

  @override
  String get generateTemplateSelected => 'Modèle sélectionné';

  @override
  String get generateUploadTitle => 'Importez Votre Photo';

  @override
  String get generateUploadSubtitle =>
      'Sélectionnez une photo pour créer une vidéo IA';

  @override
  String get generateSourceGallery => 'Galerie';

  @override
  String get generateSourceCamera => 'Appareil photo';

  @override
  String get generateChangePhoto => 'Changer';

  @override
  String get generateSettingQuality => 'Qualité';

  @override
  String get generateSettingDuration => 'Durée';

  @override
  String get generateSettingAspectRatio => 'Format d\'Image';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Secondes';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Créer';

  @override
  String get aiConsentTitle => 'Confirmer le traitement par IA';

  @override
  String get aiConsentBody =>
      'Les images sélectionnées seront importées sur nos serveurs et partagées avec des fournisseurs d’IA tiers uniquement pour générer cette vidéo. Voulez-vous continuer ?';

  @override
  String get generateProcessingTitle => 'Création de Votre Vidéo IA';

  @override
  String generateProcessingTemplate(String name) {
    return 'L\'IA analyse votre photo et applique\nl\'effet $name';
  }

  @override
  String get generateProcessingFree =>
      'L\'IA analyse votre photo et\ncrée la vidéo';

  @override
  String get generateProgressAnalyzing => 'Analyse de la photo...';

  @override
  String get generateProgressApplyingModel => 'Application du modèle IA...';

  @override
  String get generateProgressRenderingFrames => 'Rendu des images vidéo...';

  @override
  String get generateProgressMerging => 'Assemblage de la vidéo...';

  @override
  String get generateProgressFinalTouches => 'Dernières retouches...';

  @override
  String get generateEtaCompleting => 'Finalisation...';

  @override
  String get generateEta25 => 'Estimé 2-5 minutes';

  @override
  String get generateEta13 => 'Environ 1-3 minutes restantes';

  @override
  String get generateEta1 => 'Moins d\'1 minute restante';

  @override
  String get generateEtaAlmostDone => 'Presque terminé...';

  @override
  String get generateStepLabelAnalyze => 'Analyser';

  @override
  String get generateStepLabelAiModel => 'Modèle IA';

  @override
  String get generateStepLabelRender => 'Rendu';

  @override
  String get generateStepLabelFinish => 'Terminer';

  @override
  String get generateResultTitle => 'Votre Vidéo est Prête !';

  @override
  String generateResultSubtitleTemplate(String name) {
    return 'Effet $name appliqué avec succès';
  }

  @override
  String get generateResultSubtitleFree => 'Vidéo créée avec succès';

  @override
  String get generateActionShare => 'Partager';

  @override
  String get generateActionFavorite => 'Favori';

  @override
  String get generateActionSave => 'Enregistrer';

  @override
  String get generateActionSaving => 'Enregistrement';

  @override
  String get generateGoHome => 'Retour à l\'Accueil';

  @override
  String get generateSavedTitle => 'Enregistré !';

  @override
  String get generateSaveFailedTitle => 'Impossible d\'Enregistrer';

  @override
  String get generateSavedBody =>
      'Vidéo enregistrée dans la galerie avec succès';

  @override
  String get generateSaveFailedBody =>
      'Une erreur est survenue, veuillez réessayer';

  @override
  String get generateOpenPhotos => 'Ouvrir Photos';

  @override
  String get videoDetailTemplateBadge => 'Modèle';

  @override
  String get videoDetailDescription =>
      'Transformez votre photo en une vidéo IA époustouflante avec cet effet';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost tokens';
  }

  @override
  String get videoDetailSwipeHint => 'Glisser';

  @override
  String get videoDetailCreateButton => 'Créer avec Ce Modèle';

  @override
  String get favoritesTitle => 'Favoris';

  @override
  String get favoritesEmptyTitle => 'Aucun Favori Pour le Moment';

  @override
  String get favoritesEmptySubtitle =>
      'Appuyez sur l\'icône de signet pour enregistrer des modèles';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsUpgradeToPremium => 'Passer au Premium';

  @override
  String get settingsUpgradeSubtitle => 'Accédez aux fonctions premium';

  @override
  String get settingsSectionGeneral => 'Général';

  @override
  String get settingsRestorePurchases => 'Restaurer les Achats';

  @override
  String get settingsRateApp => 'Noter l\'App';

  @override
  String get settingsShareApp => 'Partager l\'App';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsSectionLegal => 'Juridique';

  @override
  String get settingsPrivacyPolicy => 'Politique de Confidentialité';

  @override
  String get settingsTermsOfUse => 'Conditions d\'Utilisation';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Tokens';

  @override
  String get tokenShopSubtitle => 'Créez Plus de Vidéos';

  @override
  String tokenShopBalance(int count) {
    return 'Solde : $count tokens';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Tokens';
  }

  @override
  String get tokenShopPopularBadge => 'Populaire';

  @override
  String tokenShopBuyButton(String price) {
    return 'Acheter  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Paiement unique';

  @override
  String get tokenShopSuccessTitle => 'Succès !';

  @override
  String get tokenShopSuccessBody => 'Tokens ajoutés à votre compte !';

  @override
  String get tokenShopPurchaseFailedTitle => 'Échec de l\'Achat';

  @override
  String get tokenShopPurchaseUnavailable =>
      'L\'achat n\'est pas disponible pour le moment, veuillez réessayer plus tard';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get errorConnectionTimeout => 'La connexion a expiré';

  @override
  String get errorNoInternet => 'Pas de connexion internet';

  @override
  String get errorRequestCancelled => 'Requête annulée';

  @override
  String get errorTooManyRequests =>
      'Trop de requêtes, veuillez patienter un instant';

  @override
  String get errorGeneric => 'Une erreur est survenue';

  @override
  String get errorUnexpected => 'Une erreur inattendue est survenue';

  @override
  String get errorVideoCreationFailed => 'La vidéo n\'a pas pu être créée';

  @override
  String get errorVideoLoadFailed => 'La vidéo n\'a pas pu être chargée';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Mise à jour requise';

  @override
  String get forceUpdateBody =>
      'Une nouvelle version avec des améliorations importantes est disponible. Veuillez mettre à jour pour continuer.';

  @override
  String get forceUpdateButton => 'Mettre à jour';
}
