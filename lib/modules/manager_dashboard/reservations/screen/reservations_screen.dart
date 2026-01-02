import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/reservations_controller.dart';
import '../models/reservation_model.dart';

class ReservationsScreen extends GetView<ReservationsController> {
  const ReservationsScreen({Key? key}) : super(key: key);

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
            _buildReservationsTable(),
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
          'manageReservations'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewReservation(),
          icon: const Icon(Icons.add),
          label: Text('newReservation'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildReservationsTable() {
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
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [
              DataColumn(label: Text('guest'.tr)),
              DataColumn(label: Text('room'.tr)),
              DataColumn(label: Text('status'.tr)),
              DataColumn(label: Text('checkIn'.tr)),
              DataColumn(label: Text('checkOut'.tr)),
              DataColumn(label: Text('payment'.tr)),
              DataColumn(label: Text('actions'.tr)),
            ],
            rows: controller.reservations.map((reservation) {
              return DataRow(
                cells: [
                  DataCell(Text(reservation.guestName)),
                  DataCell(Text(reservation.room)),
                  DataCell(_buildStatusBadge(reservation.status)),
                  DataCell(Text(reservation.checkInDate)),
                  DataCell(Text(reservation.checkOutDate)),
                  DataCell(Text(reservation.paymentStatus.tr)),
                  DataCell(
                    ElevatedButton(
                      onPressed: () =>
                          controller.viewReservationDetails(reservation.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        'details'.tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        );
      }),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status) {
      case 'confirmed':
        bgColor = AppColors.confirmedBg;
        textColor = AppColors.successColor;
        label = 'confirmed'.tr;
        break;
      case 'pending':
        bgColor = AppColors.pendingBg;
        textColor = AppColors.warningColor;
        label = 'pending'.tr;
        break;
      case 'cancelled':
        bgColor = AppColors.cancelledBg;
        textColor = AppColors.dangerColor;
        label = 'cancelled'.tr;
        break;
      default:
        bgColor = AppColors.grayLight;
        textColor = AppColors.secondaryColor;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}