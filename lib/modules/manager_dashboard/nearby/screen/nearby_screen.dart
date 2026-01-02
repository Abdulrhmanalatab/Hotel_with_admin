import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/nearby_controller.dart';
import '../models/place_model.dart';

class NearbyScreen extends GetView<NearbyController> {
  const NearbyScreen({Key? key}) : super(key: key);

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
            _buildPlacesTable(),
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
          'nearbyPlaces'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewPlace(),
          icon: const Icon(Icons.add),
          label: Text('addPlace'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildPlacesTable() {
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
      child: Obx(() {
        return DataTable(
          columns: [
            DataColumn(label: Text('place'.tr)),
            DataColumn(label: Text('distance'.tr)),
            DataColumn(label: Text('type'.tr)),
            DataColumn(label: Text('actions'.tr)),
          ],
          rows: controller.places.map((place) {
            return DataRow(
              cells: [
                DataCell(Text(place.name)),
                DataCell(Text(place.distance)),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: _getTypeColor(place.type).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getTypeLabel(place.type),
                      style: TextStyle(
                        color: _getTypeColor(place.type),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        color: AppColors.primaryColor,
                        onPressed: () => controller.editPlace(place.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20),
                        color: AppColors.dangerColor,
                        onPressed: () => controller.deletePlace(place.id),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        );
      }),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'shopping':
        return AppColors.infoColor;
      case 'restaurant':
        return AppColors.successColor;
      case 'entertainment':
        return AppColors.warningColor;
      case 'park':
        return AppColors.accentColor;
      default:
        return AppColors.secondaryColor;
    }
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'shopping':
        return 'shopping'.tr;
      case 'restaurant':
        return 'restaurant'.tr;
      case 'entertainment':
        return 'entertainment'.tr;
      case 'park':
        return 'park'.tr;
      default:
        return type;
    }
  }
}