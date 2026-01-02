import 'package:get/get.dart';
import '../controller/notifications_controller.dart';

class AdminNotificationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AdminNotificationsController());
  }
}