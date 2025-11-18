import 'package:get/get.dart';
import 'package:territory_capture_app/features/auth/repository/auth_repository_interface.dart';

class LoginController extends GetxController {
  final AuthRepositoryInterface _authRepository;
  LoginController(this._authRepository);
  // static LoginController get to => Get.find<LoginController>();

  final RxBool isLoading = false.obs;

  Future<void> loginInWithGoogle() async {
    isLoading.value = true;
    try {
      final userCredential = await _authRepository.signInWithGoogle();
      if (userCredential != null) {
        Get.offAllNamed('/home');
      }
    } catch (e) {
      print('Login failed: $e');
      // Optionally show a user-friendly error message
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
  }
}
