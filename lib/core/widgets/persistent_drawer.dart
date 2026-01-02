import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/controllers/auth_controller.dart';
import '../../core/values/colors.dart';

import '../controllers/language_controller.dart';
import '../controllers/theme_controller.dart';

class PersistentDrawer extends StatefulWidget {
  final String userRole;
  final Widget child;
  final String? currentRoute;

  const PersistentDrawer({
    Key? key,
    required this.userRole,
    required this.child,
    this.currentRoute,
  }) : super(key: key);

  @override
  _PersistentDrawerState createState() => _PersistentDrawerState();
}

class _PersistentDrawerState extends State<PersistentDrawer> {
  bool _isDrawerOpen = true;
  final double _drawerWidth = 280;
  final double _collapsedWidth = 70;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.theme.colorScheme.background,
      body: Row(
        children: [
          // Drawer Section
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _isDrawerOpen ? _drawerWidth : _collapsedWidth,
            decoration: BoxDecoration(
              color: Get.theme.cardColor,
              border: Border(
                right: BorderSide(
                  color: Get.isDarkMode
                      ? Colors.white12
                      : Colors.black12,
                  width: 1,
                ),
              ),
            ),
            child: Column(
              children: [
                // Drawer Header
                Container(
                  height: 80,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    border: Border(
                      bottom: BorderSide(
                        color: Get.isDarkMode
                            ? Colors.white12
                            : Colors.black12,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      if (_isDrawerOpen)
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
                          ),
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _isDrawerOpen
                            ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'BookEase',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              widget.userRole == 'admin'
                                  ? 'مدير النظام'
                                  : 'مدير الفندق',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        )
                            : const Center(
                          child: Icon(
                            Icons.hotel,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _isDrawerOpen
                              ? Icons.chevron_left
                              : Icons.chevron_right,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _isDrawerOpen = !_isDrawerOpen;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _buildDrawerContent(),
                ),
              ],
            ),
          ),

          // Main Content Section
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                Container(
                  height: 80,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Get.theme.cardColor,
                    border: Border(
                      bottom: BorderSide(
                        color: Get.isDarkMode
                            ? Colors.white12
                            : Colors.black12,
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Page Title
                      Expanded(
                        child: Text(
                          _getPageTitle(widget.currentRoute ?? ''),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),

                      // Actions
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.notifications),
                            color: AppColors.primaryColor,
                            onPressed: () => _navigateToNotifications(),
                          ),
                          IconButton(
                            icon: const Icon(Icons.language),
                            color: AppColors.primaryColor,
                            onPressed: () => _toggleLanguage(),
                          ),
                          IconButton(
                            icon: Icon(
                              Get.isDarkMode
                                  ? Icons.light_mode
                                  : Icons.dark_mode,
                            ),
                            color: AppColors.primaryColor,
                            onPressed: () => _toggleTheme(),
                          ),
                          const SizedBox(width: 10),
                          _buildUserAvatar(),
                        ],
                      ),
                    ],
                  ),
                ),

                // Page Content
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerContent() {
    final authController = Get.find<AuthController>();
    final currentRoute = widget.currentRoute ?? '';

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        // Dashboard Section
        _buildDrawerSection(
          title: _isDrawerOpen ? 'لوحة التحكم' : null,
          icon: Icons.dashboard,
          isActive: currentRoute.contains('overview'),
          onTap: () => _navigateTo('/${widget.userRole}/overview'),
        ),

        if (widget.userRole == 'manager') ...[
          _buildDivider(),
          if (_isDrawerOpen)
            _buildSectionHeader('إدارة الفندق'),
          _buildDrawerItem(
            icon: Icons.hotel,
            title: 'طلب الانضمام',
            isActive: currentRoute.contains('onboarding'),
            onTap: () => Get.toNamed('/manager/onboarding'),
          ),
          _buildDrawerItem(
            icon: Icons.policy,
            title: 'السياسات',
            isActive: currentRoute.contains('policies'),
            onTap: () => Get.toNamed('/manager/policies'),
          ),
          _buildDrawerItem(
            icon: Icons.room_service,
            title: 'الخدمات',
            isActive: currentRoute.contains('services'),
            onTap: () => Get.toNamed('/manager/services'),
          ),
          _buildDrawerItem(
            icon: Icons.location_on,
            title: 'الأماكن القريبة',
            isActive: currentRoute.contains('nearby'),
            onTap: () => Get.toNamed('/manager/nearby'),
          ),
          _buildDrawerItem(
            icon: Icons.business,
            title: 'الفروع',
            isActive: currentRoute.contains('branches'),
            onTap: () => Get.toNamed('/manager/branches'),
          ),
          _buildDrawerItem(
            icon: Icons.king_bed,
            title: 'الغرف والقاعات',
            isActive: currentRoute.contains('rooms'),
            onTap: () => Get.toNamed('/manager/rooms'),
          ),
          _buildDrawerItem(
            icon: Icons.local_offer,
            title: 'العروض',
            isActive: currentRoute.contains('offers'),
            onTap: () => Get.toNamed('/manager/offers'),
          ),
        ],

        if (widget.userRole == 'admin') ...[
          _buildDivider(),
          if (_isDrawerOpen)
            _buildSectionHeader('إدارة النظام'),
          _buildDrawerItem(
            icon: Icons.people,
            title: 'المستخدمين',
            isActive: currentRoute.contains('users'),
            onTap: () => Get.toNamed('/admin/users'),
          ),
          _buildDrawerItem(
            icon: Icons.security,
            title: 'الأدوار والصلاحيات',
            isActive: currentRoute.contains('roles'),
            onTap: () => Get.toNamed('/admin/roles'),
          ),
          _buildDrawerItem(
            icon: Icons.attach_money,
            title: 'الإدارة المالية',
            isActive: currentRoute.contains('financial'),
            onTap: () => Get.toNamed('/admin/financial'),
          ),
        ],

        // Common Sections
        _buildDivider(),
        if (_isDrawerOpen)
          _buildSectionHeader('الحجوزات والمدفوعات'),
        _buildDrawerItem(
          icon: Icons.calendar_today,
          title: 'الحجوزات',
          isActive: currentRoute.contains('reservations'),
          onTap: () => Get.toNamed('/${widget.userRole}/reservations'),
        ),
        _buildDrawerItem(
          icon: Icons.payment,
          title: 'المدفوعات',
          isActive: currentRoute.contains('payments'),
          onTap: () => Get.toNamed('/${widget.userRole}/payments'),
        ),
        _buildDrawerItem(
          icon: Icons.reviews,
          title: 'التقييمات',
          isActive: currentRoute.contains('reviews'),
          onTap: () => Get.toNamed('/${widget.userRole}/reviews'),
        ),

        _buildDivider(),
        if (_isDrawerOpen)
          _buildSectionHeader('الإعدادات'),
        _buildDrawerItem(
          icon: Icons.person,
          title: 'الملف الشخصي',
          isActive: currentRoute.contains('profile'),
          onTap: () => Get.toNamed('/${widget.userRole}/profile'),
        ),
        _buildDrawerItem(
          icon: Icons.settings,
          title: 'الإعدادات',
          isActive: currentRoute.contains('settings'),
          onTap: () => Get.toNamed('/${widget.userRole}/settings'),
        ),

        // Logout Button
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: () => authController.logout(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dangerColor,
              padding: const EdgeInsets.all(12),
            ),
            icon: const Icon(Icons.logout, color: Colors.white, size: 20),
            label: _isDrawerOpen
                ? const Text(
              'تسجيل الخروج',
              style: TextStyle(color: Colors.white),
            )
                : const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }

  Widget _buildDrawerSection({
    required IconData icon,
    String? title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primaryColor.withOpacity(0.15)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? AppColors.primaryColor : AppColors.darkGray,
        ),
        title: _isDrawerOpen && title != null
            ? Text(
          title,
          style: TextStyle(
            fontWeight: isActive ? FontWeight.w700 : FontWeight.normal,
            color: isActive ? AppColors.primaryColor : Colors.black,
          ),
        )
            : null,
        onTap: onTap,
        minLeadingWidth: 0,
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primaryColor.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? AppColors.primaryColor : AppColors.darkGray,
          size: 22,
        ),
        title: _isDrawerOpen
            ? Text(
          title,
          style: TextStyle(
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            color: isActive ? AppColors.primaryColor : Colors.black,
            fontSize: 14,
          ),
        )
            : null,
        onTap: onTap,
        minLeadingWidth: 0,
        dense: true,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.darkGray,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 16,
      endIndent: 16,
    );
  }

  Widget _buildUserAvatar() {
    final authController = Get.find<AuthController>();

    return GestureDetector(
      onTap: () => Get.toNamed('/${widget.userRole}/profile'),
      child: CircleAvatar(
        radius: 18,
        backgroundImage: NetworkImage(
          authController.currentUser?.avatarUrl ??
              'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde',
        ),
      ),
    );
  }

  String _getPageTitle(String route) {
    final routeMap = {
      'overview': 'نظرة عامة',
      'onboarding': 'طلب انضمام الفندق',
      'policies': 'سياسات الفندق',
      'services': 'الخدمات والمرافق',
      'nearby': 'الأماكن القريبة',
      'branches': 'فروع الفندق',
      'rooms': 'الغرف والقاعات',
      'offers': 'العروض والتسعير',
      'reservations': 'إدارة الحجوزات',
      'payments': 'المدفوعات',
      'reviews': 'تقييمات العملاء',
      'users': 'إدارة المستخدمين',
      'roles': 'الأدوار والصلاحيات',
      'financial': 'الإدارة المالية',
      'notifications': 'الإشعارات',
      'profile': 'الملف الشخصي',
      'settings': 'الإعدادات',
    };

    for (var key in routeMap.keys) {
      if (route.contains(key)) {
        return routeMap[key]!;
      }
    }

    return 'لوحة التحكم';
  }

  void _navigateTo(String route) {
    if (Get.currentRoute != route) {
      Get.toNamed(route);
    }
  }

  void _navigateToNotifications() {
    Get.toNamed('/${widget.userRole}/notifications');
  }

  void _toggleLanguage() {
    final languageController = Get.find<LanguageController>();
    languageController.toggleLanguage();
  }

  void _toggleTheme() {
    final themeController = Get.find<ThemeController>();
    themeController.toggleTheme();
  }
}