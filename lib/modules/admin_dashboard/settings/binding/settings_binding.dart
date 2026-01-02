import 'package:get/get.dart';
import '../controller/settings_controller.dart';

class AdminSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdminSettingsController());
  }
}