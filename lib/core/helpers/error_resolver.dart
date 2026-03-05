import '../../l10n/app_localizations.dart';

extension ErrorResolver on AppLocalizations {
  String resolveError(String? code) {
    switch (code) {
      case 'errorConnectionTimeout':
        return errorConnectionTimeout;
      case 'errorNoInternet':
        return errorNoInternet;
      case 'errorRequestCancelled':
        return errorRequestCancelled;
      case 'errorTooManyRequests':
        return errorTooManyRequests;
      case 'errorGeneric':
        return errorGeneric;
      case 'errorUnexpected':
        return errorUnexpected;
      case 'errorVideoCreationFailed':
        return errorVideoCreationFailed;
      case 'errorVideoLoadFailed':
        return errorVideoLoadFailed;
      default:
        return code ?? errorGeneric;
    }
  }
}
