import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/policies_controller.dart';

class PoliciesScreen extends GetView<PoliciesController> {
  const PoliciesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  PersistentDrawer(
      userRole: 'manager',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildPoliciesForm(),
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
          'hotelPolicies'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton(
          onPressed: () => controller.savePolicies(),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
          child: Text('saveChanges'.tr),
        ),
      ],
    );
  }

  Widget _buildPoliciesForm() {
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
            Row(
              children: [
                Expanded(
                  child: _buildFormField(
                    label: 'checkInTime'.tr,
                    controller: controller.checkInController,
                    icon: Icons.login,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _buildFormField(
                    label: 'checkOutTime'.tr,
                    controller: controller.checkOutController,
                    icon: Icons.logout,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildFormField(
              label: 'ageRestriction'.tr,
              controller: controller.ageRestrictionController,
              icon: Icons.child_care,
            ),
            const SizedBox(height: 20),
            _buildPaymentMethods(),
            const SizedBox(height: 20),
            _buildFormField(
              label: 'childrenPolicy'.tr,
              controller: controller.childrenPolicyController,
              icon: Icons.family_restroom,
            ),
            const SizedBox(height: 20),
            _buildFormField(
              label: 'extraBed'.tr,
              controller: controller.extraBedController,
              icon: Icons.bed,
            ),
            const SizedBox(height: 20),
            _buildFormField(
              label: 'petPolicy'.tr,
              controller: controller.petPolicyController,
              icon: Icons.pets,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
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

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'acceptedPaymentMethods'.tr,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColors.secondaryColor,
          ),
        ),
        const SizedBox(height: 10),
        Obx(() {
          return Wrap(
            spacing: 15,
            runSpacing: 10,
            children: [
              _buildPaymentCheckbox(
                label: 'cash'.tr,
                value: controller.cashPayment.value,
                onChanged: (value) => controller.cashPayment.value = value!,
              ),
              _buildPaymentCheckbox(
                label: 'visa'.tr,
                value: controller.visaPayment.value,
                onChanged: (value) => controller.visaPayment.value = value!,
              ),
              _buildPaymentCheckbox(
                label: 'mastercard'.tr,
                value: controller.mastercardPayment.value,
                onChanged: (value) => controller.mastercardPayment.value = value!,
              ),
              _buildPaymentCheckbox(
                label: 'mada'.tr,
                value: controller.madaPayment.value,
                onChanged: (value) => controller.madaPayment.value = value!,
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildPaymentCheckbox({
    required String label,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.primaryColor,
        ),
        Text(label),
      ],
    );
  }
}