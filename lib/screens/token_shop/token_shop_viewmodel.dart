import '../../core/base/base_viewmodel.dart';
import '../../core/helpers/get_storage_helper.dart';

class TokenPackage {
  final String id;
  final String title;
  final int tokens;
  final String price;
  final int videoCount; // yaklaşık standart video sayısı (540p/5s = 200 token)

  const TokenPackage({
    required this.id,
    required this.title,
    required this.tokens,
    required this.price,
    required this.videoCount,
  });
}

class TokenShopViewModel extends BaseViewModel {
  final GetStorageHelper _storageHelper = GetStorageHelper();

  int get tokenCount => _storageHelper.tokenCount;

  final List<TokenPackage> packages = const [
    TokenPackage(
      id: 'token_small',
      title: 'Başlangıç',
      tokens: 200,
      price: '₺99,99',
      videoCount: 1,
    ),
    TokenPackage(
      id: 'token_medium',
      title: 'Popüler',
      tokens: 500,
      price: '₺199,99',
      videoCount: 2,
    ),
    TokenPackage(
      id: 'token_large',
      title: 'Avantajlı',
      tokens: 1000,
      price: '₺349,99',
      videoCount: 5,
    ),
  ];

  void purchasePackage(TokenPackage package) {
    // Mock - RC entegrasyonunda gerçek IAP olacak
    _storageHelper.addTokens(package.tokens);
    notifyListeners();
  }
}
