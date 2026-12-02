import 'package:get/get.dart';
import 'package:gtech_academy/moduls/home/home_controller/home_controller.dart';
import '../courses_controller/courses_controller.dart';

class CoursesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CoursesController>(() => CoursesController());
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
