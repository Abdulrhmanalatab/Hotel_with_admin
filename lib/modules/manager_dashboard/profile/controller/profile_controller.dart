import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../data/models/user_model.dart';
import '../../../../core/controllers/auth_controller.dart';

class ProfileController extends GetxController {
  final AuthController _authController = Get.find();
  
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController positionController = TextEditingController();
  final TextEditingController hotelController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  
  final RxString userAvatar = ''.obs;
  final RxString fullName = ''.obs;
  final RxString hotelName = ''.obs;
  
  final RxBool isLoading = false.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadProfile();
  }
  
  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    positionController.dispose();
    hotelController.dispose();
    bioController.dispose();
    super.onClose();
  }
  
  void _loadProfile() {
    final user = _authController.currentUser;
    if (user != null) {
      userAvatar.value = user.avatarUrl!;
      fullName.value = user.fullName;
      hotelName.value = user.hotelName ?? '';
      
      fullNameController.text = user.fullName;
      emailController.text = user.email;
      phoneController.text = user.phone;
      positionController.text = 'hotelManager'.tr;
      hotelController.text = user.hotelName ?? '';
      bioController.text = 'أعمل في مجال إدارة الفنادق منذ أكثر من 10 سنوات، وأمتلك خبرة واسعة في إدارة العمليات وتحسين تجربة الضيوف.';
    }
  }
  
  Future<void> saveProfile() async {
    if (!formKey.currentState!.validate()) {
      return;
    }
    
    isLoading.value = true;
    
    try {
      // Update user profile
      final updatedUser = UserModel(
        id: _authController.currentUser!.id,
        username: _authController.currentUser!.username,
        fullName: fullNameController.text,
        email: emailController.text,
        phone: phoneController.text,
        role: _authController.currentUser!.role,
        hotelId: _authController.currentUser!.hotelId,
        hotelName: hotelController.text,
        avatarUrl: userAvatar.value,
        isActive: true,
        createdAt: _authController.currentUser!.createdAt,
      );
      
      await _authController.updateProfile(updatedUser);
      
      Get.snackbar(
        'success'.tr,
        'profileUpdated'.tr,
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
  
  void editProfile() {
    Get.toNamed('/manager/profile/edit');
  }
  
  void changePassword() {
    Get.toNamed('/manager/change-password');
  }
  
  void goToNotifications() {
    Get.toNamed('/manager/notifications');
  }
  
  void viewSecurity() {
    Get.toNamed('/manager/security-privacy');
  }
}