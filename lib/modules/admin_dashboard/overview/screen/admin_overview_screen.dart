import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/overview_controller.dart';

class AdminOverviewScreen extends GetView<AdminOverviewController> {
  const AdminOverviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PersistentDrawer(
      userRole: 'admin',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeSection(),
            const SizedBox(height: 20),
            _buildStatsGrid(),
            const SizedBox(height: 30),
            _buildRecentReviews(),
            const SizedBox(height: 30),
            _buildPendingRequests(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeSection() {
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
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e',
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مرحباً محمد،',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'مدير النظام',
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.darkGray,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'اليوم: ${DateTime.now().toString().split(' ')[0]}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.grayColor,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            color: AppColors.primaryColor,
            onPressed: () => controller.refreshData(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Obx(() {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: Get.width > 1200 ? 4 : 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 1.8,
        ),
        itemCount: controller.stats.length,
        itemBuilder: (context, index) {
          final stat = controller.stats[index];
          return StatCard(
            icon: stat.icon,
            iconColor: stat.iconColor,
            iconBgColor: stat.iconBgColor,
            number: stat.number,
            label: stat.label,
            change: stat.change,
            isPositive: stat.isPositive,
          );
        },
      );
    });
  }

  Widget _buildRecentReviews() {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'آخر التقييمات',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryColor,
                ),
              ),
              TextButton(
                onPressed: () => Get.toNamed('/admin/reviews'),
                child: const Text('عرض الكل'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() {
            return DataTable(
              columns: const [
                DataColumn(label: Text('الفندق')),
                DataColumn(label: Text('التقييم')),
                DataColumn(label: Text('التعليق')),
                DataColumn(label: Text('المستخدم')),
                DataColumn(label: Text('التاريخ')),
              ],
              rows: controller.recentReviews.map((review) {
                return DataRow(
                  cells: [
                    DataCell(Text(review.hotelName)),
                    DataCell(_buildRatingStars(review.rating)),
                    DataCell(
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: Text(
                          review.comment,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                    ),
                    DataCell(Text(review.userName)),
                    DataCell(Text(review.date)),
                  ],
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRatingStars(int rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          size: 16,
          color: AppColors.accentColor,
        );
      }),
    );
  }

  Widget _buildPendingRequests() {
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
    Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Text(
    'الطلبات المعلقة',
    style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryColor,
    ),
    ),
    ElevatedButton(
    onPressed: () => Get.toNamed('/admin/onboarding'),
    style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryColor,
    ),
    child: const Text('مراجعة الكل'),
    ),
    ],
    ),
    const SizedBox(height: 20),
    Obx(() {
    return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
    columns: const [
    DataColumn(label: Text('الفندق')),
    DataColumn(label: Text('الموقع')),
    DataColumn(label: Text('الترخيص')),
    DataColumn(label: Text('التاريخ')),
    DataColumn(label: Text('الحالة')),
    DataColumn(label: Text('الإجراءات')),
    ],
    rows: controller.pendingRequests.map((request) {
    return DataRow(
    cells: [
    DataCell(Text(request.hotelName)),
    DataCell(Text(request.location)),
    DataCell(Text(request.license)),
    DataCell(Text(request.date)),
    DataCell(_buildStatusBadge(request.status)),
    DataCell(
    Row(
    children: [
    IconButton(
    icon: const Icon(Icons.remove_red_eye, size: 20),
    color: AppColors.primaryColor,
    onPressed: () =>
    controller.viewRequest(request.id),
    ),
    IconButton(
    icon: const Icon(Icons.check, size: 20),
    color: AppColors.successColor,
    onPressed: () =>
    controller.approveRequest(request.id),
    ),
    IconButton(
    icon: const Icon(Icons.close, size: 20),
    color: AppColors.dangerColor,
    onPressed: () =>
    controller.rejectRequest(request.id),
    ),
    ],
    ),
    ),
    ],
    );
    }).toList(),
    ));
  }),
  ],
  )
  );
}

Widget _buildStatusBadge(String status) {
  Color bgColor;
  Color textColor;
  String label;

  switch (status) {
    case 'pending':
      bgColor = AppColors.pendingBg;
      textColor = AppColors.warningColor;
      label = 'قيد المراجعة';
      break;
    case 'approved':
      bgColor = AppColors.confirmedBg;
      textColor = AppColors.successColor;
      label = 'موافق عليه';
      break;
    case 'rejected':
      bgColor = AppColors.cancelledBg;
      textColor = AppColors.dangerColor;
      label = 'مرفوض';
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