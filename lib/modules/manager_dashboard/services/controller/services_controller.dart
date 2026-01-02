import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/values/colors.dart';

class ServicesController extends GetxController {
  // Services
  final RxBool freeWifi = true.obs;
  final RxBool dailyCleaning = true.obs;
  final RxBool airportShuttle = false.obs;
  final RxBool breakfast = true.obs;
  
  // Facilities
  final RxBool pool = true.obs;
  final RxBool restaurant = true.obs;
  final RxBool cityView = true.obs;
  final RxBool parking = true.obs;
  final RxBool spaGym = false.obs;
  
  final RxBool isLoading = false.obs;
  
  Future<void> saveServices() async {
    isLoading.value = true;
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      Get.snackbar(
        'success'.tr,
        'servicesSaved'.tr,
        backgroundColor: AppColors.successColor,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        e.toString(),
        backgroundColor: AppColors.dangerColor,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  void selectAllServices() {
    freeWifi.value = true;
    dailyCleaning.value = true;
    airportShuttle.value = true;
    breakfast.value = true;
  }
  
  void clearAllServices() {
    freeWifi.value = false;
    dailyCleaning.value = false;
    airportShuttle.value = false;
    breakfast.value = false;
  }
  
  void selectAllFacilities() {
    pool.value = true;
    restaurant.value = true;
    cityView.value = true;
    parking.value = true;
    spaGym.value = true;
  }
  
  void clearAllFacilities() {
    pool.value = false;
    restaurant.value = false;
    cityView.value = false;
    parking.value = false;
    spaGym.value = false;
  }
}