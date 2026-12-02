import 'package:get/get.dart';
import '../../../auth/navigation/navigation_controller/navigation_controller.dart';
import '../home_controller/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<NavigationController>(() => NavigationController());

  }
}
