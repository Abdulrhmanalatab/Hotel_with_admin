class ReviewModel {
  final String id;
  final int rating; // 1-5
  final String comment;
  final String userName;
  final String date;

  ReviewModel({
    required this.id,
    required this.rating,
    required this.comment,
    required this.userName,
    required this.date,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? '',
      rating: json['rating'] ?? 5,
      comment: json['comment'] ?? '',
      userName: json['userName'] ?? '',
      date: json['date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'rating': rating,
      'comment': comment,
      'userName': userName,
      'date': date,
    };
  }

  // Mock data
  static List<ReviewModel> mockReviews = [
    ReviewModel(
      id: '1',
      rating: 5,
      comment: 'إقامة رائعة! الخدمة ممتازة والغرف نظيفة.',
      userName: 'علي م.',
      date: '15 يناير 2023',
    ),
    ReviewModel(
      id: '2',
      rating: 4,
      comment: 'جيد ولكن المنطقة صاخبة بعض الشيء.',
      userName: 'يارا ك.',
      date: '12 يناير 2023',
    ),
    ReviewModel(
      id: '3',
      rating: 3,
      comment: 'الغرفة لم تكن نظيفة كما هو متوقع.',
      userName: 'سمير أ.',
      date: '10 يناير 2023',
    ),
  ];
}