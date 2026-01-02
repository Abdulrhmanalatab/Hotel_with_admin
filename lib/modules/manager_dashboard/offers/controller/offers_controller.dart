import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/offer_model.dart';

class OffersController extends GetxController {
  final RxList<OfferModel> offers = <OfferModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadOffers();
  }

  void _loadOffers() {
    offers.assignAll(OfferModel.mockOffers);
  }

  void addNewOffer() {
    Get.toNamed('/manager/offers/add');
  }

  void editOffer(String offerId) {
    Get.toNamed('/manager/offers/edit/$offerId');
  }

  void deleteOffer(String offerId) {
    Get.defaultDialog(
      title: 'deleteOffer'.tr,
      middleText: 'deleteOfferConfirm'.tr,
      textConfirm: 'delete'.tr,
      textCancel: 'cancel'.tr,
      confirmTextColor: Colors.white,
      onConfirm: () {
        offers.removeWhere((offer) => offer.id == offerId);
        Get.back();
        Get.snackbar(
          'success'.tr,
          'offerDeleted'.tr,
          backgroundColor: AppColors.successColor,
          colorText: Colors.white,
        );
      },
    );
  }
}