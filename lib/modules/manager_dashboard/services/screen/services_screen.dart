import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/services_controller.dart';

class ServicesScreen extends GetView<ServicesController> {
  const ServicesScreen({Key? key}) : super(key: key);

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
            _buildHeader(),
            const SizedBox(height: 20),
            _buildServicesSection(),
            const SizedBox(height: 30),
            _buildFacilitiesSection(),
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
          'servicesFacilities'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton(
          onPressed: () => controller.saveServices(),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
          child: Text('saveChanges'.tr),
        ),
      ],
    );
  }

  Widget _buildServicesSection() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'services'.tr,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 15),
          Obx(() {
            return Column(
              children: [
                _buildServiceCheckbox(
                  label: 'freeWifi'.tr,
                  value: controller.freeWifi.value,
                  onChanged: (value) => controller.freeWifi.value = value!,
                ),
                _buildServiceCheckbox(
                  label: 'dailyCleaning'.tr,
                  value: controller.dailyCleaning.value,
                  onChanged: (value) => controller.dailyCleaning.value = value!,
                ),
                _buildServiceCheckbox(
                  label: 'airportShuttle'.tr,
                  value: controller.airportShuttle.value,
                  onChanged: (value) => controller.airportShuttle.value = value!,
                ),
                _buildServiceCheckbox(
                  label: 'breakfast'.tr,
                  value: controller.breakfast.value,
                  onChanged: (value) => controller.breakfast.value = value!,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFacilitiesSection() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'facilities'.tr,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 15),
          Obx(() {
            return Wrap(
              spacing: 20,
              runSpacing: 15,
              children: [
                _buildFacilityCheckbox(
                  label: 'swimmingPool'.tr,
                  value: controller.pool.value,
                  onChanged: (value) => controller.pool.value = value!,
                ),
                _buildFacilityCheckbox(
                  label: 'restaurant'.tr,
                  value: controller.restaurant.value,
                  onChanged: (value) => controller.restaurant.value = value!,
                ),
                _buildFacilityCheckbox(
                  label: 'cityView'.tr,
                  value: controller.cityView.value,
                  onChanged: (value) => controller.cityView.value = value!,
                ),
                _buildFacilityCheckbox(
                  label: 'parking'.tr,
                  value: controller.parking.value,
                  onChanged: (value) => controller.parking.value = value!,
                ),
                _buildFacilityCheckbox(
                  label: 'spaGym'.tr,
                  value: controller.spaGym.value,
                  onChanged: (value) => controller.spaGym.value = value!,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildServiceCheckbox({
    required String label,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primaryColor,
          ),
          Text(
            label,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildFacilityCheckbox({
    required String label,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Container(
      width: 200,
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primaryColor,
          ),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}