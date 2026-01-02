import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../../core/values/strings.dart';
import '../controller/financial_controller.dart';

class FinancialScreen extends GetView<FinancialController> {
  const FinancialScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  PersistentDrawer(
      userRole: 'admin',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'financialManagement'.tr,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            _buildStatsGrid(),
            const SizedBox(height: 30),
            _buildRecentTransactions(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Obx(() {
      return Row(
        children: [
          Expanded(
            child: StatCard(
              icon: Icons.pending,
              iconColor: AppColors.warningColor,
              iconBgColor: AppColors.warningColor.withOpacity(0.1),
              number: controller.pendingAmount.value,
              label: 'pendingAmount'.tr,
              change: '',
              isPositive: true,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: StatCard(
              icon: Icons.check_circle,
              iconColor: AppColors.successColor,
              iconBgColor: AppColors.successColor.withOpacity(0.1),
              number: controller.completedAmount.value,
              label: 'completedAmount'.tr,
              change: '',
              isPositive: true,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildRecentTransactions() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'recentTransactions'.tr,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 20),
          Obx(() {
            return DataTable(
              columns: [
                DataColumn(label: Text('hotel'.tr)),
                DataColumn(label: Text('amount'.tr)),
                DataColumn(label: Text('date'.tr)),
                DataColumn(label: Text('status'.tr)),
              ],
              rows: controller.transactions.map((transaction) {
                return DataRow(
                  cells: [
                    DataCell(Text(transaction.hotelName)),
                    DataCell(Text(transaction.amount)),
                    DataCell(Text(transaction.date)),
                    DataCell(_buildStatusBadge(transaction.status)),
                  ],
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case 'completed':
        bgColor = AppColors.confirmedBg;
        textColor = AppColors.successColor;
        label = 'completed'.tr;
        break;
      case 'pending':
        bgColor = AppColors.pendingBg;
        textColor = AppColors.warningColor;
        label = 'pending'.tr;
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