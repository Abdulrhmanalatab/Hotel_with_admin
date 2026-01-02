import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/notifications_controller.dart';
import '../models/notification_model.dart';

class AdminNotificationsScreen extends GetView<AdminNotificationsController> {
  const AdminNotificationsScreen({Key? key}) : super(key: key);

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
            _buildNotificationsList(),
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
          'notifications'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        TextButton(
          onPressed: () => controller.clearAllNotifications(),
          child: Text('clearAll'.tr),
        ),
      ],
    );
  }

  Widget _buildNotificationsList() {
    return Obx(() {
      return Column(
        children: controller.notifications.map((notification) {
          return _buildNotificationCard(notification);
        }).toList(),
      );
    });
  }

  Widget _buildNotificationCard(AdminNotificationModel notification) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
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
        border: notification.isUnread
            ? Border(
                left: BorderSide(
                  color: AppColors.primaryColor,
                  width: 3,
                ),
              )
            : null,
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: _getNotificationColor(notification.type).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getNotificationIcon(notification.type),
            color: _getNotificationColor(notification.type),
          ),
        ),
        title: Text(
          notification.title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notification.message,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.darkGray,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              notification.time,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.grayColor,
              ),
            ),
          ],
        ),
        trailing: notification.isUnread
            ? Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(5),
                ),
              )
            : null,
        onTap: () => controller.markAsRead(notification.id),
      ),
    );
  }

  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'hotel_join':
        return Icons.hotel;
      case 'payment_issue':
        return Icons.payment;
      case 'new_user':
        return Icons.person_add;
      case 'new_review':
        return Icons.star;
      case 'system_update':
        return Icons.system_update;
      default:
        return Icons.info;
    }
  }

  Color _getNotificationColor(String type) {
    switch (type) {
      case 'hotel_join':
        return AppColors.infoColor;
      case 'payment_issue':
        return AppColors.warningColor;
      case 'new_user':
        return AppColors.successColor;
      case 'new_review':
        return AppColors.accentColor;
      case 'system_update':
        return AppColors.primaryColor;
      default:
        return AppColors.secondaryColor;
    }
  }
}