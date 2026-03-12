import '../../core/base/base_viewmodel.dart';
import '../../core/services/revenue_cat_service.dart';

class MainTabViewModel extends BaseViewModel {
  final RevenueCatService _rc = RevenueCatService();
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
    // Tab geçişinde token bakiyesini güncelle
    _rc.refreshBalance();
  }
}
