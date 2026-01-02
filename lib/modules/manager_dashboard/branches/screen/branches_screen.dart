import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/branches_controller.dart';
import '../models/branch_model.dart';

class BranchesScreen extends GetView<BranchesController> {
  const BranchesScreen({Key? key}) : super(key: key);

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
            _buildHeader(),
            const SizedBox(height: 20),
            _buildBranchesList(),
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
          'hotelBranches'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewBranch(),
          icon: const Icon(Icons.add),
          label: Text('addBranch'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildBranchesList() {
    return Obx(() {
      return Column(
        children: controller.branches.map((branch) {
          return _buildBranchCard(branch);
        }).toList(),
      );
    });
  }

  Widget _buildBranchCard(BranchModel branch) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: branch.isMain
                  ? AppColors.primaryColor.withOpacity(0.1)
                  : AppColors.grayLight.withOpacity(0.3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${branch.name} - ${branch.city}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: branch.isMain
                        ? AppColors.primaryColor
                        : AppColors.accentColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    branch.isMain ? 'mainBranch'.tr : 'secondaryBranch'.tr,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildInfoRow(
                        icon: Icons.location_city,
                        label: 'city'.tr,
                        value: branch.city,
                      ),
                    ),
                    Expanded(
                      child: _buildInfoRow(
                        icon: Icons.phone,
                        label: 'phone'.tr,
                        value: branch.phone,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                _buildInfoRow(
                  icon: Icons.location_on,
                  label: 'address'.tr,
                  value: branch.address,
                ),
                const SizedBox(height: 15),
                _buildBranchImages(branch.images),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.editBranch(branch.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                      ),
                      child: Text('edit'.tr),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => controller.deleteBranch(branch.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.dangerColor,
                      ),
                      child: Text('delete'.tr),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      )
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: AppColors.darkGray),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.darkGray,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildBranchImages(List<String> images) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'branchImages'.tr,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.secondaryColor,
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: images.map((imageUrl) {
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _buildImageThumbnail(imageUrl),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildImageThumbnail(String url) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: AppColors.grayLight),
      ),
    );
  }
}