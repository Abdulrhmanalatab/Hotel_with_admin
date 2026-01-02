import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/place_model.dart';

class NearbyController extends GetxController {
  final RxList<PlaceModel> places = <PlaceModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadPlaces();
  }
  
  void _loadPlaces() {
    places.assignAll(PlaceModel.mockPlaces);
  }
  
  void addNewPlace() {
    Get.toNamed('/manager/nearby/add');
  }
  
  void editPlace(String placeId) {
    Get.toNamed('/manager/nearby/edit/$placeId');
  }
  
  void deletePlace(String placeId) {
    Get.defaultDialog(
      title: 'deletePlace'.tr,
      middleText: 'deletePlaceConfirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        places.removeWhere((place) => place.id == placeId);
        Get.back();
        Get.snackbar(
          'success'.tr,
          'placeDeleted'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }
}