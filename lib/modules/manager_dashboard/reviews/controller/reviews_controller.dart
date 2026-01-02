import 'package:get/get.dart';
import '../models/review_model.dart';

class ReviewsController extends GetxController {
  final RxList<ReviewModel> reviews = <ReviewModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadReviews();
  }

  void _loadReviews() {
    reviews.assignAll(ReviewModel.mockReviews);
  }

  void replyToReview(String reviewId) {
    Get.toNamed('/manager/review-reply/$reviewId');
  }
}