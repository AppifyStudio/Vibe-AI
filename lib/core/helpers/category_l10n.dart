import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../models/category.dart';

/// Sunucudan gelen kategori id'sini kullanıcının diline çevirir.
/// Bilinmeyen bir kategori gelirse orijinal (API) ismine düşer.
String localizedCategoryName(BuildContext context, Category category) {
  final l = AppLocalizations.of(context);
  switch (category.id.toLowerCase()) {
    case 'trending':
      return l.categoryTrending;
    case 'fun':
      return l.categoryFun;
    case 'lifestyle':
      return l.categoryLifestyle;
    case '3d':
      return l.category3d;
    case 'dance':
      return l.categoryDance;
    case 'product':
      return l.categoryProduct;
    case 'holiday':
      return l.categoryHoliday;
    default:
      return category.name;
  }
}
