import 'package:get/get.dart';
import 'package:territory_capture_app/features/auth/controllers/login/login_controller.dart';
import 'package:territory_capture_app/features/auth/repository/auth_repository.dart';
import 'package:territory_capture_app/features/auth/repository/auth_repository_interface.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LoginController(Get.find<AuthRepositoryInterface>()));
    Get.lazyPut<AuthRepositoryInterface>(() => AuthRepository());
  }
}
