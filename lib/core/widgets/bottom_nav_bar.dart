import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';

import '../values/colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final String currentRoute;
  final String userRole;

  const CustomBottomNavBar({
    Key? key,
    required this.currentRoute,
    required this.userRole,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Get.theme.cardColor,
      selectedItemColor: AppColors.primaryColor,
      unselectedItemColor: AppColors.darkGray,
      currentIndex: _getCurrentIndex(),
      onTap: (index) => _onItemTapped(index),
      type: BottomNavigationBarType.fixed,
      items: [
        if (userRole == 'manager') ...[
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.calendar_today),
            label: 'الحجوزات',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.attach_money),
            label: 'المدفوعات',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.reviews),
            label: 'التقييمات',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: 'الملف',
          ),
        ] else if (userRole == 'admin') ...[
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.people),
            label: 'المستخدمين',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.attach_money),
            label: 'المالية',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.notifications),
            label: 'الإشعارات',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: 'الإعدادات',
          ),
        ],
      ],
    );
  }

  int _getCurrentIndex() {
    final routes = userRole == 'manager'
        ? [
      '/manager/overview',
      '/manager/reservations',
      '/manager/payments',
      '/manager/reviews',
      '/manager/profile',
    ]
        : [
      '/admin/overview',
      '/admin/users',
      '/admin/financial',
      '/admin/notifications',
      '/admin/settings',
    ];

    final index = routes.indexWhere((route) => currentRoute.startsWith(route));
    return index >= 0 ? index : 0;
  }

  void _onItemTapped(int index) {
    if (userRole == 'manager') {
      switch (index) {
        case 0:
          Get.toNamed('/manager/overview');
          break;
        case 1:
          Get.toNamed('/manager/reservations');
          break;
        case 2:
          Get.toNamed('/manager/payments');
          break;
        case 3:
          Get.toNamed('/manager/reviews');
          break;
        case 4:
          Get.toNamed('/manager/profile');
          break;
      }
    } else {
      switch (index) {
        case 0:
          Get.toNamed('/admin/overview');
          break;
        case 1:
          Get.toNamed('/admin/users');
          break;
        case 2:
          Get.toNamed('/admin/financial');
          break;
        case 3:
          Get.toNamed('/admin/notifications');
          break;
        case 4:
          Get.toNamed('/admin/settings');
          break;
      }
    }
  }
}