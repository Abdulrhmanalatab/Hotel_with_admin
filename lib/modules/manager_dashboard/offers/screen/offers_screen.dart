import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/offers_controller.dart';
import '../models/offer_model.dart';

class OffersScreen extends GetView<OffersController> {
  const OffersScreen({Key? key}) : super(key: key);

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
            _buildOffersList(),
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
          'offersPricing'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewOffer(),
          icon: const Icon(Icons.add),
          label: Text('addOffer'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildOffersList() {
    return Obx(() {
      return Column(
        children: controller.offers.map((offer) {
          return _buildOfferCard(offer);
        }).toList(),
      );
    });
  }

  Widget _buildOfferCard(OfferModel offer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  offer.name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, size: 20),
                      color: AppColors.primaryColor,
                      onPressed: () => controller.editOffer(offer.id),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, size: 20),
                      color: AppColors.dangerColor,
                      onPressed: () => controller.deleteOffer(offer.id),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildOfferInfoRow(
                        label: 'originalPrice'.tr,
                        value: offer.originalPrice,
                        icon: Icons.attach_money,
                      ),
                    ),
                    Expanded(
                      child: _buildOfferInfoRow(
                        label: 'discountedPrice'.tr,
                        value: offer.discountedPrice,
                        icon: Icons.discount,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: _buildOfferInfoRow(
                        label: 'meals'.tr,
                        value: offer.meals,
                        icon: Icons.restaurant,
                      ),
                    ),
                    Expanded(
                      child: _buildOfferInfoRow(
                        label: 'refundable'.tr,
                        value: offer.refundable,
                        icon: Icons.assignment_return,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                _buildOfferInfoRow(
                  label: 'minStay'.tr,
                  value: offer.minStay,
                  icon: Icons.hotel,
                ),
              ],
            ),
          ),
        ],
      )
    );
  }

  Widget _buildOfferInfoRow({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: AppColors.darkGray),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.darkGray,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}