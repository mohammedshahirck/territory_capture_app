import 'package:get/get.dart';
import 'package:territory_capture_app/core/bindings/home_binding.dart';
import 'package:territory_capture_app/core/bindings/login_binding.dart';
import 'package:territory_capture_app/core/bindings/splash_binding.dart';
import 'package:territory_capture_app/features/auth/views/login/login_screen.dart';
import 'package:territory_capture_app/features/auth/views/splash/splash_screen.dart';
import 'package:territory_capture_app/features/home/views/home/home_screen.dart';

part 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: Routes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
    ),
  ];
}
