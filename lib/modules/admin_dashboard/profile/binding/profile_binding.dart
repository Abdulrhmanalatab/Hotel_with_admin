import 'package:get/get.dart';
import '../controller/profile_controller.dart';

class AdminProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdminProfileController());
  }
}