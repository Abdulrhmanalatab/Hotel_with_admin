import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/users_controller.dart';
import '../models/user_model.dart';

class UsersScreen extends GetView<UsersController> {
  const UsersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PersistentDrawer(
      userRole: 'admin',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildUsersTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'manageUsers'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewUser(),
          icon: const Icon(Icons.add),
          label: Text('addUser'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildUsersTable() {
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
        return DataTable(
          columns: [
            DataColumn(label: Text('username'.tr)),
            DataColumn(label: Text('email'.tr)),
            DataColumn(label: Text('phone'.tr)),
            DataColumn(label: Text('registrationDate'.tr)),
            DataColumn(label: Text('status'.tr)),
            DataColumn(label: Text('actions'.tr)),
          ],
          rows: controller.users.map((user) {
            return DataRow(
              cells: [
                DataCell(Text(user.username)),
                DataCell(Text(user.email)),
                DataCell(Text(user.phone)),
                DataCell(Text(user.registrationDate)),
                DataCell(_buildStatusBadge(user.status)),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        color: AppColors.primaryColor,
                        onPressed: () => controller.editUser(user.id),
                      ),
                      if (user.status == 'active')
                        IconButton(
                          icon: const Icon(Icons.block, size: 20),
                          color: AppColors.warningColor,
                          onPressed: () => controller.blockUser(user.id),
                        ),
                      if (user.status == 'blocked')
                        IconButton(
                          icon: const Icon(Icons.check_circle, size: 20),
                          color: AppColors.successColor,
                          onPressed: () => controller.unblockUser(user.id),
                        ),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20),
                        color: AppColors.dangerColor,
                        onPressed: () => controller.deleteUser(user.id),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        );
      }),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case 'active':
        bgColor = AppColors.confirmedBg;
        textColor = AppColors.successColor;
        label = 'active'.tr;
        break;
      case 'blocked':
        bgColor = AppColors.cancelledBg;
        textColor = AppColors.dangerColor;
        label = 'blocked'.tr;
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