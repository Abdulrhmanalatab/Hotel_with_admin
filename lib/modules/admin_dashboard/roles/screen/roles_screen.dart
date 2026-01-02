import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/roles_controller.dart';
import '../models/role_model.dart';

class RolesScreen extends GetView<RolesController> {
  const RolesScreen({Key? key}) : super(key: key);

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
            _buildRolesTable(),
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
          'rolesPermissions'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewRole(),
          icon: const Icon(Icons.add),
          label: Text('addRole'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildRolesTable() {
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
            DataColumn(label: Text('role'.tr)),
            DataColumn(label: Text('description'.tr)),
            DataColumn(label: Text('userCount'.tr)),
            DataColumn(label: Text('actions'.tr)),
          ],
          rows: controller.roles.map((role) {
            return DataRow(
              cells: [
                DataCell(Text(role.name)),
                DataCell(Text(role.description)),
                DataCell(Text(role.userCount.toString())),
                DataCell(
                  IconButton(
                    icon: const Icon(Icons.edit, size: 20),
                    color: AppColors.primaryColor,
                    onPressed: () => controller.editRole(role.id),
                  ),
                ),
              ],
            );
          }).toList(),
        );
      }),
    );
  }
}