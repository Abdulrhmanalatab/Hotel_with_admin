import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  final TextEditingController licenseController = TextEditingController();
  final TextEditingController hotelNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  
  final RxBool isLoading = false.obs;
  final RxString status = 'pending'.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadOnboardingData();
  }
  
  @override
  void onClose() {
    licenseController.dispose();
    hotelNameController.dispose();
    locationController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.onClose();
  }
  
  void _loadOnboardingData() {
    licenseController.text = 'HTL-99821';
    hotelNameController.text = 'Sunrise Palace Hotel';
    locationController.text = 'صنعاء - شارع الحداء';
    phoneController.text = '+967 777 123 456';
    emailController.text = 'info@sunrise-palace.com';
    status.value = 'pending';
  }
  
  Future<void> checkStatus() async {
    isLoading.value = true;
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
  }
}