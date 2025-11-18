import 'package:get/get.dart';
import 'package:territory_capture_app/features/auth/controllers/login/login_controller.dart';
import 'package:territory_capture_app/features/auth/controllers/splash/splash_controller.dart';
import 'package:territory_capture_app/features/auth/repository/auth_repository.dart';
import 'package:territory_capture_app/features/auth/repository/auth_repository_interface.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
    Get.lazyPut<AuthRepositoryInterface>(() => AuthRepository());
    Get.lazyPut<LoginController>(
      () => LoginController(Get.find<AuthRepositoryInterface>()),
    );
  }
}
