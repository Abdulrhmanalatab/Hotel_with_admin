import 'package:get/get.dart';
import '../controller/reservations_controller.dart';

class ReservationsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ReservationsController());
  }
}