// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage => '사진을 몇 초 만에 AI 영상으로! 🎬 지금 Vidova로 만들어보세요:';

  @override
  String get categoryTrending => '트렌드';

  @override
  String get categoryFun => '재미';

  @override
  String get categoryLifestyle => '라이프스타일';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => '댄스';

  @override
  String get categoryProduct => '제품';

  @override
  String get categoryHoliday => '홀리데이';

  @override
  String get splashSubtitle => '사진을 동영상으로';

  @override
  String get onboardSlide1Title => '인기 폭발 아기 댄스';

  @override
  String get onboardSlide1Description => '수백만 조회수의 귀여운 영상을 만들어 보세요';

  @override
  String get onboardSlide2Title => '추억에 생명을';

  @override
  String get onboardSlide2Description => '오래된 사진을 실감나는 동영상으로 변환';

  @override
  String get onboardSlide3Title => '미니어처 세계';

  @override
  String get onboardSlide3Description => '모든 것을 레고 같은 작은 세계로 변환';

  @override
  String get onboardSlide4Title => '지브리 세계';

  @override
  String get onboardSlide4Description => '나를 애니메이션 캐릭터로 변신';

  @override
  String get onboardButtonContinue => '계속';

  @override
  String get onboardButtonStart => '시작하기';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => '프리미엄';

  @override
  String get paywallSubtitle => '모든 기능 잠금 해제';

  @override
  String get paywallFeatureTemplates => '100개 이상의 템플릿';

  @override
  String get paywallFeatureTrends => '인기 트렌드';

  @override
  String get paywallFeatureProcessing => '빠른 처리';

  @override
  String paywallFeatureTokens(int count) {
    return '$count 토큰';
  }

  @override
  String get paywallPlanWeeklyTitle => '주간';

  @override
  String get paywallPlanWeeklySubtitle => '자동 갱신';

  @override
  String get paywallPlanYearlyTitle => '연간';

  @override
  String get paywallPlanMonthlyTitle => '월간';

  @override
  String get paywallPlanMonthlySubtitle => '50% 절약  ·  자동 갱신';

  @override
  String get paywallPlanYearlySubtitle => '75% 절약  ·  자동 갱신';

  @override
  String get paywallBestOffer => '최고 혜택';

  @override
  String get paywallPopular => '인기';

  @override
  String get paywallContinueButton => '계속';

  @override
  String get paywallRenewalDisclosure =>
      '취소할 때까지 자동 갱신됩니다. App Store 설정에서 관리하거나 취소할 수 있습니다.';

  @override
  String get paywallTermsOfUse => '이용약관';

  @override
  String get paywallPrivacyPolicy => '개인정보처리방침';

  @override
  String get paywallRestorePurchases => '구매 복원';

  @override
  String get paywallPurchaseUnavailableTitle => '구매 불가';

  @override
  String get paywallPurchaseUnavailableBody => '현재 구매가 불가능합니다. 나중에 다시 시도해 주세요.';

  @override
  String get paywallRestoreSuccess => '복원이 완료되었습니다';

  @override
  String get paywallRestoreNotFound => '활성 구독을 찾을 수 없습니다';

  @override
  String get homeAllCategory => '전체';

  @override
  String get homeSeeAll => '전체 보기';

  @override
  String get homeNewBadge => '새로운';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count개 템플릿';
  }

  @override
  String get historyTitle => '기록';

  @override
  String get historyEmptyTitle => '아직 영상이 없어요';

  @override
  String get historyEmptySubtitle => '만든 영상이 여기에 표시됩니다';

  @override
  String get historyStatusCompleted => '완료';

  @override
  String get historyDeleteTitle => '영상 삭제';

  @override
  String get historyDeleteMessage => '이 영상은 영구적으로 삭제됩니다. 이 작업은 취소할 수 없습니다.';

  @override
  String get historyDeleteCancel => '취소';

  @override
  String get historyDeleteConfirm => '삭제';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes분 전';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours시간 전';
  }

  @override
  String get historyTimeYesterday => '어제';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days일 전';
  }

  @override
  String get createVideoTitle => '새 영상 만들기';

  @override
  String get createVideoModeImage => '이미지를 영상으로';

  @override
  String get createVideoModeText => '텍스트를 영상으로';

  @override
  String get createVideoPromptOptionalLabel => '프롬프트';

  @override
  String get createVideoPromptOptionalHint => '원하는 영상 스타일을 설명해 주세요...';

  @override
  String get createVideoPromptLabel => '프롬프트';

  @override
  String get createVideoPromptHint => '만들고 싶은 영상을 자세히 설명해 주세요...';

  @override
  String get createVideoSelectPhoto => '사진 선택';

  @override
  String get createVideoSelectPhotoSubtitle => '갤러리 또는 카메라에서 사진 업로드';

  @override
  String get createVideoSourceGallery => '갤러리';

  @override
  String get createVideoSourceCamera => '카메라';

  @override
  String get createVideoSettingAspectRatio => '화면 비율';

  @override
  String get createVideoSettingQuality => '화질';

  @override
  String get createVideoSettingDuration => '길이';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count 토큰';
  }

  @override
  String get createVideoGenerateButton => '만들기';

  @override
  String get generateStepPickPhoto => '사진 선택';

  @override
  String get generateStepConfigure => '영상 설정';

  @override
  String get generateStepGenerating => '생성 중';

  @override
  String get generateStepResult => '결과';

  @override
  String get generateTemplateSelected => '템플릿이 선택되었습니다';

  @override
  String get generateUploadTitle => '사진 업로드';

  @override
  String get generateUploadSubtitle => 'AI 영상을 만들 사진을 선택하세요';

  @override
  String get generateSourceGallery => '갤러리';

  @override
  String get generateSourceCamera => '카메라';

  @override
  String get generateChangePhoto => '변경';

  @override
  String get generateSettingQuality => '화질';

  @override
  String get generateSettingDuration => '길이';

  @override
  String get generateSettingAspectRatio => '화면 비율';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String generateTokenCount(int count) {
    return '$count 토큰';
  }

  @override
  String get generateCreateButton => '만들기';

  @override
  String get aiConsentTitle => 'AI 처리 확인';

  @override
  String get aiConsentBody =>
      '선택한 이미지는 이 동영상을 생성하기 위한 목적으로만 당사 서버에 업로드되고 제3자 AI 제공업체와 공유됩니다. 계속하시겠습니까?';

  @override
  String get generateProcessingTitle => 'AI 영상 생성 중';

  @override
  String generateProcessingTemplate(String name) {
    return 'AI가 사진을 분석하고\n$name 효과를 적용하고 있어요';
  }

  @override
  String get generateProcessingFree => 'AI가 사진을 분석하고\n영상을 만들고 있어요';

  @override
  String get generateProgressAnalyzing => '사진 분석 중...';

  @override
  String get generateProgressApplyingModel => 'AI 모델 적용 중...';

  @override
  String get generateProgressRenderingFrames => '영상 프레임 렌더링 중...';

  @override
  String get generateProgressMerging => '영상 합치는 중...';

  @override
  String get generateProgressFinalTouches => '마무리 작업 중...';

  @override
  String get generateEtaCompleting => '완료 중...';

  @override
  String get generateEta25 => '예상 2~5분';

  @override
  String get generateEta13 => '약 1~3분 남음';

  @override
  String get generateEta1 => '1분 미만 남음';

  @override
  String get generateEtaAlmostDone => '거의 다 됐어요...';

  @override
  String get generateStepLabelAnalyze => '분석';

  @override
  String get generateStepLabelAiModel => 'AI 모델';

  @override
  String get generateStepLabelRender => '렌더링';

  @override
  String get generateStepLabelFinish => '완료';

  @override
  String get generateResultTitle => '영상이 완성됐어요!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return '$name 효과가 적용되었습니다';
  }

  @override
  String get generateResultSubtitleFree => '영상이 성공적으로 만들어졌습니다';

  @override
  String get generateActionShare => '공유';

  @override
  String get generateActionFavorite => '즐겨찾기';

  @override
  String get generateActionSave => '저장';

  @override
  String get generateActionSaving => '저장 중';

  @override
  String get generateGoHome => '홈으로';

  @override
  String get generateSavedTitle => '저장 완료!';

  @override
  String get generateSaveFailedTitle => '저장할 수 없습니다';

  @override
  String get generateSavedBody => '영상이 갤러리에 저장되었습니다';

  @override
  String get generateSaveFailedBody => '오류가 발생했습니다. 다시 시도해 주세요';

  @override
  String get generateOpenPhotos => '사진 앱 열기';

  @override
  String get videoDetailTemplateBadge => '템플릿';

  @override
  String get videoDetailDescription => '이 효과로 사진을 멋진 AI 영상으로 변환해 보세요';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost 토큰';
  }

  @override
  String get videoDetailSwipeHint => '스와이프';

  @override
  String get videoDetailCreateButton => '이 템플릿으로 만들기';

  @override
  String get favoritesTitle => '즐겨찾기';

  @override
  String get favoritesEmptyTitle => '즐겨찾기가 아직 없어요';

  @override
  String get favoritesEmptySubtitle => '북마크 아이콘을 눌러 템플릿을 저장하세요';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsUpgradeToPremium => '프리미엄으로 업그레이드';

  @override
  String get settingsUpgradeSubtitle => '프리미엄 기능 이용';

  @override
  String get settingsSectionGeneral => '일반';

  @override
  String get settingsRestorePurchases => '구매 복원';

  @override
  String get settingsRateApp => '앱 평가하기';

  @override
  String get settingsShareApp => '앱 공유하기';

  @override
  String get settingsSupport => '고객 지원';

  @override
  String get settingsSectionLegal => '법적 고지';

  @override
  String get settingsPrivacyPolicy => '개인정보처리방침';

  @override
  String get settingsTermsOfUse => '이용약관';

  @override
  String get tokenShopTitle => '추가 ';

  @override
  String get tokenShopTitleHighlight => '토큰';

  @override
  String get tokenShopSubtitle => '더 많은 영상을 만들어 보세요';

  @override
  String tokenShopBalance(int count) {
    return '잔액: $count 토큰';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count 토큰';
  }

  @override
  String get tokenShopPopularBadge => '인기';

  @override
  String tokenShopBuyButton(String price) {
    return '구매  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => '일회성 결제';

  @override
  String get tokenShopSuccessTitle => '성공';

  @override
  String get tokenShopSuccessBody => '토큰이 계정에 추가되었습니다!';

  @override
  String get tokenShopPurchaseFailedTitle => '구매 실패';

  @override
  String get tokenShopPurchaseUnavailable => '현재 구매가 불가능합니다. 나중에 다시 시도해 주세요';

  @override
  String get commonOk => '확인';

  @override
  String get commonRetry => '다시 시도';

  @override
  String get errorConnectionTimeout => '연결 시간이 초과되었습니다';

  @override
  String get errorNoInternet => '인터넷에 연결되어 있지 않습니다';

  @override
  String get errorRequestCancelled => '요청이 취소되었습니다';

  @override
  String get errorTooManyRequests => '요청이 너무 많습니다. 잠시 후 다시 시도해 주세요';

  @override
  String get errorGeneric => '오류가 발생했습니다';

  @override
  String get errorUnexpected => '예기치 않은 오류가 발생했습니다';

  @override
  String get errorVideoCreationFailed => '영상을 만들 수 없습니다';

  @override
  String get errorVideoLoadFailed => '영상을 불러올 수 없습니다';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => '업데이트 필요';

  @override
  String get forceUpdateBody =>
      '중요한 개선 사항이 포함된 새 버전을 사용할 수 있습니다. 계속하려면 업데이트하세요.';

  @override
  String get forceUpdateButton => '지금 업데이트';
}
