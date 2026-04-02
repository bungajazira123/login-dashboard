import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// AUTH
import 'package:app_canteen/app/modules/auth/views/login_view.dart';
import 'package:app_canteen/app/modules/auth/bindings/auth_binding.dart';
import 'package:app_canteen/app/modules/auth/controllers/auth_controller.dart';

// DASHBOARD
import 'package:app_canteen/app/modules/dashboard/views/dashboard_views.dart';
import 'package:app_canteen/app/modules/dashboard/bindings/dashboard_binding.dart';

// PROFILE
import 'package:app_canteen/app/modules/profile/views/profile_view.dart';
import 'package:app_canteen/app/modules/profile/bindings/profile_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // 🔥 penting
  await GetStorage.init();

  // 🔥 REGISTER GLOBAL CONTROLLER
  Get.put(AuthController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Canteen App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
      ),
      initialRoute: '/login',
      getPages: [
        GetPage(
          name: '/login',
          page: () => LoginView(),
          binding: AuthBinding(),
        ),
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
      ],
    );
  }
}
