import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../models/overview_model.dart';

class AdminOverviewController extends GetxController {
  final RxList<StatItem> stats = <StatItem>[].obs;
  final RxList<ReviewModel> recentReviews = <ReviewModel>[].obs;
  final RxList<PendingRequest> pendingRequests = <PendingRequest>[].obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadStats();
    _loadRecentReviews();
    _loadPendingRequests();
  }
  
  void _loadStats() {
    stats.assignAll([
      StatItem(
        icon: Icons.hotel,
        iconColor: AppColors.infoColor,
        iconBgColor: AppColors.infoColor.withOpacity(0.1),
        number: '128',
        label: 'totalHotels'.tr,
        change: '12% عن الشهر الماضي',
        isPositive: true,
      ),
      StatItem(
        icon: Icons.people,
        iconColor: AppColors.accentColor,
        iconBgColor: AppColors.accentColor.withOpacity(0.1),
        number: '856',
        label: 'totalUsers'.tr,
        change: '8% عن الشهر الماضي',
        isPositive: true,
      ),
      StatItem(
        icon: Icons.edit_calendar_outlined,
        iconColor: AppColors.successColor,
        iconBgColor: AppColors.successColor.withOpacity(0.1),
        number: '1,240',
        label: 'totalReservations'.tr,
        change: '15% عن الشهر الماضي',
        isPositive: true,
      ),
      StatItem(
        icon: Icons.attach_money,
        iconColor: AppColors.warningColor,
        iconBgColor: AppColors.warningColor.withOpacity(0.1),
        number: '89,420\$',
        label: 'revenue'.tr,
        change: '22% عن الشهر الماضي',
        isPositive: true,
      ),
    ]);
  }
  
  void _loadRecentReviews() {
    recentReviews.assignAll([
      ReviewModel(
        id: '1',
        hotelName: 'صن رايز بالاس',
        rating: 5,
        comment: 'إقامة رائعة! الخدمة ممتازة والغرف نظيفة.',
        userName: 'علي م.',
        date: '15 يناير 2023',
      ),
      ReviewModel(
        id: '2',
        hotelName: 'تاج سبأ',
        rating: 4,
        comment: 'جيد ولكن المنطقة صاخبة بعض الشيء.',
        userName: 'يارا ك.',
        date: '12 يناير 2023',
      ),
      ReviewModel(
        id: '3',
        hotelName: 'كورال جيت ريزورت',
        rating: 3,
        comment: 'الغرفة لم تكن نظيفة كما هو متوقع.',
        userName: 'سمير أ.',
        date: '10 يناير 2023',
      ),
    ]);
  }
  
  void _loadPendingRequests() {
    pendingRequests.assignAll([
      PendingRequest(
        id: '1',
        hotelName: 'رويال أوركيد',
        location: 'صنعاء',
        license: 'HTL-22145',
        date: '15 يناير 2023',
        status: 'pending',
      ),
      PendingRequest(
        id: '2',
        hotelName: 'فندق شيراتون',
        location: 'عدن',
        license: 'HTL-99876',
        date: '14 يناير 2023',
        status: 'pending',
      ),
      PendingRequest(
        id: '3',
        hotelName: 'فندق ماريوت',
        location: 'تعز',
        license: 'HTL-55678',
        date: '13 يناير 2023',
        status: 'pending',
      ),
    ]);
  }
  
  void viewRequest(String requestId) {
    Get.toNamed('/admin/onboarding/details/$requestId');
  }
  
  void approveRequest(String requestId) {
    final request = pendingRequests.firstWhere((req) => req.id == requestId);
    // Update status
    Get.snackbar(
      'success'.tr,
      'approved'.tr,
      backgroundColor: AppColors.successColor,
      colorText: Colors.white,
    );
  }
  
  void rejectRequest(String requestId) {
    final request = pendingRequests.firstWhere((req) => req.id == requestId);
    // Update status
    Get.snackbar(
      'success'.tr,
      'rejected'.tr,
      backgroundColor: AppColors.dangerColor,
      colorText: Colors.white,
    );
  }
  
  void refreshData() {
    _loadStats();
    _loadRecentReviews();
    _loadPendingRequests();
    update();
  }
}