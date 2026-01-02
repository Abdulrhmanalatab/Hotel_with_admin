import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/payments_controller.dart';
import '../models/payment_model.dart';

class PaymentsScreen extends GetView<PaymentsController> {
  const PaymentsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  PersistentDrawer(
      userRole: 'manager',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'payments'.tr,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            _buildPaymentsTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentsTable() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Obx(() {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [
              DataColumn(label: Text('paymentNumber'.tr)),
              DataColumn(label: Text('amount'.tr)),
              DataColumn(label: Text('status'.tr)),
              DataColumn(label: Text('date'.tr)),
              DataColumn(label: Text('actions'.tr)),
            ],
            rows: controller.payments.map((payment) {
              return DataRow(
                cells: [
                  DataCell(Text(payment.paymentNumber)),
                  DataCell(Text(payment.amount)),
                  DataCell(_buildStatusBadge(payment.status)),
                  DataCell(Text(payment.date)),
                  DataCell(
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () =>
                              controller.viewPaymentDetails(payment.id),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            minimumSize: Size.zero,
                          ),
                          child: Text(
                            'details'.tr,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 5),
                        if (payment.status == 'pending')
                          ElevatedButton(
                            onPressed: () => controller.approvePayment(payment.id),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.successColor,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              minimumSize: Size.zero,
                            ),
                            child: Text(
                              'approve'.tr,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        );
      }),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case 'approved':
        bgColor = AppColors.confirmedBg;
        textColor = AppColors.successColor;
        label = 'approved'.tr;
        break;
      case 'pending':
        bgColor = AppColors.pendingBg;
        textColor = AppColors.warningColor;
        label = 'pending'.tr;
        break;
      case 'rejected':
        bgColor = AppColors.cancelledBg;
        textColor = AppColors.dangerColor;
        label = 'rejected'.tr;
        break;
      default:
        bgColor = AppColors.grayLight;
        textColor = AppColors.secondaryColor;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}