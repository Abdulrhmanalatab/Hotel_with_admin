import 'package:get/get.dart';
import '../controller/overview_controller.dart';

class AdminOverviewBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdminOverviewController());
  }
}