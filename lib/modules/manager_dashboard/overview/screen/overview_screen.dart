import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/overview_controller.dart';

class OverviewScreen extends GetView<OverviewController> {
  const OverviewScreen({Key? key}) : super(key: key);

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
            _buildWelcomeSection(),
            const SizedBox(height: 20),
            _buildStatsGrid(),
            const SizedBox(height: 30),
            _buildChartsGrid(),
            const SizedBox(height: 30),
            _buildRecentReservations(),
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
              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مرحباً أحمد،',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'فندق صن رايز بالاس',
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

  Widget _buildChartsGrid() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 300,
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
                  'اتجاهات الحجز',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Center(
                    child: Text(
                      'سيتم عرض الرسم البياني هنا',
                      style: const TextStyle(color: AppColors.darkGray),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Container(
            height: 300,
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
                  'اتجاهات الإيرادات',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Center(
                    child: Text(
                      'سيتم عرض الرسم البياني هنا',
                      style: const TextStyle(color: AppColors.darkGray),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentReservations() {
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
    'آخر الحجوزات',
    style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryColor,
    ),
    ),
    TextButton(
    onPressed: () => Get.toNamed('/manager/reservations'),
    child: const Text('عرض الكل'),
    ),
    ],
    ),
    const SizedBox(height: 20),
    Obx(() {
    return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: DataTable(
    columns: const [
    DataColumn(label: Text('الضيف')),
    DataColumn(label: Text('الغرفة')),
    DataColumn(label: Text('الحالة')),
    DataColumn(label: Text('تاريخ الوصول')),
    DataColumn(label: Text('تاريخ المغادرة')),
    DataColumn(label: Text('الدفع')),
    DataColumn(label: Text('الإجراءات')),
    ],
    rows: controller.recentReservations.map((reservation) {
    return DataRow(
    cells: [
    DataCell(Text(reservation.guestName)),
    DataCell(Text(reservation.room)),
    DataCell(_buildStatusBadge(reservation.status)),
    DataCell(Text(reservation.checkInDate)),
    DataCell(Text(reservation.checkOutDate)),
    DataCell(Text(reservation.paymentStatus)),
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
    child: const Text(
    'تفاصيل',
    style: TextStyle(fontSize: 12),
    ),
    ),
    ),
    ],
    );
    }).toList(),
    ));
  }),
  ],
  ),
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
      label = 'مؤكد';
      break;
    case 'pending':
      bgColor = AppColors.pendingBg;
      textColor = AppColors.warningColor;
      label = 'قيد المراجعة';
      break;
    case 'cancelled':
      bgColor = AppColors.cancelledBg;
      textColor = AppColors.dangerColor;
      label = 'ملغى';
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