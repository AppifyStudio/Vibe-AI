// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Преврати свои фото в ИИ-видео за секунды! 🎬 Попробуй Vidova:';

  @override
  String get categoryTrending => 'Тренды';

  @override
  String get categoryFun => 'Веселье';

  @override
  String get categoryLifestyle => 'Стиль жизни';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Танцы';

  @override
  String get categoryProduct => 'Продукт';

  @override
  String get categoryHoliday => 'Праздники';

  @override
  String get splashSubtitle => 'Видео из фото с ИИ';

  @override
  String get onboardSlide1Title => 'Вирусные танцы малышей';

  @override
  String get onboardSlide1Description =>
      'Создавай милые видео с миллионами просмотров';

  @override
  String get onboardSlide2Title => 'Оживи воспоминания';

  @override
  String get onboardSlide2Description =>
      'Превращай старые фото в реалистичные видео';

  @override
  String get onboardSlide3Title => 'Миниатюрный мир';

  @override
  String get onboardSlide3Description =>
      'Превращай всё в крошечный мир в стиле LEGO';

  @override
  String get onboardSlide4Title => 'Мир Ghibli';

  @override
  String get onboardSlide4Description => 'Превратись в персонажа аниме';

  @override
  String get onboardButtonContinue => 'Далее';

  @override
  String get onboardButtonStart => 'Начать';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Премиум';

  @override
  String get paywallSubtitle => 'Открой все функции';

  @override
  String get paywallFeatureTemplates => '100+ шаблонов';

  @override
  String get paywallFeatureTrends => 'Вирусные тренды';

  @override
  String get paywallFeatureProcessing => 'Быстрая обработка';

  @override
  String paywallFeatureTokens(int count) {
    return '$count токенов';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Неделя';

  @override
  String get paywallPlanWeeklySubtitle => 'Автопродление';

  @override
  String get paywallPlanYearlyTitle => 'Год';

  @override
  String get paywallPlanMonthlyTitle => 'Месяц';

  @override
  String get paywallPlanMonthlySubtitle => 'Экономия 50%  ·  Автопродление';

  @override
  String get paywallPlanYearlySubtitle => 'Экономия 75%  ·  Автопродление';

  @override
  String get paywallBestOffer => 'Лучшее предложение';

  @override
  String get paywallPopular => 'Популярный';

  @override
  String get paywallContinueButton => 'Продолжить';

  @override
  String get paywallRenewalDisclosure =>
      'Автоматически продлевается до отмены. Управление и отмена доступны в настройках App Store.';

  @override
  String get paywallTermsOfUse => 'Условия использования';

  @override
  String get paywallPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get paywallRestorePurchases => 'Восстановить покупки';

  @override
  String get paywallPurchaseUnavailableTitle => 'Покупка недоступна';

  @override
  String get paywallPurchaseUnavailableBody =>
      'Покупка сейчас недоступна, попробуй позже.';

  @override
  String get paywallRestoreSuccess => 'Восстановление завершено';

  @override
  String get paywallRestoreNotFound => 'Активная подписка не найдена';

  @override
  String get homeAllCategory => 'Все';

  @override
  String get homeSeeAll => 'Смотреть все';

  @override
  String get homeNewBadge => 'НОВОЕ';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count шаблонов';
  }

  @override
  String get historyTitle => 'История';

  @override
  String get historyEmptyTitle => 'Пока нет видео';

  @override
  String get historyEmptySubtitle => 'Созданные видео появятся здесь';

  @override
  String get historyStatusCompleted => 'Готово';

  @override
  String get historyDeleteTitle => 'Удалить видео';

  @override
  String get historyDeleteMessage =>
      'Это видео будет удалено навсегда. Это действие нельзя отменить.';

  @override
  String get historyDeleteCancel => 'Отмена';

  @override
  String get historyDeleteConfirm => 'Удалить';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes мин. назад';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours ч. назад';
  }

  @override
  String get historyTimeYesterday => 'Вчера';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days дн. назад';
  }

  @override
  String get createVideoTitle => 'Создать новое видео';

  @override
  String get createVideoModeImage => 'Фото в видео';

  @override
  String get createVideoModeText => 'Текст в видео';

  @override
  String get createVideoPromptOptionalLabel => 'Промпт';

  @override
  String get createVideoPromptOptionalHint =>
      'Опиши, как должно выглядеть видео...';

  @override
  String get createVideoPromptLabel => 'Промпт';

  @override
  String get createVideoPromptHint =>
      'Подробно опиши видео, которое хочешь создать...';

  @override
  String get createVideoSelectPhoto => 'Выбрать фото';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Загрузи фото из галереи или с камеры';

  @override
  String get createVideoSourceGallery => 'Галерея';

  @override
  String get createVideoSourceCamera => 'Камера';

  @override
  String get createVideoSettingAspectRatio => 'Соотношение сторон';

  @override
  String get createVideoSettingQuality => 'Качество';

  @override
  String get createVideoSettingDuration => 'Длительность';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds секунд';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count токенов';
  }

  @override
  String get createVideoGenerateButton => 'Создать';

  @override
  String get generateStepPickPhoto => 'Выбор фото';

  @override
  String get generateStepConfigure => 'Настройки видео';

  @override
  String get generateStepGenerating => 'Создание';

  @override
  String get generateStepResult => 'Результат';

  @override
  String get generateTemplateSelected => 'Шаблон выбран';

  @override
  String get generateUploadTitle => 'Загрузи своё фото';

  @override
  String get generateUploadSubtitle => 'Выбери фото для создания ИИ-видео';

  @override
  String get generateSourceGallery => 'Галерея';

  @override
  String get generateSourceCamera => 'Камера';

  @override
  String get generateChangePhoto => 'Изменить';

  @override
  String get generateSettingQuality => 'Качество';

  @override
  String get generateSettingDuration => 'Длительность';

  @override
  String get generateSettingAspectRatio => 'Соотношение сторон';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds секунд';
  }

  @override
  String generateTokenCount(int count) {
    return '$count токен';
  }

  @override
  String get generateCreateButton => 'Создать';

  @override
  String get aiConsentTitle => 'Подтвердите обработку ИИ';

  @override
  String get aiConsentBody =>
      'Выбранные изображения будут загружены на наши серверы и переданы сторонним поставщикам ИИ только для создания этого видео. Продолжить?';

  @override
  String get generateProcessingTitle => 'Создаём твоё ИИ-видео';

  @override
  String generateProcessingTemplate(String name) {
    return 'ИИ анализирует твоё фото и применяет\nэффект $name';
  }

  @override
  String get generateProcessingFree =>
      'ИИ анализирует твоё фото и\nсоздаёт видео';

  @override
  String get generateProgressAnalyzing => 'Анализ фото...';

  @override
  String get generateProgressApplyingModel => 'Применение ИИ-модели...';

  @override
  String get generateProgressRenderingFrames => 'Рендеринг кадров...';

  @override
  String get generateProgressMerging => 'Сборка видео...';

  @override
  String get generateProgressFinalTouches => 'Финальные штрихи...';

  @override
  String get generateEtaCompleting => 'Завершение...';

  @override
  String get generateEta25 => 'Примерно 2–5 минут';

  @override
  String get generateEta13 => 'Осталось примерно 1–3 минуты';

  @override
  String get generateEta1 => 'Осталось менее 1 минуты';

  @override
  String get generateEtaAlmostDone => 'Почти готово...';

  @override
  String get generateStepLabelAnalyze => 'Анализ';

  @override
  String get generateStepLabelAiModel => 'ИИ-модель';

  @override
  String get generateStepLabelRender => 'Рендер';

  @override
  String get generateStepLabelFinish => 'Готово';

  @override
  String get generateResultTitle => 'Твоё видео готово!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return 'Эффект $name успешно применён';
  }

  @override
  String get generateResultSubtitleFree => 'Видео успешно создано';

  @override
  String get generateActionShare => 'Поделиться';

  @override
  String get generateActionFavorite => 'Избранное';

  @override
  String get generateActionSave => 'Сохранить';

  @override
  String get generateActionSaving => 'Сохранение';

  @override
  String get generateGoHome => 'На главную';

  @override
  String get generateSavedTitle => 'Сохранено!';

  @override
  String get generateSaveFailedTitle => 'Не удалось сохранить';

  @override
  String get generateSavedBody => 'Видео сохранено в галерею';

  @override
  String get generateSaveFailedBody => 'Произошла ошибка, попробуй ещё раз';

  @override
  String get generateOpenPhotos => 'Открыть Фото';

  @override
  String get videoDetailTemplateBadge => 'Шаблон';

  @override
  String get videoDetailDescription =>
      'Преврати своё фото в потрясающее ИИ-видео с этим эффектом';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost токенов';
  }

  @override
  String get videoDetailSwipeHint => 'Свайп';

  @override
  String get videoDetailCreateButton => 'Создать с этим шаблоном';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get favoritesEmptyTitle => 'Пока нет избранного';

  @override
  String get favoritesEmptySubtitle =>
      'Нажми на закладку, чтобы сохранить шаблоны';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsUpgradeToPremium => 'Перейти на Премиум';

  @override
  String get settingsUpgradeSubtitle => 'Доступ к премиум-функциям';

  @override
  String get settingsSectionGeneral => 'Основные';

  @override
  String get settingsRestorePurchases => 'Восстановить покупки';

  @override
  String get settingsRateApp => 'Оценить приложение';

  @override
  String get settingsShareApp => 'Поделиться приложением';

  @override
  String get settingsSupport => 'Поддержка';

  @override
  String get settingsSectionLegal => 'Правовая информация';

  @override
  String get settingsPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get settingsTermsOfUse => 'Условия использования';

  @override
  String get tokenShopTitle => 'Дополнительные ';

  @override
  String get tokenShopTitleHighlight => 'Токены';

  @override
  String get tokenShopSubtitle => 'Создавай больше видео';

  @override
  String tokenShopBalance(int count) {
    return 'Баланс: $count токенов';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count токенов';
  }

  @override
  String get tokenShopPopularBadge => 'Популярное';

  @override
  String tokenShopBuyButton(String price) {
    return 'Купить  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Разовый платёж';

  @override
  String get tokenShopSuccessTitle => 'Успешно';

  @override
  String get tokenShopSuccessBody => 'Токены добавлены на твой аккаунт!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Покупка не удалась';

  @override
  String get tokenShopPurchaseUnavailable =>
      'Покупка сейчас недоступна, попробуй позже';

  @override
  String get commonOk => 'ОК';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get errorConnectionTimeout => 'Время соединения истекло';

  @override
  String get errorNoInternet => 'Нет подключения к интернету';

  @override
  String get errorRequestCancelled => 'Запрос отменён';

  @override
  String get errorTooManyRequests => 'Слишком много запросов, подожди немного';

  @override
  String get errorGeneric => 'Произошла ошибка';

  @override
  String get errorUnexpected => 'Произошла непредвиденная ошибка';

  @override
  String get errorVideoCreationFailed => 'Не удалось создать видео';

  @override
  String get errorVideoLoadFailed => 'Не удалось загрузить видео';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Требуется обновление';

  @override
  String get forceUpdateBody =>
      'Доступна новая версия с важными улучшениями. Обновите, чтобы продолжить.';

  @override
  String get forceUpdateButton => 'Обновить сейчас';
}
