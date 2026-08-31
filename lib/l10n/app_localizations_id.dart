// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Vidova';

  @override
  String get shareAppMessage =>
      'Ubah fotomu jadi video AI dalam hitungan detik! 🎬 Coba Vidova sekarang:';

  @override
  String get categoryTrending => 'Tren';

  @override
  String get categoryFun => 'Seru';

  @override
  String get categoryLifestyle => 'Gaya Hidup';

  @override
  String get category3d => '3D';

  @override
  String get categoryDance => 'Tari';

  @override
  String get categoryProduct => 'Produk';

  @override
  String get categoryHoliday => 'Liburan';

  @override
  String get splashSubtitle => 'Pembuat Video dari Foto';

  @override
  String get onboardSlide1Title => 'Tarian Bayi Viral';

  @override
  String get onboardSlide1Description =>
      'Buat video lucu dengan jutaan penonton';

  @override
  String get onboardSlide2Title => 'Hidupkan Kenangan';

  @override
  String get onboardSlide2Description => 'Ubah foto lama jadi video realistis';

  @override
  String get onboardSlide3Title => 'Dunia Miniatur';

  @override
  String get onboardSlide3Description =>
      'Ubah semuanya jadi dunia kecil mirip LEGO';

  @override
  String get onboardSlide4Title => 'Dunia Ghibli';

  @override
  String get onboardSlide4Description => 'Ubah dirimu jadi karakter anime';

  @override
  String get onboardButtonContinue => 'Lanjut';

  @override
  String get onboardButtonStart => 'Mulai Sekarang';

  @override
  String get paywallTitle => 'Vidova ';

  @override
  String get paywallTitleHighlight => 'Premium';

  @override
  String get paywallSubtitle => 'Buka Semua Fitur';

  @override
  String get paywallFeatureTemplates => '100+ Template';

  @override
  String get paywallFeatureTrends => 'Tren Viral';

  @override
  String get paywallFeatureProcessing => 'Proses Cepat';

  @override
  String paywallFeatureTokens(int count) {
    return '$count Token';
  }

  @override
  String get paywallPlanWeeklyTitle => 'Mingguan';

  @override
  String get paywallPlanWeeklySubtitle => 'Perpanjangan otomatis';

  @override
  String get paywallPlanYearlyTitle => 'Tahunan';

  @override
  String get paywallPlanMonthlyTitle => 'Bulanan';

  @override
  String get paywallPlanMonthlySubtitle =>
      'Hemat 50%  ·  Perpanjangan otomatis';

  @override
  String get paywallPlanYearlySubtitle => 'Hemat 75%  ·  Perpanjangan otomatis';

  @override
  String get paywallBestOffer => 'Penawaran Terbaik';

  @override
  String get paywallPopular => 'Populer';

  @override
  String get paywallContinueButton => 'Lanjut';

  @override
  String get paywallRenewalDisclosure =>
      'Diperpanjang otomatis hingga dibatalkan. Kelola atau batalkan di pengaturan App Store.';

  @override
  String get paywallTermsOfUse => 'Ketentuan Penggunaan';

  @override
  String get paywallPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get paywallRestorePurchases => 'Pulihkan Pembelian';

  @override
  String get paywallPurchaseUnavailableTitle => 'Pembelian Tidak Tersedia';

  @override
  String get paywallPurchaseUnavailableBody =>
      'Pembelian saat ini tidak tersedia, silakan coba lagi nanti.';

  @override
  String get paywallRestoreSuccess => 'Pemulihan berhasil';

  @override
  String get paywallRestoreNotFound => 'Tidak ditemukan langganan aktif';

  @override
  String get homeAllCategory => 'Semua';

  @override
  String get homeSeeAll => 'Lihat Semua';

  @override
  String get homeNewBadge => 'BARU';

  @override
  String categoryDetailTemplateCount(int count) {
    return '$count template';
  }

  @override
  String get historyTitle => 'Riwayat';

  @override
  String get historyEmptyTitle => 'Belum Ada Video';

  @override
  String get historyEmptySubtitle => 'Video yang kamu buat akan muncul di sini';

  @override
  String get historyStatusCompleted => 'Selesai';

  @override
  String get historyDeleteTitle => 'Hapus Video';

  @override
  String get historyDeleteMessage =>
      'Video ini akan dihapus secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get historyDeleteCancel => 'Batal';

  @override
  String get historyDeleteConfirm => 'Hapus';

  @override
  String historyTimeMinutesAgo(int minutes) {
    return '$minutes menit lalu';
  }

  @override
  String historyTimeHoursAgo(int hours) {
    return '$hours jam lalu';
  }

  @override
  String get historyTimeYesterday => 'Kemarin';

  @override
  String historyTimeDaysAgo(int days) {
    return '$days hari lalu';
  }

  @override
  String get createVideoTitle => 'Buat Video Baru';

  @override
  String get createVideoModeImage => 'Foto ke Video';

  @override
  String get createVideoModeText => 'Teks ke Video';

  @override
  String get createVideoPromptOptionalLabel => 'Prompt';

  @override
  String get createVideoPromptOptionalHint =>
      'Jelaskan tampilan video yang kamu inginkan...';

  @override
  String get createVideoPromptLabel => 'Prompt';

  @override
  String get createVideoPromptHint =>
      'Jelaskan video yang ingin kamu buat secara detail...';

  @override
  String get createVideoSelectPhoto => 'Pilih Foto';

  @override
  String get createVideoSelectPhotoSubtitle =>
      'Upload foto dari galeri atau kamera';

  @override
  String get createVideoSourceGallery => 'Galeri';

  @override
  String get createVideoSourceCamera => 'Kamera';

  @override
  String get createVideoSettingAspectRatio => 'Rasio Aspek';

  @override
  String get createVideoSettingQuality => 'Kualitas';

  @override
  String get createVideoSettingDuration => 'Durasi';

  @override
  String createVideoDurationSeconds(String seconds) {
    return '$seconds Detik';
  }

  @override
  String createVideoTokenCount(int count) {
    return '$count token';
  }

  @override
  String get createVideoGenerateButton => 'Buat';

  @override
  String get generateStepPickPhoto => 'Pilih Foto';

  @override
  String get generateStepConfigure => 'Pengaturan Video';

  @override
  String get generateStepGenerating => 'Membuat';

  @override
  String get generateStepResult => 'Hasil';

  @override
  String get generateTemplateSelected => 'Template dipilih';

  @override
  String get generateUploadTitle => 'Upload Fotomu';

  @override
  String get generateUploadSubtitle => 'Pilih foto untuk membuat video AI';

  @override
  String get generateSourceGallery => 'Galeri';

  @override
  String get generateSourceCamera => 'Kamera';

  @override
  String get generateChangePhoto => 'Ganti';

  @override
  String get generateSettingQuality => 'Kualitas';

  @override
  String get generateSettingDuration => 'Durasi';

  @override
  String get generateSettingAspectRatio => 'Rasio Aspek';

  @override
  String generateDurationSeconds(String seconds) {
    return '$seconds Detik';
  }

  @override
  String generateTokenCount(int count) {
    return '$count token';
  }

  @override
  String get generateCreateButton => 'Buat';

  @override
  String get aiConsentTitle => 'Konfirmasi Pemrosesan AI';

  @override
  String get aiConsentBody =>
      'Gambar yang dipilih akan diunggah ke server kami dan dibagikan kepada penyedia AI pihak ketiga hanya untuk membuat video ini. Apakah Anda ingin melanjutkan?';

  @override
  String get generateProcessingTitle => 'Membuat Video AI Kamu';

  @override
  String generateProcessingTemplate(String name) {
    return 'AI sedang menganalisis fotomu dan menerapkan\nefek $name';
  }

  @override
  String get generateProcessingFree =>
      'AI sedang menganalisis fotomu dan\nmembuat video';

  @override
  String get generateProgressAnalyzing => 'Menganalisis foto...';

  @override
  String get generateProgressApplyingModel => 'Menerapkan model AI...';

  @override
  String get generateProgressRenderingFrames => 'Merender frame video...';

  @override
  String get generateProgressMerging => 'Menggabungkan video...';

  @override
  String get generateProgressFinalTouches => 'Sentuhan akhir...';

  @override
  String get generateEtaCompleting => 'Menyelesaikan...';

  @override
  String get generateEta25 => 'Estimasi 2-5 menit';

  @override
  String get generateEta13 => 'Estimasi 1-3 menit tersisa';

  @override
  String get generateEta1 => 'Kurang dari 1 menit tersisa';

  @override
  String get generateEtaAlmostDone => 'Hampir selesai...';

  @override
  String get generateStepLabelAnalyze => 'Analisis';

  @override
  String get generateStepLabelAiModel => 'Model AI';

  @override
  String get generateStepLabelRender => 'Render';

  @override
  String get generateStepLabelFinish => 'Selesai';

  @override
  String get generateResultTitle => 'Videomu Sudah Siap!';

  @override
  String generateResultSubtitleTemplate(String name) {
    return 'Efek $name berhasil diterapkan';
  }

  @override
  String get generateResultSubtitleFree => 'Video berhasil dibuat';

  @override
  String get generateActionShare => 'Bagikan';

  @override
  String get generateActionFavorite => 'Favorit';

  @override
  String get generateActionSave => 'Simpan';

  @override
  String get generateActionSaving => 'Menyimpan';

  @override
  String get generateGoHome => 'Ke Beranda';

  @override
  String get generateSavedTitle => 'Tersimpan!';

  @override
  String get generateSaveFailedTitle => 'Gagal Menyimpan';

  @override
  String get generateSavedBody => 'Video berhasil disimpan ke galeri';

  @override
  String get generateSaveFailedBody => 'Terjadi kesalahan, silakan coba lagi';

  @override
  String get generateOpenPhotos => 'Buka Foto';

  @override
  String get videoDetailTemplateBadge => 'Template';

  @override
  String get videoDetailDescription =>
      'Ubah fotomu jadi video AI yang menakjubkan dengan efek ini';

  @override
  String videoDetailTokenCost(int cost) {
    return '$cost token';
  }

  @override
  String get videoDetailSwipeHint => 'Geser';

  @override
  String get videoDetailCreateButton => 'Buat dengan Template Ini';

  @override
  String get favoritesTitle => 'Favorit';

  @override
  String get favoritesEmptyTitle => 'Belum Ada Favorit';

  @override
  String get favoritesEmptySubtitle =>
      'Ketuk ikon bookmark untuk menyimpan template';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsUpgradeToPremium => 'Upgrade ke Premium';

  @override
  String get settingsUpgradeSubtitle => 'Akses fitur premium';

  @override
  String get settingsSectionGeneral => 'Umum';

  @override
  String get settingsRestorePurchases => 'Pulihkan Pembelian';

  @override
  String get settingsRateApp => 'Beri Rating';

  @override
  String get settingsShareApp => 'Bagikan Aplikasi';

  @override
  String get settingsSupport => 'Bantuan';

  @override
  String get settingsSectionLegal => 'Hukum';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan Privasi';

  @override
  String get settingsTermsOfUse => 'Ketentuan Penggunaan';

  @override
  String get tokenShopTitle => 'Extra ';

  @override
  String get tokenShopTitleHighlight => 'Token';

  @override
  String get tokenShopSubtitle => 'Buat Lebih Banyak Video';

  @override
  String tokenShopBalance(int count) {
    return 'Saldo: $count token';
  }

  @override
  String tokenShopTokenCount(int count) {
    return '$count Token';
  }

  @override
  String get tokenShopPopularBadge => 'Populer';

  @override
  String tokenShopBuyButton(String price) {
    return 'Beli Sekarang  ·  $price';
  }

  @override
  String get tokenShopOneTimePayment => 'Pembayaran satu kali';

  @override
  String get tokenShopSuccessTitle => 'Berhasil';

  @override
  String get tokenShopSuccessBody => 'Token ditambahkan ke akunmu!';

  @override
  String get tokenShopPurchaseFailedTitle => 'Pembelian Gagal';

  @override
  String get tokenShopPurchaseUnavailable =>
      'Pembelian saat ini tidak tersedia, silakan coba lagi nanti';

  @override
  String get commonOk => 'OK';

  @override
  String get commonRetry => 'Coba Lagi';

  @override
  String get errorConnectionTimeout => 'Koneksi waktu habis';

  @override
  String get errorNoInternet => 'Tidak ada koneksi internet';

  @override
  String get errorRequestCancelled => 'Permintaan dibatalkan';

  @override
  String get errorTooManyRequests =>
      'Terlalu banyak permintaan, mohon tunggu sebentar';

  @override
  String get errorGeneric => 'Terjadi kesalahan';

  @override
  String get errorUnexpected => 'Terjadi kesalahan tak terduga';

  @override
  String get errorVideoCreationFailed => 'Video tidak dapat dibuat';

  @override
  String get errorVideoLoadFailed => 'Video tidak dapat dimuat';

  @override
  String progressPercent(int value) {
    return '$value%';
  }

  @override
  String get forceUpdateTitle => 'Pembaruan Diperlukan';

  @override
  String get forceUpdateBody =>
      'Versi baru dengan peningkatan penting tersedia. Perbarui untuk melanjutkan.';

  @override
  String get forceUpdateButton => 'Perbarui Sekarang';
}
