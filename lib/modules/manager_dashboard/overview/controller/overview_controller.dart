import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../reservations/models/reservation_model.dart';
import '../models/overview_model.dart';


class OverviewController extends GetxController {
  final RxList<StatItem> stats = <StatItem>[].obs;
  final RxList<ReservationModel> recentReservations = <ReservationModel>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadStats();
    _loadRecentReservations();
  }
  
  void _loadStats() {
    stats.assignAll([
      StatItem(
        icon: Icons.calendar_month_outlined,
        iconColor: AppColors.successColor,
        iconBgColor: AppColors.successColor.withOpacity(0.1),
        number: '42',
        label: 'activeBookings'.tr,
        change: '12% عن الشهر الماضي',
        isPositive: true,
      ),
      StatItem(
        icon: Icons.king_bed,
        iconColor: AppColors.infoColor,
        iconBgColor: AppColors.infoColor.withOpacity(0.1),
        number: '24',
        label: 'occupiedRooms'.tr,
        change: '5% عن الأسبوع الماضي',
        isPositive: true,
      ),
      StatItem(
        icon: Icons.attach_money,
        iconColor: AppColors.accentColor,
        iconBgColor: AppColors.accentColor.withOpacity(0.1),
        number: '8,420',
        label: 'monthlyRevenue'.tr,
        change: '18% عن الشهر الماضي',
        isPositive: true,
      ),
      StatItem(
        icon: Icons.cancel,
        iconColor: AppColors.dangerColor,
        iconBgColor: AppColors.dangerColor.withOpacity(0.1),
        number: '3',
        label: 'cancelledBookings'.tr,
        change: '2% عن الشهر الماضي',
        isPositive: false,
      ),
    ]);
  }
  
  void _loadRecentReservations() {
    recentReservations.assignAll([
      ReservationModel(
        id: '1',
        guestName: 'أحمد علي',
        room: 'ديلوكس 101',
        status: 'confirmed',
        checkInDate: '20 يناير',
        checkOutDate: '22 يناير',
        paymentStatus: 'paid',
      ),
      ReservationModel(
        id: '2',
        guestName: 'سارة عمر',
        room: 'سوييت 203',
        status: 'pending',
        checkInDate: '30 يناير',
        checkOutDate: '2 فبراير',
        paymentStatus: 'unpaid',
      ),
      ReservationModel(
        id: '3',
        guestName: 'جون هـ.',
        room: 'ديلوكس 105',
        status: 'cancelled',
        checkInDate: '3 فبراير',
        checkOutDate: '5 فبراير',
        paymentStatus: 'refundable',
      ),
    ]);
  }
  
  void viewReservationDetails(String reservationId) {
    Get.toNamed('/manager/reservation-details/$reservationId');
  }
  
  void refreshData() {
    _loadStats();
    _loadRecentReservations();
    update();
  }
}