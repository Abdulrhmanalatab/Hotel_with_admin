class AdminNotificationModel {
  String id;
  String title;
  String message;
  String time;
  String type; // hotel_join, payment_issue, new_user, new_review, system_update
  bool isUnread;

  AdminNotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    this.isUnread = true,
  });

  factory AdminNotificationModel.fromJson(Map<String, dynamic> json) {
    return AdminNotificationModel(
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
  static List<AdminNotificationModel> mockNotifications = [
    AdminNotificationModel(
      id: '1',
      title: 'طلب انضمام جديد',
      message: 'فندق رويال أوركيد يطلب الانضمام إلى المنصة',
      time: 'منذ 3 ساعات',
      type: 'hotel_join',
      isUnread: true,
    ),
    AdminNotificationModel(
      id: '2',
      title: 'مشكلة في الدفع',
      message: 'فشل في معالجة دفعة لفندق صن رايز بالاس',
      time: 'منذ 5 ساعات',
      type: 'payment_issue',
      isUnread: true,
    ),
    AdminNotificationModel(
      id: '3',
      title: 'مستخدم جديد',
      message: 'سارة محمد سجلت في التطبيق اليوم',
      time: 'منذ يوم',
      type: 'new_user',
      isUnread: false,
    ),
    AdminNotificationModel(
      id: '4',
      title: 'تقييم جديد',
      message: 'علي م. قام بتقييم فندق تاج سبأ بـ 5 نجوم',
      time: 'منذ يومين',
      type: 'new_review',
      isUnread: false,
    ),
    AdminNotificationModel(
      id: '5',
      title: 'تحديث النظام',
      message: 'تم تحديث النظام إلى الإصدار 2.1.0 بنجاح',
      time: 'منذ 3 أيام',
      type: 'system_update',
      isUnread: false,
    ),
  ];
}