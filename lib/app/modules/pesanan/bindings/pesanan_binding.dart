import 'package:get/get.dart';
import 'package:app_canteen/app/modules/pesanan/controllers/pesanan_controller.dart';

class PesananBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<PesananController>(PesananController());
  }
}
