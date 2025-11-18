import 'package:get/get.dart';
import 'package:territory_capture_app/features/home/controllers/home/home_controller.dart';


class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
