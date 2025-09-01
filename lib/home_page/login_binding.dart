import 'package:f_tax/forget_passward/forget_passward_controller.dart';
import 'package:f_tax/home_page/login_controller.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<ForgetPasswordController>(() => ForgetPasswordController());
  }
}
