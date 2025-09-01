import 'package:get/get.dart';
import 'sign_up_controller.dart';

class FastBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FastController>(() => FastController());
  }
}
