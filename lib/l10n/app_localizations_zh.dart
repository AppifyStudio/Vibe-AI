// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage => '几秒钟把照片变成AI视频！🎬 快来试试 Vidova：';

  @override
  String get categoryTrending => '热门';

  @override
  String get categoryFun => '趣味';

  @override
  String get categoryLifestyle => '生活方式';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => '舞蹈';

  @override
  String get categoryProduct => '产品';

  @override
  String get categoryHoliday => '节日';

  @override
  String get splashSubtitle => '照片转视频制作器';

  @override
  String get onboardSlide1Title => '爆款宝宝舞蹈';

  @override
  String get onboardSlide1Description => '制作百万播放的可爱视频';

  @override
  String get onboardSlide2Title => '让回忆动起来';

  @override
  String get onboardSlide2Description => '将老照片变成逼真的视频';

  @override
  String get onboardSlide3Title => '微缩世界';

  @override
  String get onboardSlide3Description => '把一切变成乐高风格的迷你世界';

  @override
  String get onboardSlide4Title => '吉卜力世界';

  @override
  String get onboardSlide4Description => '把自己变成动漫角色';

  @override
  String get onboardButtonContinue => '继续';

  @override
  String get onboardButtonStart => '开始使用';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => '高级版';

  @override
  String get paywallSubtitle => '解锁所有功能';

  @override
  String get paywallFeatureTemplates => '100+ 模板';

  @override
  String get paywallFeatureTrends => '热门趋势';

  @override
  String get paywallFeatureProcessing => '极速处理';

  @override
  String paywallFeatureTokens(int count) {
    return '$count 代币';
  }

  @override
  String get paywallPlanWeeklyTitle => '周订阅';

  @override
  String get paywallPlanWeeklySubtitle => '自动续订';

  @override
  String get paywallPlanYearlyTitle => '年订阅';

  @override
  String get paywallPlanMonthlyTitle => '月订阅';

  @override
  String get paywallPlanMonthlySubtitle => '省50%  ·  自动续订';

  @override
  String get paywallPlanYearlySubtitle => '省75%  ·  自动续订';

  @override
  String get paywallBestOffer => '最优惠';

  @override
  String get paywallPopular => '热门';

  @override
  String get paywallContinueButton => '继续';

  @override
  String get paywallRenewalDisclosure => '订阅将自动续订，直至取消。可在 App Store 设置中管理或取消。';

  @override
  String get paywallTermsOfUse => '使用条款';

  @override
  String get paywallPrivacyPolicy => '隐私政策';

  @override
  String get paywallRestorePurchases => '恢复购买';

  @override
  String get paywallPurchaseUnavailableTitle => '无法购买';

  @override
  String get paywallPurchaseUnavailableBody => '当前无法购买，请稍后重试。';

  @override
  String get paywallRestoreSuccess => '恢复完成';

  @override
  String get paywallRestoreNotFound => '未找到有效订阅';

  @override
  String get homeAllCategory => '全部';

  @override
  String get homeSeeAll => '查看全部';

  @override
  String get homeNewBadge => '新';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count 个模板';
  }

  @override
  String get historyTitle => '历史记录';

  @override
  String get historyEmptyTitle => '还没有视频';

  @override
  String get historyEmptySubtitle => '你创建的视频将显示在这里';

  @override
  String get historyStatusCompleted => '已完成';

  @override
  String get historyDeleteTitle => '删除视频';

  @override
  String get historyDeleteMessage => '此视频将被永久删除。此操作无法撤消。';

  @override
  String get historyDeleteCancel => '取消';

  @override
  String get historyDeleteConfirm => '删除';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes分钟前';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours小时前';
  }

  @override
  String get historyTimeYesterday => '昨天';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days天前';
  }

  @override
  String get createVideoTitle => '创建新视频';

  @override
  String get createVideoModeImage => '图片转视频';

  @override
  String get createVideoModeText => '文字转视频';

  @override
  String get createVideoPromptOptionalLabel => '提示词';

  @override
  String get createVideoPromptOptionalHint => '描述你想要的视频效果...';

  @override
  String get createVideoPromptLabel => '提示词';

  @override
  String get createVideoPromptHint => '详细描述你想创建的视频...';

  @override
  String get createVideoSelectPhoto => '选择照片';

  @override
  String get createVideoSelectPhotoSubtitle => '从相册或相机上传照片';

  @override
  String get createVideoSourceGallery => '相册';

  @override
  String get createVideoSourceCamera => '相机';

  @override
  String get createVideoSettingAspectRatio => '画面比例';

  @override
  String get createVideoSettingQuality => '画质';

  @override
  String get createVideoSettingDuration => '时长';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count 代币';
  }

  @override
  String get createVideoGenerateButton => '创建';

  @override
  String get generateStepPickPhoto => '选择照片';

  @override
  String get generateStepConfigure => '视频设置';

  @override
  String get generateStepGenerating => '生成中';

  @override
  String get generateStepResult => '结果';

  @override
  String get generateTemplateSelected => '已选择模板';

  @override
  String get generateUploadTitle => '上传你的照片';

  @override
  String get generateUploadSubtitle => '选择一张照片来创建AI视频';

  @override
  String get generateSourceGallery => '相册';

  @override
  String get generateSourceCamera => '相机';

  @override
  String get generateChangePhoto => '更换';

  @override
  String get generateSettingQuality => '画质';

  @override
  String get generateSettingDuration => '时长';

  @override
  String get generateSettingAspectRatio => '画面比例';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds秒';
  }

  @override
  String generateTokenCount(int count) {
    return '$count 代币';
  }

  @override
  String get generateCreateButton => '创建';

  @override
  String get aiConsentTitle => '确认 AI 处理';

  @override
  String get aiConsentBody => '您选择的图片将上传到我们的服务器，并仅为生成此视频而与第三方 AI 提供商共享。是否继续？';

  @override
  String get generateProcessingTitle => '正在创建AI视频';

  @override
  String generateProcessingTemplate(String name) {
    return 'AI正在分析你的照片并应用\n$name效果';
  }

  @override
  String get generateProcessingFree => 'AI正在分析你的照片\n并创建视频';

  @override
  String get generateProgressAnalyzing => '正在分析照片...';

  @override
  String get generateProgressApplyingModel => '正在应用AI模型...';

  @override
  String get generateProgressRenderingFrames => '正在渲染视频帧...';

  @override
  String get generateProgressMerging => '正在合成视频...';

  @override
  String get generateProgressFinalTouches => '最后润色...';

  @override
  String get generateEtaCompleting => '即将完成...';

  @override
  String get generateEta25 => '预计2-5分钟';

  @override
  String get generateEta13 => '预计还需1-3分钟';

  @override
  String get generateEta1 => '不到1分钟';

  @override
  String get generateEtaAlmostDone => '马上就好...';

  @override
  String get generateStepLabelAnalyze => '分析';

  @override
  String get generateStepLabelAiModel => 'AI模型';

  @override
  String get generateStepLabelRender => '渲染';

  @override
  String get generateStepLabelFinish => '完成';

  @override
  String get generateResultTitle => '视频已完成！';

  @override
  String generateResultSubtitleTemplate(String name) {
    return '$name效果已成功应用';
  }

  @override
  String get generateResultSubtitleFree => '视频创建成功';

  @override
  String get generateActionShare => '分享';

  @override
  String get generateActionFavorite => '收藏';

  @override
  String get generateActionSave => '保存';

  @override
  String get generateActionSaving => '保存中';

  @override
  String get generateGoHome => '返回首页';

  @override
  String get generateSavedTitle => '已保存！';

  @override
  String get generateSaveFailedTitle => '保存失败';

  @override
  String get generateSavedBody => '视频已保存到相册';

  @override
  String get generateSaveFailedBody => '出了点问题，请重试';

  @override
  String get generateOpenPhotos => '打开相册';

  @override
  String get videoDetailTemplateBadge => '模板';

  @override
  String get videoDetailDescription => '用这个效果将你的照片变成精彩的AI视频';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost 代币';
  }

  @override
  String get videoDetailSwipeHint => '滑动';

  @override
  String get videoDetailCreateButton => '使用此模板创建';

  @override
  String get favoritesTitle => '收藏';

  @override
  String get favoritesEmptyTitle => '还没有收藏';

  @override
  String get favoritesEmptySubtitle => '点击书签图标来保存模板';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsUpgradeToPremium => '升级到高级版';

  @override
  String get settingsUpgradeSubtitle => '使用高级功能';

  @override
  String get settingsSectionGeneral => '通用';

  @override
  String get settingsRestorePurchases => '恢复购买';

  @override
  String get settingsRateApp => '给个好评';

  @override
  String get settingsShareApp => '分享应用';

  @override
  String get settingsSupport => '帮助与支持';

  @override
  String get settingsSectionLegal => '法律信息';

  @override
  String get settingsPrivacyPolicy => '隐私政策';

  @override
  String get settingsTermsOfUse => '使用条款';

  @override
  String get tokenShopTitle => '额外 ';

  @override
  String get tokenShopTitleHighlight => '代币';

  @override
  String get tokenShopSubtitle => '创建更多视频';

  @override
  String tokenShopBalance(int count) {
    return '余额: $count 代币';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count 代币';
  }

  @override
  String get tokenShopPopularBadge => '热门';

  @override
  String tokenShopBuyButton(String price) {
    return '立即购买  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => '一次性付款';

  @override
  String get tokenShopSuccessTitle => '成功';

  @override
  String get tokenShopSuccessBody => '代币已添加到你的账户！';

  @override
  String get tokenShopPurchaseFailedTitle => '购买失败';

  @override
  String get tokenShopPurchaseUnavailable => '当前无法购买，请稍后重试';

  @override
  String get commonOk => '确定';

  @override
  String get commonRetry => '重试';

  @override
  String get errorConnectionTimeout => '连接超时';

  @override
  String get errorNoInternet => '没有网络连接';

  @override
  String get errorRequestCancelled => '请求已取消';

  @override
  String get errorTooManyRequests => '请求过于频繁，请稍候';

  @override
  String get errorGeneric => '出了点问题';

  @override
  String get errorUnexpected => '发生了意外错误';

  @override
  String get errorVideoCreationFailed => '视频创建失败';

  @override
  String get errorVideoLoadFailed => '视频加载失败';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => '需要更新';

  @override
  String get forceUpdateBody => '包含重要改进的新版本已发布。请更新以继续使用。';

  @override
  String get forceUpdateButton => '立即更新';
}
