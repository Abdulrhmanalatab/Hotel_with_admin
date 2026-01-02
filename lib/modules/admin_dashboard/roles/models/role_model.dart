import 'package:get/get.dart';

class RoleModel {
  final String id;
  final String name;
  final String description;
  final int userCount;

  RoleModel({
    required this.id,
    required this.name,
    required this.description,
    required this.userCount,
  });

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      userCount: json['userCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'userCount': userCount,
    };
  }

  // Mock data
  static List<RoleModel> mockRoles = [
    RoleModel(
      id: '1',
      name: 'systemAdmin'.tr,
      description: 'fullSystemAccess'.tr,
      userCount: 3,
    ),
    RoleModel(
      id: '2',
      name: 'financeManager'.tr,
      description: 'financeManagement'.tr,
      userCount: 5,
    ),
    RoleModel(
      id: '3',
      name: 'contentManager'.tr,
      description: 'contentManagement'.tr,
      userCount: 7,
    ),
    RoleModel(
      id: '4',
      name: 'hotelSupport'.tr,
      description: 'hotelSupportDesc'.tr,
      userCount: 12,
    ),
  ];
}