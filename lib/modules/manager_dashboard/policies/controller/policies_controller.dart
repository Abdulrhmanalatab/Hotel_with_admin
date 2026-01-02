import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/values/colors.dart';

class PoliciesController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  final TextEditingController checkInController = TextEditingController();
  final TextEditingController checkOutController = TextEditingController();
  final TextEditingController ageRestrictionController = TextEditingController();
  final TextEditingController childrenPolicyController = TextEditingController();
  final TextEditingController extraBedController = TextEditingController();
  final TextEditingController petPolicyController = TextEditingController();
  
  final RxBool cashPayment = true.obs;
  final RxBool visaPayment = true.obs;
  final RxBool mastercardPayment = true.obs;
  final RxBool madaPayment = false.obs;
  
  final RxBool isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadPolicies();
  }
  
  @override
  void onClose() {
    checkInController.dispose();
    checkOutController.dispose();
    ageRestrictionController.dispose();
    childrenPolicyController.dispose();
    extraBedController.dispose();
    petPolicyController.dispose();
    super.onClose();
  }
  
  void _loadPolicies() {
    checkInController.text = '2:00 مساءً';
    checkOutController.text = '12:00 ظهراً';
    ageRestrictionController.text = '18+';
    childrenPolicyController.text = 'الأطفال تحت 6 سنوات يبيتون مجاناً';
    extraBedController.text = '10\$ لكل ليلة';
    petPolicyController.text = 'مسموح بالحيوانات الأليفة برسوم 5\$';
  }
  
  Future<void> savePolicies() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    
    isLoading.value = true;
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      Get.snackbar(
        'success'.tr,
        'policiesSaved'.tr,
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
}