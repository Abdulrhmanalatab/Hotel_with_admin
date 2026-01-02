import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/onboarding_controller.dart';

class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PersistentDrawer(
      userRole: 'manager',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'طلب انضمام الفندق',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            _buildOnboardingForm(),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingForm() {
    return Container(
      padding: const EdgeInsets.all(20),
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
      ),
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            _buildFormRow(
              label: 'رقم الترخيص',
              controller: controller.licenseController,
              icon: Icons.badge,
              readOnly: true,
            ),
            const SizedBox(height: 20),
            _buildFormRow(
              label: 'اسم الفندق',
              controller: controller.hotelNameController,
              icon: Icons.business,
              readOnly: true,
            ),
            const SizedBox(height: 20),
            _buildFormRow(
              label: 'الموقع',
              controller: controller.locationController,
              icon: Icons.location_on,
              readOnly: true,
            ),
            const SizedBox(height: 20),
            _buildFormRow(
              label: 'الهاتف',
              controller: controller.phoneController,
              icon: Icons.phone,
              readOnly: true,
            ),
            const SizedBox(height: 20),
            _buildFormRow(
              label: 'البريد الإلكتروني',
              controller: controller.emailController,
              icon: Icons.email,
              readOnly: true,
            ),
            const SizedBox(height: 20),
            _buildHotelImages(),
            const SizedBox(height: 20),
            _buildStatusField(),
          ],
        ),
      ),
    );
  }

  Widget _buildFormRow({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool readOnly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.secondaryColor,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          decoration: InputDecoration(
            prefixIcon: Icon(icon),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.grayLight),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.primaryColor),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHotelImages() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'صور الفندق',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.secondaryColor,
          ),
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildImageThumbnail(
                  'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa'),
              const SizedBox(width: 10),
              _buildImageThumbnail(
                  'https://images.unsplash.com/photo-1566073771259-6a8506099945'),
              const SizedBox(width: 10),
              _buildImageThumbnail(
                  'https://images.unsplash.com/photo-1586023492125-27b2c045efd7'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageThumbnail(String url) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: DecorationImage(
          image: NetworkImage(url),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: AppColors.grayLight),
      ),
    );
  }

  Widget _buildStatusField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'حالة الطلب',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.secondaryColor,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.grayLight),
          ),
          child: Row(
            children: [
              Icon(
                Icons.hourglass_empty,
                color: AppColors.warningColor,
              ),
              const SizedBox(width: 10),
              Text(
                'قيد المراجعة',
                style: const TextStyle(
                  color: AppColors.warningColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}