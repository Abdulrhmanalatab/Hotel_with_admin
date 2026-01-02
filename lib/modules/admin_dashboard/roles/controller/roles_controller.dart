import 'package:get/get.dart';
import '../models/role_model.dart';

class RolesController extends GetxController {
  final RxList<RoleModel> roles = <RoleModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadRoles();
  }

  void _loadRoles() {
    roles.assignAll(RoleModel.mockRoles);
  }

  void addNewRole() {
    Get.toNamed('/admin/roles/add');
  }

  void editRole(String roleId) {
    Get.toNamed('/admin/roles/edit/$roleId');
  }
}