import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/user_model.dart';

class AuthController extends GetxController {
  static AuthController get to => Get.find();

  final Rx<UserModel?> _currentUser = Rx<UserModel?>(null);
  UserModel? get currentUser => _currentUser.value;
  bool get isLoggedIn => _currentUser.value != null;

  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    _checkSavedUser();
  }

  Future<void> _checkSavedUser() async {
    _isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('currentUser');

      if (userJson != null) {
        // Parse user from JSON
        // _currentUser.value = UserModel.fromJson(jsonDecode(userJson));
        await Future.delayed(const Duration(seconds: 1));
      }
    } catch (e) {
      print('Error loading saved user: $e');
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> login(UserModel user) async {
    _currentUser.value = user;

    // Save to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currentUser', user.toJson().toString());
    await prefs.setBool('isLoggedIn', true);
  }

  Future<void> logout() async {
    // Clear local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUser');
    await prefs.setBool('isLoggedIn', false);

    _currentUser.value = null;

    // Navigate to login
    Get.offAllNamed('/login');
  }

  Future<void> updateProfile(UserModel updatedUser) async {
    _currentUser.value = updatedUser;

    // Save to local storage
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currentUser', updatedUser.toJson().toString());

    update();
  }
}