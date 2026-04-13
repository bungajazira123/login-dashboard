import 'package:get/get.dart';

// AUTH
import 'package:app_canteen/app/modules/auth/views/login_view.dart';
import 'package:app_canteen/app/modules/auth/bindings/auth_binding.dart';

// DASHBOARD
import 'package:app_canteen/app/modules/dashboard/views/dashboard_views.dart';
import 'package:app_canteen/app/modules/dashboard/bindings/dashboard_binding.dart';

// PROFILE
import 'package:app_canteen/app/modules/profile/views/profile_view.dart';
import 'package:app_canteen/app/modules/profile/bindings/profile_binding.dart';

// PRODUK
import 'package:app_canteen/app/modules/produk/views/produk_views.dart';
import 'package:app_canteen/app/modules/produk/bindings/produk_binding.dart';

// PESANAN
import 'package:app_canteen/app/modules/pesanan/views/pesanan_views.dart';
import 'package:app_canteen/app/modules/pesanan/views/checkout_view.dart';
import 'package:app_canteen/app/modules/pesanan/views/order_success_view.dart';
import 'package:app_canteen/app/modules/pesanan/bindings/pesanan_binding.dart';

// KATEGORI
import 'package:app_canteen/app/modules/kategori/views/kategori_views.dart';
import 'package:app_canteen/app/modules/kategori/bindings/kategori_binding.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._(); 

  static const INITIAL = Routes.LOGIN;

  static final routes = <GetPage>[
    // login
    GetPage(
      name: Routes.LOGIN,
      page: () => LoginView(),
      binding: AuthBinding(),
    ),

    // dashboard
    GetPage(
      name: Routes.DASHBOARD,
      page: () => DashboardView(),
      bindings: [
        DashboardBinding(),
        ProdukBinding(), // produk langsung bisa dipakai di dashboard
        PesananBinding(), // pesanan tersimpan sejak dashboard
      ],
    ),

    // produk
    GetPage(
      name: Routes.PRODUK,
      page: () => ProdukView(),
      binding: ProdukBinding(),
    ),

    // profile
    GetPage(
      name: Routes.PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
    ),

    GetPage(
      name: Routes.PESANAN,
      page: () => PesananView(),
      binding: PesananBinding(),
    ),

    GetPage(
      name: Routes.CHECKOUT,
      page: () => const CheckoutView(),
      binding: PesananBinding(),
    ),

    GetPage(
      name: Routes.ORDER_SUCCESS,
      page: () => const OrderSuccessView(),
      binding: PesananBinding(),
    ),

    GetPage(
      name: Routes.KATEGORI,
      page: () => KategoriView(),
      binding: KategoriBinding(),
    ),
  ];
}
