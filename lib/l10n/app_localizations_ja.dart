// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage => '写真を数秒でAI動画に！🎬 Vidovaで今すぐ試そう:';

  @override
  String get categoryTrending => 'トレンド';

  @override
  String get categoryFun => '楽しい';

  @override
  String get categoryLifestyle => 'ライフスタイル';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'ダンス';

  @override
  String get categoryProduct => '製品';

  @override
  String get categoryHoliday => 'ホリデー';

  @override
  String get splashSubtitle => '写真から動画を作成';

  @override
  String get onboardSlide1Title => 'バズる赤ちゃんダンス';

  @override
  String get onboardSlide1Description => '数百万回再生されるかわいい動画を作ろう';

  @override
  String get onboardSlide2Title => '思い出を動かそう';

  @override
  String get onboardSlide2Description => '古い写真をリアルな動画に変換';

  @override
  String get onboardSlide3Title => 'ミニチュアの世界';

  @override
  String get onboardSlide3Description => 'すべてをレゴ風の小さな世界に変換';

  @override
  String get onboardSlide4Title => 'ジブリの世界';

  @override
  String get onboardSlide4Description => '自分をアニメキャラに変身させよう';

  @override
  String get onboardButtonContinue => '続ける';

  @override
  String get onboardButtonStart => 'はじめる';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'プレミアム';

  @override
  String get paywallSubtitle => 'すべての機能をアンロック';

  @override
  String get paywallFeatureTemplates => '100以上のテンプレート';

  @override
  String get paywallFeatureTrends => 'バズりトレンド';

  @override
  String get paywallFeatureProcessing => '高速処理';

  @override
  String paywallFeatureTokens(int count) {
    return '$count トークン';
  }

  @override
  String get paywallPlanWeeklyTitle => '週間プラン';

  @override
  String get paywallPlanWeeklySubtitle => '自動更新';

  @override
  String get paywallPlanYearlyTitle => '年間プラン';

  @override
  String get paywallPlanMonthlyTitle => '月間プラン';

  @override
  String get paywallPlanMonthlySubtitle => '50%お得  ·  自動更新';

  @override
  String get paywallPlanYearlySubtitle => '75%お得  ·  自動更新';

  @override
  String get paywallBestOffer => '一番お得';

  @override
  String get paywallPopular => '人気';

  @override
  String get paywallContinueButton => '続ける';

  @override
  String get paywallRenewalDisclosure =>
      'キャンセルするまで自動更新されます。App Storeの設定で管理またはキャンセルできます。';

  @override
  String get paywallTermsOfUse => '利用規約';

  @override
  String get paywallPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get paywallRestorePurchases => '購入を復元';

  @override
  String get paywallPurchaseUnavailableTitle => '購入できません';

  @override
  String get paywallPurchaseUnavailableBody => '現在購入できません。しばらくしてからもう一度お試しください。';

  @override
  String get paywallRestoreSuccess => '復元が完了しました';

  @override
  String get paywallRestoreNotFound => '有効なサブスクリプションが見つかりません';

  @override
  String get homeAllCategory => 'すべて';

  @override
  String get homeSeeAll => 'すべて見る';

  @override
  String get homeNewBadge => '新着';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count テンプレート';
  }

  @override
  String get historyTitle => '履歴';

  @override
  String get historyEmptyTitle => '動画はまだありません';

  @override
  String get historyEmptySubtitle => '作成した動画はここに表示されます';

  @override
  String get historyStatusCompleted => '完了';

  @override
  String get historyDeleteTitle => '動画を削除';

  @override
  String get historyDeleteMessage => 'この動画は完全に削除されます。この操作は元に戻せません。';

  @override
  String get historyDeleteCancel => 'キャンセル';

  @override
  String get historyDeleteConfirm => '削除';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes分前';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours時間前';
  }

  @override
  String get historyTimeYesterday => '昨日';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days日前';
  }

  @override
  String get createVideoTitle => '新しい動画を作成';

  @override
  String get createVideoModeImage => '画像から動画';

  @override
  String get createVideoModeText => 'テキストから動画';

  @override
  String get createVideoPromptOptionalLabel => 'プロンプト';

  @override
  String get createVideoPromptOptionalHint => '動画の仕上がりイメージを説明してください...';

  @override
  String get createVideoPromptLabel => 'プロンプト';

  @override
  String get createVideoPromptHint => '作りたい動画を詳しく説明してください...';

  @override
  String get createVideoSelectPhoto => '写真を選択';

  @override
  String get createVideoSelectPhotoSubtitle => 'ギャラリーまたはカメラから写真をアップロード';

  @override
  String get createVideoSourceGallery => 'ギャラリー';

  @override
  String get createVideoSourceCamera => 'カメラ';

  @override
  String get createVideoSettingAspectRatio => 'アスペクト比';

  @override
  String get createVideoSettingQuality => '画質';

  @override
  String get createVideoSettingDuration => '長さ';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count トークン';
  }

  @override
  String get createVideoGenerateButton => '作成';

  @override
  String get generateStepPickPhoto => '写真を選択';

  @override
  String get generateStepConfigure => '動画設定';

  @override
  String get generateStepGenerating => '作成中';

  @override
  String get generateStepResult => '結果';

  @override
  String get generateTemplateSelected => 'テンプレートを選択しました';

  @override
  String get generateUploadTitle => '写真をアップロード';

  @override
  String get generateUploadSubtitle => 'AI動画を作成する写真を選択してください';

  @override
  String get generateSourceGallery => 'ギャラリー';

  @override
  String get generateSourceCamera => 'カメラ';

  @override
  String get generateChangePhoto => '変更';

  @override
  String get generateSettingQuality => '画質';

  @override
  String get generateSettingDuration => '長さ';

  @override
  String get generateSettingAspectRatio => 'アスペクト比';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String generateTokenCount(int count) {
    return '$count トークン';
  }

  @override
  String get generateCreateButton => '作成';

  @override
  String get aiConsentTitle => 'AI処理の確認';

  @override
  String get aiConsentBody =>
      '選択した画像は、この動画を生成する目的に限り、当社のサーバーへアップロードされ、第三者のAIプロバイダーと共有されます。続けますか？';

  @override
  String get generateProcessingTitle => 'AI動画を作成中';

  @override
  String generateProcessingTemplate(String name) {
    return 'AIが写真を分析して\n$nameエフェクトを適用しています';
  }

  @override
  String get generateProcessingFree => 'AIが写真を分析して\n動画を作成しています';

  @override
  String get generateProgressAnalyzing => '写真を分析中...';

  @override
  String get generateProgressApplyingModel => 'AIモデルを適用中...';

  @override
  String get generateProgressRenderingFrames => '動画フレームをレンダリング中...';

  @override
  String get generateProgressMerging => '動画を結合中...';

  @override
  String get generateProgressFinalTouches => '最終仕上げ中...';

  @override
  String get generateEtaCompleting => '完了中...';

  @override
  String get generateEta25 => '推定2〜5分';

  @override
  String get generateEta13 => '残り約1〜3分';

  @override
  String get generateEta1 => '残り1分未満';

  @override
  String get generateEtaAlmostDone => 'もうすぐ完了...';

  @override
  String get generateStepLabelAnalyze => '分析';

  @override
  String get generateStepLabelAiModel => 'AIモデル';

  @override
  String get generateStepLabelRender => 'レンダリング';

  @override
  String get generateStepLabelFinish => '完了';

  @override
  String get generateResultTitle => '動画が完成しました！';

  @override
  String generateResultSubtitleTemplate(String name) {
    return '$nameエフェクトが正常に適用されました';
  }

  @override
  String get generateResultSubtitleFree => '動画が正常に作成されました';

  @override
  String get generateActionShare => '共有';

  @override
  String get generateActionFavorite => 'お気に入り';

  @override
  String get generateActionSave => '保存';

  @override
  String get generateActionSaving => '保存中';

  @override
  String get generateGoHome => 'ホームに戻る';

  @override
  String get generateSavedTitle => '保存しました！';

  @override
  String get generateSaveFailedTitle => '保存できませんでした';

  @override
  String get generateSavedBody => '動画がギャラリーに保存されました';

  @override
  String get generateSaveFailedBody => 'エラーが発生しました。もう一度お試しください';

  @override
  String get generateOpenPhotos => '写真を開く';

  @override
  String get videoDetailTemplateBadge => 'テンプレート';

  @override
  String get videoDetailDescription => 'このエフェクトで写真を素敵なAI動画に変換しよう';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost トークン';
  }

  @override
  String get videoDetailSwipeHint => 'スワイプ';

  @override
  String get videoDetailCreateButton => 'このテンプレートで作成';

  @override
  String get favoritesTitle => 'お気に入り';

  @override
  String get favoritesEmptyTitle => 'お気に入りはまだありません';

  @override
  String get favoritesEmptySubtitle => 'ブックマークアイコンをタップしてテンプレートを保存';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsUpgradeToPremium => 'プレミアムにアップグレード';

  @override
  String get settingsUpgradeSubtitle => 'プレミアム機能にアクセス';

  @override
  String get settingsSectionGeneral => '一般';

  @override
  String get settingsRestorePurchases => '購入を復元';

  @override
  String get settingsRateApp => 'アプリを評価';

  @override
  String get settingsShareApp => 'アプリを共有';

  @override
  String get settingsSupport => 'サポート';

  @override
  String get settingsSectionLegal => '法的情報';

  @override
  String get settingsPrivacyPolicy => 'プライバシーポリシー';

  @override
  String get settingsTermsOfUse => '利用規約';

  @override
  String get tokenShopTitle => '追加 ';

  @override
  String get tokenShopTitleHighlight => 'トークン';

  @override
  String get tokenShopSubtitle => 'もっと動画を作ろう';

  @override
  String tokenShopBalance(int count) {
    return '残高: $count トークン';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count トークン';
  }

  @override
  String get tokenShopPopularBadge => '人気';

  @override
  String tokenShopBuyButton(String price) {
    return '購入  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => '買い切り';

  @override
  String get tokenShopSuccessTitle => '成功';

  @override
  String get tokenShopSuccessBody => 'トークンがアカウントに追加されました！';

  @override
  String get tokenShopPurchaseFailedTitle => '購入に失敗しました';

  @override
  String get tokenShopPurchaseUnavailable => '現在購入できません。しばらくしてからもう一度お試しください';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => '再試行';

  @override
  String get errorConnectionTimeout => '接続がタイムアウトしました';

  @override
  String get errorNoInternet => 'インターネット接続がありません';

  @override
  String get errorRequestCancelled => 'リクエストがキャンセルされました';

  @override
  String get errorTooManyRequests => 'リクエストが多すぎます。少々お待ちください';

  @override
  String get errorGeneric => 'エラーが発生しました';

  @override
  String get errorUnexpected => '予期しないエラーが発生しました';

  @override
  String get errorVideoCreationFailed => '動画を作成できませんでした';

  @override
  String get errorVideoLoadFailed => '動画を読み込めませんでした';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'アップデートが必要です';

  @override
  String get forceUpdateBody => '重要な改善を含む新しいバージョンが利用可能です。続行するにはアップデートしてください。';

  @override
  String get forceUpdateButton => '今すぐアップデート';
}
