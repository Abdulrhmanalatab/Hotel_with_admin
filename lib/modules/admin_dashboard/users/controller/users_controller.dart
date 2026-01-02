import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/user_model.dart';

class UsersController extends GetxController {
  final RxList<AdminUserModel> users = <AdminUserModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadUsers();
  }

  void _loadUsers() {
    users.assignAll(AdminUserModel.mockUsers);
  }

  void addNewUser() {
    Get.toNamed('/admin/users/add');
  }

  void editUser(String userId) {
    Get.toNamed('/admin/users/edit/$userId');
  }

  void blockUser(String userId) {
    Get.defaultDialog(
      title: 'blockUser'.tr,
      middleText: 'blockUserConfirm'.tr,
      textConfirm: 'block'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        final user = users.firstWhere((u) => u.id == userId);
        user.status = 'blocked';
        users.refresh();
        Get.back();
        Get.snackbar(
          'success'.tr,
          'userBlocked'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }

  void unblockUser(String userId) {
    final user = users.firstWhere((u) => u.id == userId);
    user.status = 'active';
    users.refresh();
    Get.snackbar(
      'success'.tr,
      'userUnblocked'.tr,
      backgroundColor: AppColors.successColor,
      colorText: Colors.white,
    );
  }

  void deleteUser(String userId) {
    Get.defaultDialog(
      title: 'deleteUser'.tr,
      middleText: 'deleteUserConfirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        users.removeWhere((user) => user.id == userId);
        Get.back();
        Get.snackbar(
          'success'.tr,
          'userDeleted'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }
}