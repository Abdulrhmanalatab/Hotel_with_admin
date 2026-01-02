import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/branch_model.dart';

class BranchesController extends GetxController {
  final RxList<BranchModel> branches = <BranchModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadBranches();
  }
  
  void _loadBranches() {
    branches.assignAll(BranchModel.mockBranches);
  }
  
  void addNewBranch() {
    Get.toNamed('/manager/branches/add');
  }
  
  void editBranch(String branchId) {
    Get.toNamed('/manager/branches/edit/$branchId');
  }
  
  void deleteBranch(String branchId) {
    Get.defaultDialog(
      title: 'deleteBranch'.tr,
      middleText: 'deleteBranchConfirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        branches.removeWhere((branch) => branch.id == branchId);
        Get.back();
        Get.snackbar(
          'success'.tr,
          'branchDeleted'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }
}