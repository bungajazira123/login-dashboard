part of 'app_pages.dart';

abstract class Routes {
  Routes._();

  static const LOGIN = _Paths.LOGIN;
  static const DASHBOARD = _Paths.DASHBOARD;
  static const PRODUK = _Paths.PRODUK;
  static const PROFILE = _Paths.PROFILE;
  static const PESANAN = _Paths.PESANAN;
  static const KATEGORI = _Paths.KATEGORI;
  static const CHECKOUT = _Paths.CHECKOUT;
  static const ORDER_SUCCESS = _Paths.ORDER_SUCCESS;
}

abstract class _Paths {
  _Paths._();

  static const LOGIN = '/login';
  static const DASHBOARD = '/dashboard';
  static const PRODUK = '/produk';
  static const PROFILE = '/profile';
  static const PESANAN = '/pesanan';
  static const KATEGORI = '/kategori';
  static const CHECKOUT = '/checkout';
  static const ORDER_SUCCESS = '/order-success';
}
