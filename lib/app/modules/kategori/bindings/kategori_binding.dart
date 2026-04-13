import 'package:get/get.dart';
import 'package:app_canteen/app/modules/kategori/controllers/kategori_controller.dart';

class KategoriBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<KategoriController>(() => KategoriController());
  }
}
