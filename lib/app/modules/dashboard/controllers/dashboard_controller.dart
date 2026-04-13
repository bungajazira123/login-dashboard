import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DashboardController extends GetxController {
  final box = GetStorage();

  var username = "".obs;

   var selectedIndex = 0.obs;

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();

    var user = box.read("user");
    username.value = user['name'];
  }

  void logout() {
    Get.find().logout(); // panggil from authcontroller
  }
}
