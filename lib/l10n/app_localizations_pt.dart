// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Transforme suas fotos em vídeos com IA em segundos! 🎬 Experimente o Vidova:';

  @override
  String get categoryTrending => 'Tendências';

  @override
  String get categoryFun => 'Diversão';

  @override
  String get categoryLifestyle => 'Estilo de vida';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Dança';

  @override
  String get categoryProduct => 'Produto';

  @override
  String get categoryHoliday => 'Feriados';

  @override
  String get splashSubtitle => 'Criador de Vídeos com Fotos';

  @override
  String get onboardSlide1Title => 'Dancinhas Virais de Bebês';

  @override
  String get onboardSlide1Description =>
      'Crie vídeos fofos com milhões de visualizações';

  @override
  String get onboardSlide2Title => 'Dê Vida às Suas Memórias';

  @override
  String get onboardSlide2Description =>
      'Transforme fotos antigas em vídeos realistas';

  @override
  String get onboardSlide3Title => 'Mundo em Miniatura';

  @override
  String get onboardSlide3Description =>
      'Transforme tudo em um mundinho estilo LEGO';

  @override
  String get onboardSlide4Title => 'Mundo Ghibli';

  @override
  String get onboardSlide4Description =>
      'Transforme-se em um personagem de anime';

  @override
  String get onboardButtonContinue => 'Continuar';

  @override
  String get onboardButtonStart => 'Começar';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Desbloqueie Todos os Recursos';

  @override
  String get paywallFeatureTemplates => '100+ Modelos';

  @override
  String get paywallFeatureTrends => 'Tendências Virais';

  @override
  String get paywallFeatureProcessing => 'Processamento Rápido';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Tokens';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Semanal';

  @override
  String get paywallPlanWeeklySubtitle => 'Renovação automática';

  @override
  String get paywallPlanYearlyTitle => 'Anual';

  @override
  String get paywallPlanMonthlyTitle => 'Mensal';

  @override
  String get paywallPlanMonthlySubtitle =>
      'Economize 50%  ·  Renovação automática';

  @override
  String get paywallPlanYearlySubtitle =>
      'Economize 75%  ·  Renovação automática';

  @override
  String get paywallBestOffer => 'Melhor Oferta';

  @override
  String get paywallPopular => 'Popular';

  @override
  String get paywallContinueButton => 'Continuar';

  @override
  String get paywallRenewalDisclosure =>
      'Renova automaticamente até ser cancelada. Gerencie ou cancele nos ajustes da App Store.';

  @override
  String get paywallTermsOfUse => 'Termos de Uso';

  @override
  String get paywallPrivacyPolicy => 'Política de Privacidade';

  @override
  String get paywallRestorePurchases => 'Restaurar Compras';

  @override
  String get paywallPurchaseUnavailableTitle => 'Compra Indisponível';

  @override
  String get paywallPurchaseUnavailableBody =>
      'A compra não está disponível no momento, tente novamente mais tarde.';

  @override
  String get paywallRestoreSuccess => 'Restauração concluída';

  @override
  String get paywallRestoreNotFound => 'Nenhuma assinatura ativa encontrada';

  @override
  String get homeAllCategory => 'Todos';

  @override
  String get homeSeeAll => 'Ver Tudo';

  @override
  String get homeNewBadge => 'NOVO';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count modelos';
  }

  @override
  String get historyTitle => 'Histórico';

  @override
  String get historyEmptyTitle => 'Nenhum Vídeo Ainda';

  @override
  String get historyEmptySubtitle => 'Os vídeos que você criar aparecerão aqui';

  @override
  String get historyStatusCompleted => 'Concluído';

  @override
  String get historyDeleteTitle => 'Excluir vídeo';

  @override
  String get historyDeleteMessage =>
      'Este vídeo será excluído permanentemente. Esta ação não pode ser desfeita.';

  @override
  String get historyDeleteCancel => 'Cancelar';

  @override
  String get historyDeleteConfirm => 'Excluir';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return 'há $minutes min';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return 'há $hours h';
  }

  @override
  String get historyTimeYesterday => 'Ontem';

  @override
  String historyTimeDaysAgo(int days) {
    return 'há $days dias';
  }

  @override
  String get createVideoTitle => 'Criar Novo Vídeo';

  @override
  String get createVideoModeImage => 'Imagem para Vídeo';

  @override
  String get createVideoModeText => 'Texto para Vídeo';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Descreva como você quer que o vídeo fique...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Descreva em detalhes o vídeo que você quer criar...';

  @override
  String get createVideoSelectPhoto => 'Selecionar Foto';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Envie uma foto da galeria ou câmera';

  @override
  String get createVideoSourceGallery => 'Galeria';

  @override
  String get createVideoSourceCamera => 'Câmera';

  @override
  String get createVideoSettingAspectRatio => 'Proporção';

  @override
  String get createVideoSettingQuality => 'Qualidade';

  @override
  String get createVideoSettingDuration => 'Duração';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Segundos';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count tokens';
  }

  @override
  String get createVideoGenerateButton => 'Criar';

  @override
  String get generateStepPickPhoto => 'Selecionar Foto';

  @override
  String get generateStepConfigure => 'Configurações de Vídeo';

  @override
  String get generateStepGenerating => 'Criando';

  @override
  String get generateStepResult => 'Resultado';

  @override
  String get generateTemplateSelected => 'Modelo selecionado';

  @override
  String get generateUploadTitle => 'Envie Sua Foto';

  @override
  String get generateUploadSubtitle =>
      'Selecione uma foto para criar um vídeo com IA';

  @override
  String get generateSourceGallery => 'Galeria';

  @override
  String get generateSourceCamera => 'Câmera';

  @override
  String get generateChangePhoto => 'Trocar';

  @override
  String get generateSettingQuality => 'Qualidade';

  @override
  String get generateSettingDuration => 'Duração';

  @override
  String get generateSettingAspectRatio => 'Proporção';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Segundos';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Criar';

  @override
  String get aiConsentTitle => 'Confirmar processamento por IA';

  @override
  String get aiConsentBody =>
      'As imagens selecionadas serão enviadas aos nossos servidores e compartilhadas com provedores de IA terceirizados somente para gerar este vídeo. Deseja continuar?';

  @override
  String get generateProcessingTitle => 'Criando Seu Vídeo com IA';

  @override
  String generateProcessingTemplate(String name) {
    return 'A IA está analisando sua foto e aplicando o\nefeito $name';
  }

  @override
  String get generateProcessingFree =>
      'A IA está analisando sua foto e\ncriando o vídeo';

  @override
  String get generateProgressAnalyzing => 'Analisando foto...';

  @override
  String get generateProgressApplyingModel => 'Aplicando modelo de IA...';

  @override
  String get generateProgressRenderingFrames =>
      'Renderizando quadros do vídeo...';

  @override
  String get generateProgressMerging => 'Mesclando vídeo...';

  @override
  String get generateProgressFinalTouches => 'Toques finais...';

  @override
  String get generateEtaCompleting => 'Concluindo...';

  @override
  String get generateEta25 => 'Estimativa de 2-5 minutos';

  @override
  String get generateEta13 => 'Aproximadamente 1-3 minutos restantes';

  @override
  String get generateEta1 => 'Menos de 1 minuto restante';

  @override
  String get generateEtaAlmostDone => 'Quase pronto...';

  @override
  String get generateStepLabelAnalyze => 'Analisar';

  @override
  String get generateStepLabelAiModel => 'Modelo IA';

  @override
  String get generateStepLabelRender => 'Renderizar';

  @override
  String get generateStepLabelFinish => 'Finalizar';

  @override
  String get generateResultTitle => 'Seu Vídeo Está Pronto!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return 'Efeito $name aplicado com sucesso';
  }

  @override
  String get generateResultSubtitleFree => 'Vídeo criado com sucesso';

  @override
  String get generateActionShare => 'Compartilhar';

  @override
  String get generateActionFavorite => 'Favorito';

  @override
  String get generateActionSave => 'Salvar';

  @override
  String get generateActionSaving => 'Salvando';

  @override
  String get generateGoHome => 'Ir para Início';

  @override
  String get generateSavedTitle => 'Salvo!';

  @override
  String get generateSaveFailedTitle => 'Não Foi Possível Salvar';

  @override
  String get generateSavedBody => 'Vídeo salvo na galeria com sucesso';

  @override
  String get generateSaveFailedBody => 'Ocorreu um erro, tente novamente';

  @override
  String get generateOpenPhotos => 'Abrir Fotos';

  @override
  String get videoDetailTemplateBadge => 'Modelo';

  @override
  String get videoDetailDescription =>
      'Transforme sua foto em um vídeo incrível com IA usando este efeito';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost tokens';
  }

  @override
  String get videoDetailSwipeHint => 'Deslizar';

  @override
  String get videoDetailCreateButton => 'Criar com Este Modelo';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get favoritesEmptyTitle => 'Nenhum Favorito Ainda';

  @override
  String get favoritesEmptySubtitle =>
      'Toque no ícone de marcador para salvar modelos';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsUpgradeToPremium => 'Assine o Premium';

  @override
  String get settingsUpgradeSubtitle => 'Acesse recursos premium';

  @override
  String get settingsSectionGeneral => 'Geral';

  @override
  String get settingsRestorePurchases => 'Restaurar Compras';

  @override
  String get settingsRateApp => 'Avaliar App';

  @override
  String get settingsShareApp => 'Compartilhar App';

  @override
  String get settingsSupport => 'Suporte';

  @override
  String get settingsSectionLegal => 'Legal';

  @override
  String get settingsPrivacyPolicy => 'Política de Privacidade';

  @override
  String get settingsTermsOfUse => 'Termos de Uso';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Tokens';

  @override
  String get tokenShopSubtitle => 'Crie Mais Vídeos';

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
  String get tokenShopOneTimePayment => 'Pagamento único';

  @override
  String get tokenShopSuccessTitle => 'Sucesso!';

  @override
  String get tokenShopSuccessBody => 'Tokens adicionados à sua conta!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Compra Falhou';

  @override
  String get tokenShopPurchaseUnavailable =>
      'A compra não está disponível no momento, tente novamente mais tarde';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Tentar Novamente';

  @override
  String get errorConnectionTimeout => 'A conexão expirou';

  @override
  String get errorNoInternet => 'Sem conexão com a internet';

  @override
  String get errorRequestCancelled => 'Solicitação cancelada';

  @override
  String get errorTooManyRequests => 'Muitas solicitações, aguarde um momento';

  @override
  String get errorGeneric => 'Ocorreu um erro';

  @override
  String get errorUnexpected => 'Ocorreu um erro inesperado';

  @override
  String get errorVideoCreationFailed => 'Não foi possível criar o vídeo';

  @override
  String get errorVideoLoadFailed => 'Não foi possível carregar o vídeo';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Atualização necessária';

  @override
  String get forceUpdateBody =>
      'Uma nova versão com melhorias importantes está disponível. Atualize para continuar.';

  @override
  String get forceUpdateButton => 'Atualizar agora';
}
