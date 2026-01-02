import 'package:get/get.dart';

// Auth
import '../modules/admin_dashboard/notifications/binding/notifications_binding.dart';
import '../modules/admin_dashboard/notifications/screen/notifications_screen.dart';
import '../modules/admin_dashboard/overview/binding/overview_binding.dart';
import '../modules/admin_dashboard/profile/binding/profile_binding.dart';
import '../modules/admin_dashboard/profile/screen/profile_screen.dart';
import '../modules/admin_dashboard/settings/binding/settings_binding.dart';
import '../modules/admin_dashboard/settings/screen/settings_screen.dart';
import '../modules/auth/login/binding/login_binding.dart';
import '../modules/auth/login/screen/login_screen.dart';

// Manager Dashboard
import '../modules/manager_dashboard/overview/binding/overview_binding.dart';
import '../modules/manager_dashboard/overview/screen/overview_screen.dart';
import '../modules/manager_dashboard/onboarding/binding/onboarding_binding.dart';
import '../modules/manager_dashboard/onboarding/screen/onboarding_screen.dart';
import '../modules/manager_dashboard/policies/binding/policies_binding.dart';
import '../modules/manager_dashboard/policies/screen/policies_screen.dart';
import '../modules/manager_dashboard/services/binding/services_binding.dart';
import '../modules/manager_dashboard/services/screen/services_screen.dart';
import '../modules/manager_dashboard/nearby/binding/nearby_binding.dart';
import '../modules/manager_dashboard/nearby/screen/nearby_screen.dart';
import '../modules/manager_dashboard/branches/binding/branches_binding.dart';
import '../modules/manager_dashboard/branches/screen/branches_screen.dart';
import '../modules/manager_dashboard/rooms/binding/rooms_binding.dart';
import '../modules/manager_dashboard/rooms/screen/rooms_screen.dart';
import '../modules/manager_dashboard/offers/binding/offers_binding.dart';
import '../modules/manager_dashboard/offers/screen/offers_screen.dart';
import '../modules/manager_dashboard/reservations/binding/reservations_binding.dart';
import '../modules/manager_dashboard/reservations/screen/reservations_screen.dart';
import '../modules/manager_dashboard/payments/binding/payments_binding.dart';
import '../modules/manager_dashboard/payments/screen/payments_screen.dart';
import '../modules/manager_dashboard/reviews/binding/reviews_binding.dart';
import '../modules/manager_dashboard/reviews/screen/reviews_screen.dart';
import '../modules/manager_dashboard/notifications/binding/notifications_binding.dart';
import '../modules/manager_dashboard/notifications/screen/notifications_screen.dart';
import '../modules/manager_dashboard/profile/binding/profile_binding.dart';
import '../modules/manager_dashboard/profile/screen/profile_screen.dart';
import '../modules/manager_dashboard/settings/binding/settings_binding.dart';
import '../modules/manager_dashboard/settings/screen/settings_screen.dart';

// Admin Dashboard

import '../modules/admin_dashboard/overview/screen/admin_overview_screen.dart';
import '../modules/admin_dashboard/users/binding/users_binding.dart';
import '../modules/admin_dashboard/users/screen/users_screen.dart';
import '../modules/admin_dashboard/roles/binding/roles_binding.dart';
import '../modules/admin_dashboard/roles/screen/roles_screen.dart';
import '../modules/admin_dashboard/financial/binding/financial_binding.dart';
import '../modules/admin_dashboard/financial/screen/financial_screen.dart';


class AppPages {
  static const INITIAL = '/login';

  static final routes = [
    // Auth
    GetPage(
      name: '/login',
      page: () => const LoginScreen(),
      binding: LoginBinding(),
    ),

    // Manager Dashboard Routes
    GetPage(
      name: '/manager/overview',
      page: () => const OverviewScreen(),
      binding: OverviewBinding(),
    ),
    GetPage(
      name: '/manager/onboarding',
      page: () => const OnboardingScreen(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: '/manager/policies',
      page: () => const PoliciesScreen(),
      binding: PoliciesBinding(),
    ),
    GetPage(
      name: '/manager/services',
      page: () => const ServicesScreen(),
      binding: ServicesBinding(),
    ),
    GetPage(
      name: '/manager/nearby',
      page: () => const NearbyScreen(),
      binding: NearbyBinding(),
    ),
    GetPage(
      name: '/manager/branches',
      page: () => const BranchesScreen(),
      binding: BranchesBinding(),
    ),
    GetPage(
      name: '/manager/rooms',
      page: () => const RoomsScreen(),
      binding: RoomsBinding(),
    ),
    GetPage(
      name: '/manager/offers',
      page: () => const OffersScreen(),
      binding: OffersBinding(),
    ),
    GetPage(
      name: '/manager/reservations',
      page: () => const ReservationsScreen(),
      binding: ReservationsBinding(),
    ),
    GetPage(
      name: '/manager/payments',
      page: () => const PaymentsScreen(),
      binding: PaymentsBinding(),
    ),
    GetPage(
      name: '/manager/reviews',
      page: () => const ReviewsScreen(),
      binding: ReviewsBinding(),
    ),
    GetPage(
      name: '/manager/notifications',
      page: () => const NotificationsScreen(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: '/manager/profile',
      page: () => const ProfileScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: '/manager/settings',
      page: () => const SettingsScreen(),
      binding: SettingsBinding(),
    ),

    // Admin Dashboard Routes
    GetPage(
      name: '/admin/overview',
      page: () => const AdminOverviewScreen(),
      binding: AdminOverviewBinding(),
    ),
    GetPage(
      name: '/admin/users',
      page: () => const UsersScreen(),
      binding: UsersBinding(),
    ),
    GetPage(
      name: '/admin/roles',
      page: () => const RolesScreen(),
      binding: RolesBinding(),
    ),
    GetPage(
      name: '/admin/financial',
      page: () => const FinancialScreen(),
      binding: FinancialBinding(),
    ),
    GetPage(
      name: '/admin/notifications',
      page: () => const AdminNotificationsScreen(),
      binding: AdminNotificationsBinding(),
    ),
    GetPage(
      name: '/admin/profile',
      page: () => const AdminProfileScreen(),
      binding: AdminProfileBinding(),
    ),
    GetPage(
      name: '/admin/settings',
      page: () => const AdminSettingsScreen(),
      binding: AdminSettingsBinding(),
    ),
  ];
}