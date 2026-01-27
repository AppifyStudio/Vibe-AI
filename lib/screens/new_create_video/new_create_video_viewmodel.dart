import '../../core/base/base_viewmodel.dart';
import '../../core/constants/mock_data.dart';
import '../../core/models/category.dart';

class NewCreateVideoViewModel extends BaseViewModel {
  List<Category> _categories = [];
  String _selectedCategoryId = '';

  List<Category> get categories => _categories;
  String get selectedCategoryId => _selectedCategoryId;

  Category? get selectedCategory {
    if (_selectedCategoryId.isEmpty) return null;
    try {
      return _categories.firstWhere((c) => c.id == _selectedCategoryId);
    } catch (e) {
      return null;
    }
  }

  void init() {
    loadCategories();
  }

  void loadCategories() {
    setLoading(true);
    Future.delayed(const Duration(milliseconds: 300), () {
      _categories = MockData.getCategories();
      if (_categories.isNotEmpty) {
        _selectedCategoryId = _categories.first.id;
      }
      setLoading(false);
    });
  }

  void selectCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }
}
