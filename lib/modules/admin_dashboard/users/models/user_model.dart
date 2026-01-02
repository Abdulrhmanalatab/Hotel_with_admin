class AdminUserModel {
  String id;
  String username;
  String email;
  String phone;
  String registrationDate;
  String status; // active, blocked

  AdminUserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.registrationDate,
    required this.status,
  });

  factory AdminUserModel.fromJson(Map<String, dynamic> json) {
    return AdminUserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      registrationDate: json['registrationDate'] ?? '',
      status: json['status'] ?? 'active',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'phone': phone,
      'registrationDate': registrationDate,
      'status': status,
    };
  }

  // Mock data
  static List<AdminUserModel> mockUsers = [
    AdminUserModel(
      id: '1',
      username: 'أحمد علي',
      email: 'ahmed@example.com',
      phone: '+967 712 345 678',
      registrationDate: '15 يناير 2023',
      status: 'active',
    ),
    AdminUserModel(
      id: '2',
      username: 'سارة محمد',
      email: 'sara@example.com',
      phone: '+967 723 456 789',
      registrationDate: '12 يناير 2023',
      status: 'active',
    ),
    AdminUserModel(
      id: '3',
      username: 'يوسف أحمد',
      email: 'yousef@example.com',
      phone: '+967 734 567 890',
      registrationDate: '10 يناير 2023',
      status: 'blocked',
    ),
  ];
}