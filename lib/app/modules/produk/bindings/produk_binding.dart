import 'package:get/get.dart';
import 'package:app_canteen/app/modules/produk/controllers/produk_controller.dart';

class ProdukBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProdukController>(() => ProdukController());
  }
}
