class UserModel {
  final String id;
  final String username;
  final String fullName;
  final String email;
  final String phone;
  final String role; // 'manager' or 'admin'
  final String? hotelId;
  final String? hotelName;
  final String avatarUrl;
  final bool isActive;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.username,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.hotelId,
    this.hotelName,
    this.avatarUrl = 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
    this.isActive = true,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: json['role'] ?? 'manager',
      hotelId: json['hotelId'],
      hotelName: json['hotelName'],
      avatarUrl: json['avatarUrl'] ?? 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'role': role,
      'hotelId': hotelId,
      'hotelName': hotelName,
      'avatarUrl': avatarUrl,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Mock data for development
  static List<UserModel> mockUsers = [
    UserModel(
      id: '1',
      username: 'ahmed',
      fullName: 'أحمد اليماني',
      email: 'ahmed@sunrise-palace.com',
      phone: '+967 777 123 456',
      role: 'manager',
      hotelId: '101',
      hotelName: 'صن رايز بالاس',
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
      isActive: true,
      createdAt: DateTime(2023, 1, 1),
    ),
    UserModel(
      id: '2',
      username: 'admin',
      fullName: 'محمد المدير',
      email: 'admin@bookease.com',
      phone: '+967 700 123 456',
      role: 'admin',
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e',
      isActive: true,
      createdAt: DateTime(2023, 1, 1),
    ),
  ];
}