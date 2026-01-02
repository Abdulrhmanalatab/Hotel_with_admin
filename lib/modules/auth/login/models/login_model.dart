class LoginModel {
  String? username;
  String? password;
  String? fullName;
  String? email;
  String? phone;
  String? hotelName;
  String role;
  String authType;

  LoginModel({
    this.username,
    this.password,
    this.fullName,
    this.email,
    this.phone,
    this.hotelName,
    required this.role,
    required this.authType,
  });

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'password': password,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'hotelName': hotelName,
      'role': role,
      'authType': authType,
    };
  }

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      username: json['username'],
      password: json['password'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      hotelName: json['hotelName'],
      role: json['role'] ?? 'manager',
      authType: json['authType'] ?? 'login',
    );
  }
}