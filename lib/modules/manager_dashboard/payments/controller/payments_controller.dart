import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/payment_model.dart';

class PaymentsController extends GetxController {
  final RxList<PaymentModel> payments = <PaymentModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadPayments();
  }

  void _loadPayments() {
    payments.assignAll(PaymentModel.mockPayments);
  }

  void viewPaymentDetails(String paymentId) {
    Get.toNamed('/manager/payment-details/$paymentId');
  }

  void approvePayment(String paymentId) {
    final payment = payments.firstWhere((p) => p.id == paymentId);
    payment.status = 'approved';
    payments.refresh();
    Get.snackbar(
      'success'.tr,
      'paymentApproved'.tr,
      backgroundColor: AppColors.successColor,
      colorText: Colors.white,
    );
  }

  void rejectPayment(String paymentId) {
    final payment = payments.firstWhere((p) => p.id == paymentId);
    payment.status = 'rejected';
    payments.refresh();
    Get.snackbar(
      'success'.tr,
      'paymentRejected'.tr,
      backgroundColor: AppColors.dangerColor,
      colorText: Colors.white,
    );
  }
}