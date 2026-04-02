import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  final box = GetStorage();

  var name = "".obs;
  var email = "".obs;

  @override
  void onInit() {
    super.onInit();

    var user = box.read("user");

    if (user != null) {
      name.value = user['name'] ?? "";
      email.value = user['email'] ?? "";
    }
  }
}
