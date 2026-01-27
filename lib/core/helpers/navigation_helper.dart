import 'package:flutter/material.dart';

class NavigationHelper {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static NavigatorState? get _navigator => navigatorKey.currentState;

  static Future<T?>? push<T>(Widget page) {
    return _navigator?.push<T>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  static Future<T?>? pushReplacement<T>(Widget page) {
    return _navigator?.pushReplacement<T, void>(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  static Future<T?>? pushAndRemoveUntil<T>(Widget page) {
    return _navigator?.pushAndRemoveUntil<T>(
      MaterialPageRoute(builder: (_) => page),
      (route) => false,
    );
  }

  static void pop<T>([T? result]) {
    _navigator?.pop<T>(result);
  }

  static bool canPop() {
    return _navigator?.canPop() ?? false;
  }

  static void popUntil(bool Function(Route<dynamic>) predicate) {
    _navigator?.popUntil(predicate);
  }

  static Future<T?>? pushNamed<T>(String routeName, {Object? arguments}) {
    return _navigator?.pushNamed<T>(routeName, arguments: arguments);
  }

  static Future<T?>? pushReplacementNamed<T>(String routeName, {Object? arguments}) {
    return _navigator?.pushReplacementNamed<T, void>(routeName, arguments: arguments);
  }

  static Future<T?>? pushNamedAndRemoveUntil<T>(String routeName) {
    return _navigator?.pushNamedAndRemoveUntil<T>(routeName, (route) => false);
  }
}
