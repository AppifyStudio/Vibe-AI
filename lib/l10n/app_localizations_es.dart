// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      '¡Convierte tus fotos en videos con IA en segundos! 🎬 Pruébalo con Vidova:';

  @override
  String get categoryTrending => 'Tendencias';

  @override
  String get categoryFun => 'Diversión';

  @override
  String get categoryLifestyle => 'Estilo de vida';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Baile';

  @override
  String get categoryProduct => 'Producto';

  @override
  String get categoryHoliday => 'Fiestas';

  @override
  String get splashSubtitle => 'Creador de Videos con Fotos';

  @override
  String get onboardSlide1Title => 'Bailes Virales de Bebés';

  @override
  String get onboardSlide1Description =>
      'Crea videos adorables con millones de vistas';

  @override
  String get onboardSlide2Title => 'Da Vida a tus Recuerdos';

  @override
  String get onboardSlide2Description =>
      'Transforma fotos antiguas en videos realistas';

  @override
  String get onboardSlide3Title => 'Mundo en Miniatura';

  @override
  String get onboardSlide3Description =>
      'Convierte todo en un pequeño mundo estilo LEGO';

  @override
  String get onboardSlide4Title => 'Mundo Ghibli';

  @override
  String get onboardSlide4Description =>
      'Transfórmate en un personaje de anime';

  @override
  String get onboardButtonContinue => 'Continuar';

  @override
  String get onboardButtonStart => 'Comenzar';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Desbloquea Todas las Funciones';

  @override
  String get paywallFeatureTemplates => '100+ Plantillas';

  @override
  String get paywallFeatureTrends => 'Tendencias Virales';

  @override
  String get paywallFeatureProcessing => 'Procesamiento Rápido';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Tokens';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Semanal';

  @override
  String get paywallPlanWeeklySubtitle => 'Renovación automática';

  @override
  String get paywallPlanYearlyTitle => 'Anual';

  @override
  String get paywallPlanMonthlyTitle => 'Mensual';

  @override
  String get paywallPlanMonthlySubtitle =>
      'Ahorra 50%  ·  Renovación automática';

  @override
  String get paywallPlanYearlySubtitle =>
      'Ahorra 75%  ·  Renovación automática';

  @override
  String get paywallBestOffer => 'Mejor Oferta';

  @override
  String get paywallPopular => 'Popular';

  @override
  String get paywallContinueButton => 'Continuar';

  @override
  String get paywallRenewalDisclosure =>
      'Se renueva automáticamente hasta que se cancele. Gestiona o cancela en los ajustes de App Store.';

  @override
  String get paywallTermsOfUse => 'Términos de Uso';

  @override
  String get paywallPrivacyPolicy => 'Política de Privacidad';

  @override
  String get paywallRestorePurchases => 'Restaurar Compras';

  @override
  String get paywallPurchaseUnavailableTitle => 'Compra No Disponible';

  @override
  String get paywallPurchaseUnavailableBody =>
      'La compra no está disponible en este momento, inténtalo más tarde.';

  @override
  String get paywallRestoreSuccess => 'Restauración completada';

  @override
  String get paywallRestoreNotFound => 'No se encontró una suscripción activa';

  @override
  String get homeAllCategory => 'Todo';

  @override
  String get homeSeeAll => 'Ver Todo';

  @override
  String get homeNewBadge => 'NUEVO';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count plantillas';
  }

  @override
  String get historyTitle => 'Historial';

  @override
  String get historyEmptyTitle => 'Aún No Hay Videos';

  @override
  String get historyEmptySubtitle => 'Los videos que crees aparecerán aquí';

  @override
  String get historyStatusCompleted => 'Completado';

  @override
  String get historyDeleteTitle => 'Eliminar video';

  @override
  String get historyDeleteMessage =>
      'Este video se eliminará permanentemente. Esta acción no se puede deshacer.';

  @override
  String get historyDeleteCancel => 'Cancelar';

  @override
  String get historyDeleteConfirm => 'Eliminar';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return 'hace $minutes min';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return 'hace $hours h';
  }

  @override
  String get historyTimeYesterday => 'Ayer';

  @override
  String historyTimeDaysAgo(int days) {
    return 'hace $days días';
  }

  @override
  String get createVideoTitle => 'Crear Nuevo Video';

  @override
  String get createVideoModeImage => 'Imagen a Video';

  @override
  String get createVideoModeText => 'Texto a Video';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Describe cómo quieres que se vea el video...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Describe en detalle el video que quieres crear...';

  @override
  String get createVideoSelectPhoto => 'Seleccionar Foto';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Sube una foto desde la galería o cámara';

  @override
  String get createVideoSourceGallery => 'Galería';

  @override
  String get createVideoSourceCamera => 'Cámara';

  @override
  String get createVideoSettingAspectRatio => 'Relación de Aspecto';

  @override
  String get createVideoSettingQuality => 'Calidad';

  @override
  String get createVideoSettingDuration => 'Duración';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Segundos';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count tokens';
  }

  @override
  String get createVideoGenerateButton => 'Crear';

  @override
  String get generateStepPickPhoto => 'Seleccionar Foto';

  @override
  String get generateStepConfigure => 'Ajustes de Video';

  @override
  String get generateStepGenerating => 'Creando';

  @override
  String get generateStepResult => 'Resultado';

  @override
  String get generateTemplateSelected => 'Plantilla seleccionada';

  @override
  String get generateUploadTitle => 'Sube Tu Foto';

  @override
  String get generateUploadSubtitle =>
      'Selecciona una foto para crear un video con IA';

  @override
  String get generateSourceGallery => 'Galería';

  @override
  String get generateSourceCamera => 'Cámara';

  @override
  String get generateChangePhoto => 'Cambiar';

  @override
  String get generateSettingQuality => 'Calidad';

  @override
  String get generateSettingDuration => 'Duración';

  @override
  String get generateSettingAspectRatio => 'Relación de Aspecto';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Segundos';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Crear';

  @override
  String get aiConsentTitle => 'Confirmar procesamiento con IA';

  @override
  String get aiConsentBody =>
      'Las imágenes seleccionadas se subirán a nuestros servidores y se compartirán con proveedores externos de IA únicamente para generar este video. ¿Quieres continuar?';

  @override
  String get generateProcessingTitle => 'Creando Tu Video con IA';

  @override
  String generateProcessingTemplate(String name) {
    return 'La IA está analizando tu foto y aplicando el\nefecto $name';
  }

  @override
  String get generateProcessingFree =>
      'La IA está analizando tu foto y\ncreando el video';

  @override
  String get generateProgressAnalyzing => 'Analizando foto...';

  @override
  String get generateProgressApplyingModel => 'Aplicando modelo de IA...';

  @override
  String get generateProgressRenderingFrames => 'Renderizando fotogramas...';

  @override
  String get generateProgressMerging => 'Uniendo video...';

  @override
  String get generateProgressFinalTouches => 'Toques finales...';

  @override
  String get generateEtaCompleting => 'Completando...';

  @override
  String get generateEta25 => 'Estimado 2-5 minutos';

  @override
  String get generateEta13 => 'Aproximadamente 1-3 minutos restantes';

  @override
  String get generateEta1 => 'Menos de 1 minuto restante';

  @override
  String get generateEtaAlmostDone => 'Casi listo...';

  @override
  String get generateStepLabelAnalyze => 'Analizar';

  @override
  String get generateStepLabelAiModel => 'Modelo IA';

  @override
  String get generateStepLabelRender => 'Renderizar';

  @override
  String get generateStepLabelFinish => 'Finalizar';

  @override
  String get generateResultTitle => '¡Tu Video Está Listo!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return 'Efecto $name aplicado con éxito';
  }

  @override
  String get generateResultSubtitleFree => 'Video creado con éxito';

  @override
  String get generateActionShare => 'Compartir';

  @override
  String get generateActionFavorite => 'Favorito';

  @override
  String get generateActionSave => 'Guardar';

  @override
  String get generateActionSaving => 'Guardando';

  @override
  String get generateGoHome => 'Ir al Inicio';

  @override
  String get generateSavedTitle => '¡Guardado!';

  @override
  String get generateSaveFailedTitle => 'No Se Pudo Guardar';

  @override
  String get generateSavedBody => 'Video guardado en la galería con éxito';

  @override
  String get generateSaveFailedBody => 'Ocurrió un error, inténtalo de nuevo';

  @override
  String get generateOpenPhotos => 'Abrir Fotos';

  @override
  String get videoDetailTemplateBadge => 'Plantilla';

  @override
  String get videoDetailDescription =>
      'Transforma tu foto en un impresionante video con IA usando este efecto';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost tokens';
  }

  @override
  String get videoDetailSwipeHint => 'Deslizar';

  @override
  String get videoDetailCreateButton => 'Crear con Esta Plantilla';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get favoritesEmptyTitle => 'Aún No Hay Favoritos';

  @override
  String get favoritesEmptySubtitle =>
      'Toca el ícono de marcador para guardar plantillas';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsUpgradeToPremium => 'Hazte Premium';

  @override
  String get settingsUpgradeSubtitle => 'Accede a funciones premium';

  @override
  String get settingsSectionGeneral => 'General';

  @override
  String get settingsRestorePurchases => 'Restaurar Compras';

  @override
  String get settingsRateApp => 'Calificar App';

  @override
  String get settingsShareApp => 'Compartir App';

  @override
  String get settingsSupport => 'Soporte';

  @override
  String get settingsSectionLegal => 'Legal';

  @override
  String get settingsPrivacyPolicy => 'Política de Privacidad';

  @override
  String get settingsTermsOfUse => 'Términos de Uso';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Tokens';

  @override
  String get tokenShopSubtitle => 'Crea Más Videos';

  @override
  String tokenShopBalance(int count) {
    return 'Saldo: $count tokens';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Tokens';
  }

  @override
  String get tokenShopPopularBadge => 'Popular';

  @override
  String tokenShopBuyButton(String price) {
    return 'Comprar  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Pago único';

  @override
  String get tokenShopSuccessTitle => '¡Éxito!';

  @override
  String get tokenShopSuccessBody => '¡Tokens añadidos a tu cuenta!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Compra Fallida';

  @override
  String get tokenShopPurchaseUnavailable =>
      'La compra no está disponible en este momento, inténtalo más tarde';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get errorConnectionTimeout => 'La conexión ha expirado';

  @override
  String get errorNoInternet => 'Sin conexión a internet';

  @override
  String get errorRequestCancelled => 'Solicitud cancelada';

  @override
  String get errorTooManyRequests =>
      'Demasiadas solicitudes, espera un momento';

  @override
  String get errorGeneric => 'Ocurrió un error';

  @override
  String get errorUnexpected => 'Ocurrió un error inesperado';

  @override
  String get errorVideoCreationFailed => 'No se pudo crear el video';

  @override
  String get errorVideoLoadFailed => 'No se pudo cargar el video';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Actualización requerida';

  @override
  String get forceUpdateBody =>
      'Una nueva versión con mejoras importantes está disponible. Actualiza para continuar.';

  @override
  String get forceUpdateButton => 'Actualizar ahora';
}
