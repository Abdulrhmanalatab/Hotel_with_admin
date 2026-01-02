import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/reviews_controller.dart';
import '../models/review_model.dart';

class ReviewsScreen extends GetView<ReviewsController> {
  const ReviewsScreen({Key? key}) : super(key: key);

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
            Text(
              'customerReviews'.tr,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            _buildReviewsTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewsTable() {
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
              DataColumn(label: Text('rating'.tr)),
              DataColumn(label: Text('review'.tr)),
              DataColumn(label: Text('user'.tr)),
              DataColumn(label: Text('date'.tr)),
              DataColumn(label: Text('actions'.tr)),
            ],
            rows: controller.reviews.map((review) {
              return DataRow(
                cells: [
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
                  DataCell(
                    ElevatedButton(
                      onPressed: () => controller.replyToReview(review.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                      ),
                      child: Text(
                        'reply'.tr,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          )
        );
      }),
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
}