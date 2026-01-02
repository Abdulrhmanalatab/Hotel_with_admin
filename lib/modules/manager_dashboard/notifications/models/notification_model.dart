class NotificationModel {
  String id;
  String title;
  String message;
  String time;
  String type; // offer, booking, review, system
  bool isUnread;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    this.isUnread = true,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      time: json['time'] ?? '',
      type: json['type'] ?? 'system',
      isUnread: json['isUnread'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'message': message,
      'time': time,
      'type': type,
      'isUnread': isUnread,
    };
  }

  // Mock data
  static List<NotificationModel> mockNotifications = [
    NotificationModel(
      id: '1',
      title: 'عرض خاص جديد!',
      message: 'خصم 25% على جميع الفنادق في صنعاء لمدة محدودة',
      time: 'منذ ساعتين',
      type: 'offer',
      isUnread: true,
    ),
    NotificationModel(
      id: '2',
      title: 'تم تأكيد حجزك',
      message: 'تم تأكيد حجزك في فندق تاج سبأ من 15 إلى 19 أكتوبر',
      time: 'منذ يومين',
      type: 'booking',
      isUnread: false,
    ),
    NotificationModel(
      id: '3',
      title: 'قم بتقييم إقامتك',
      message: 'كيف كانت تجربتك في فندق شيراتون عدن؟ شاركنا برأيك',
      time: 'منذ أسبوع',
      type: 'review',
      isUnread: false,
    ),
    NotificationModel(
      id: '4',
      title: 'ترقية الحساب',
      message: 'أنت مؤهل الآن للحصول على خصومات حصرية كعضو متميز',
      time: 'منذ أسبوعين',
      type: 'system',
      isUnread: false,
    ),
  ];
}