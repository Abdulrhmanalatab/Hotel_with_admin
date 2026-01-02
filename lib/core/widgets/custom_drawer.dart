import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/controllers/auth_controller.dart';
import '../../core/values/colors.dart';
import '../values/colors.dart';
import '../values/strings.dart';

class CustomDrawer extends StatelessWidget {
  final String userRole; // 'manager' or 'admin'

  const CustomDrawer({Key? key, required this.userRole}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final isRTL = Get.locale?.languageCode == 'ar';

    return Drawer(
      backgroundColor: Get.theme.colorScheme.background,
      child: SafeArea(
        child: Column(
          children: [
            // User Info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      authController.currentUser?.avatarUrl ??
                          'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    authController.currentUser?.fullName ?? 'مستخدم',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    userRole == 'admin' ? 'مدير النظام' : 'مدير الفندق',
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Dashboard
                  _buildDrawerItem(
                    icon: Icons.dashboard,
                    title: 'لوحة التحكم',
                    onTap: () => _navigateTo('/${userRole}/overview'),
                  ),

                  if (userRole == 'manager') ...[
                    _buildDivider(),
                    _buildSectionHeader('إدارة الفندق'),
                    _buildDrawerItem(
                      icon: Icons.hotel,
                      title: 'طلب الانضمام',
                      onTap: () => Get.toNamed('/manager/onboarding'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.policy,
                      title: 'السياسات',
                      onTap: () => Get.toNamed('/manager/policies'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.room_service,
                      title: 'الخدمات',
                      onTap: () => Get.toNamed('/manager/services'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.location_on,
                      title: 'الأماكن القريبة',
                      onTap: () => Get.toNamed('/manager/nearby'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.business,
                      title: 'الفروع',
                      onTap: () => Get.toNamed('/manager/branches'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.king_bed,
                      title: 'الغرف والقاعات',
                      onTap: () => Get.toNamed('/manager/rooms'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.local_offer,
                      title: 'العروض',
                      onTap: () => Get.toNamed('/manager/offers'),
                    ),
                  ],

                  if (userRole == 'admin') ...[
                    _buildDivider(),
                    _buildSectionHeader('إدارة النظام'),
                    _buildDrawerItem(
                      icon: Icons.people,
                      title: 'المستخدمين',
                      onTap: () => Get.toNamed('/admin/users'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.security,
                      title: 'الأدوار والصلاحيات',
                      onTap: () => Get.toNamed('/admin/roles'),
                    ),
                    _buildDrawerItem(
                      icon: Icons.attach_money,
                      title: 'الإدارة المالية',
                      onTap: () => Get.toNamed('/admin/financial'),
                    ),
                  ],

                  // Common Sections
                  _buildDivider(),
                  _buildSectionHeader('الحجوزات والمدفوعات'),
                  _buildDrawerItem(
                    icon: Icons.calendar_today,
                    title: 'الحجوزات',
                    onTap: () => Get.toNamed('/${userRole}/reservations'),
                  ),
                  _buildDrawerItem(
                    icon: Icons.payment,
                    title: 'المدفوعات',
                    onTap: () => Get.toNamed('/${userRole}/payments'),
                  ),
                  _buildDrawerItem(
                    icon: Icons.reviews,
                    title: 'التقييمات',
                    onTap: () => Get.toNamed('/${userRole}/reviews'),
                  ),

                  _buildDivider(),
                  _buildSectionHeader('الإعدادات'),
                  _buildDrawerItem(
                    icon: Icons.person,
                    title: 'الملف الشخصي',
                    onTap: () => Get.toNamed('/${userRole}/profile'),
                  ),
                  _buildDrawerItem(
                    icon: Icons.notifications,
                    title: 'الإشعارات',
                    onTap: () => Get.toNamed('/${userRole}/notifications'),
                  ),
                  _buildDrawerItem(
                    icon: Icons.settings,
                    title: 'الإعدادات',
                    onTap: () => Get.toNamed('/${userRole}/settings'),
                  ),
                ],
              ),
            ),

            // Logout Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => authController.logout(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.dangerColor,
                    padding: const EdgeInsets.all(15),
                  ),
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text(
                    'تسجيل الخروج',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.darkGray,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 1);
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.primaryColor),
      onTap: onTap,
    );
  }

  void _navigateTo(String route) {
    if (Get.currentRoute != route) {
      Get.toNamed(route);
    } else {
      Get.back();
    }
  }
}