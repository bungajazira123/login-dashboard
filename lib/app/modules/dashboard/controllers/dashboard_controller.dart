import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DashboardController extends GetxController {
  final box = GetStorage();

  var username = "".obs;

  @override
  void onInit() {
    super.onInit();

    var user = box.read("user");
    username.value = user['name'];
  }

  void logout() {
    Get.find().logout(); // panggil dari AuthController
  }
}
