import 'package:app_canteen/app/modules/auth/views/login_view.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/modules/dashboard/views/dashboard_views.dart';
import 'package:app_canteen/app/modules/dashboard/bindings/dashboard_binding.dart';
import 'package:app_canteen/app/modules/auth/bindings/auth_binding.dart';
import 'package:app_canteen/app/modules/profile/views/profile_view.dart';
import 'package:app_canteen/app/modules/profile/bindings/profile_binding.dart';



class AppPages {
  static final routes = [
    GetPage(
      name: '/login',
      page: () => LoginView(),
      binding: AuthBinding(),
    ),

    // ✅ Tambahin ini
    GetPage(
      name: '/dashboard',
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),

    GetPage(
      name: '/profile',
      page: () => ProfileView(),
      binding: ProfileBinding(),
    ),

    
  ];
}
