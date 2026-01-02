import 'package:get/get.dart';
import '../controller/financial_controller.dart';

class FinancialBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FinancialController());
  }
}