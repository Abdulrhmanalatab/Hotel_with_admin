import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/room_model.dart';

class RoomsController extends GetxController {
  final RxList<RoomModel> rooms = <RoomModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadRooms();
  }

  void _loadRooms() {
    rooms.assignAll(RoomModel.mockRooms);
  }

  void addNewRoom() {
    Get.toNamed('/manager/rooms/add');
  }

  void editRoom(String roomId) {
    Get.toNamed('/manager/rooms/edit/$roomId');
  }

  void deleteRoom(String roomId) {
    Get.defaultDialog(
      title: 'deleteRoom'.tr,
      middleText: 'deleteRoomConfirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        rooms.removeWhere((room) => room.id == roomId);
        Get.back();
        Get.snackbar(
          'success'.tr,
          'roomDeleted'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }

  void deleteHall(String hallId) {
    Get.defaultDialog(
      title: 'deleteHall'.tr,
      middleText: 'deleteHallConfirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        rooms.removeWhere((room) => room.id == hallId);
        Get.back();
        Get.snackbar(
          'success'.tr,
          'hallDeleted'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }
}