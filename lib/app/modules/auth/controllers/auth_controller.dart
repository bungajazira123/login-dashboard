import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class AuthController extends GetxController {
  final box = GetStorage();

  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;

  final String baseUrl = "http://127.0.0.1:8000/api";

  void togglePassword() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  void login() async {
    String email = emailController.text;
    String password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Email dan Password wajib diisi");
      return;
    }

    try {
      isLoading(true);

      var response = await http.post(
        Uri.parse("$baseUrl/login"),
        headers: {
          "Accept": "application/json",
        },
        body: {
          "email": email,
          "password": password,
        },
      );

      var data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // ✅ SIMPAN TOKEN
        box.write("token", data['access_token']);
        box.write("user", data['user']);

        Get.snackbar("Success", data['message']);

        // pindah ke dashboard
        Get.offAllNamed('/dashboard');
      } else {
        Get.snackbar("Error", data['message'] ?? "Login gagal");
      }
    } catch (e) {
      Get.snackbar("Error", "Tidak bisa konek ke server");
    } finally {
      isLoading(false);
    }
  }

  void logout() async {
    try {
      String? token = box.read("token");

      await http.post(
        Uri.parse("$baseUrl/logout"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
    } catch (e) {
      print("Logout error: $e");
    }

    // 🔥 WAJIB: hapus semua data
    box.erase();

    // 🔥 WAJIB: kembali ke login & hapus semua halaman sebelumnya
    Get.offAllNamed('/login');
  }
}
