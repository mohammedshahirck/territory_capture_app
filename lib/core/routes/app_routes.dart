part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const splash = _Paths.SPLASH;
  static const login = _Paths.LOGIN;
  static const home = _Paths.HOME;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const LOGIN = '/login';
  static const HOME = '/home';
}
