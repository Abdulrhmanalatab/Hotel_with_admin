import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/controllers/auth_controller.dart';
import '../../../../core/utils/validators.dart';
import '../../../../data/models/user_model.dart';
import '../../../../core/values/colors.dart';

import '../../../../data/models/user_model.dart';

class LoginController extends GetxController {
  final AuthController _authController = Get.find();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final RxBool isLoading = false.obs;
  final RxBool rememberMe = false.obs;
  final RxBool obscurePassword = true.obs;
  final RxString selectedRole = 'manager'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedCredentials();
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void _loadSavedCredentials() {
    // Load saved credentials logic
    usernameController.text = '';
    passwordController.text = '';
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Demo data - replace with real API
      if (usernameController.text.isNotEmpty && passwordController.text.isNotEmpty) {

        UserModel user;
        final role = selectedRole.value;

        if (role == 'admin') {
          user = UserModel(
            id: '2',
            username: 'admin',
            fullName: 'محمد المدير',
            email: 'admin@bookease.com',
            phone: '+967 700 123 456',
            role: 'admin',
            avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e',
            isActive: true,
            createdAt: DateTime.now(),
          );
        } else {
          user = UserModel(
            id: '1',
            username: usernameController.text,
            fullName: 'أحمد اليماني',
            email: 'ahmed@sunrise-palace.com',
            phone: '+967 777 123 456',
            role: 'manager',
            hotelId: '101',
            hotelName: 'صن رايز بالاس',
            avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
            isActive: true,
            createdAt: DateTime.now(),
          );
        }

        await _authController.login(user);

        // Navigate based on role
        if (user.role == 'admin') {
          Get.offAllNamed('/admin/overview');
        } else {
          Get.offAllNamed('/manager/overview');
        }

        Get.snackbar(
          'تم تسجيل الدخول بنجاح',
          'مرحباً بك ${user.fullName}',
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'خطأ',
          'بيانات الدخول غير صحيحة',
          backgroundColor: AppColors.dangerColor,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        e.toString(),
        backgroundColor: AppColors.dangerColor,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleRememberMe() {
    rememberMe.value = !rememberMe.value;
  }

  void setRole(String role) {
    selectedRole.value = role;
  }

  void goToForgotPassword() {
    Get.toNamed('/forgot-password');
  }

  void goToRegister() {
    Get.toNamed('/register');
  }
}