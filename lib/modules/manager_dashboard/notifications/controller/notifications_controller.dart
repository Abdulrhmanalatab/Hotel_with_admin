import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/notification_model.dart';

class NotificationsController extends GetxController {
  final RxList<NotificationModel> notifications = <NotificationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadNotifications();
  }

  void _loadNotifications() {
    notifications.assignAll(NotificationModel.mockNotifications);
  }

  void markAsRead(String notificationId) {
    final notification =
        notifications.firstWhere((n) => n.id == notificationId);
    notification.isUnread = false;
    notifications.refresh();
  }

  void clearAllNotifications() {
    Get.defaultDialog(
      title: 'clearNotifications'.tr,
      middleText: 'clearNotificationsConfirm'.tr,
      textConfirm: 'clear'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        notifications.clear();
        Get.back();
        Get.snackbar(
          'success'.tr,
          'notificationsCleared'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }
}