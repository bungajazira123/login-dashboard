import 'dart:convert';
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class ProdukController extends GetxController {
  final box = GetStorage();

  final String baseUrl = "http://127.0.0.1:8000/api";
  final String baseImageUrl = kIsWeb
      ? "http://127.0.0.1:8000/storage/produk/"
      : defaultTargetPlatform == TargetPlatform.android
          ? "http://10.0.2.2:8000/storage/produk/"
          : "http://127.0.0.1:8000/storage/produk/";

  var produkList = [].obs;
  var kategoriList = [].obs;
  var isLoading = false.obs;

  // form input controller
  final namaController = TextEditingController();
  final hargaController = TextEditingController();
  final stokController = TextEditingController();

  var selectedKategori = "".obs;

  String? get token => box.read("token");

  // url gambar produk
  String getImageUrl(String? foto) {
    if (foto == null || foto.isEmpty) {
      return "https://via.placeholder.com/150";
    }
    return "$baseImageUrl$foto";
  }

  @override
  void onInit() {
    super.onInit();

    if (token == null) {
      Get.snackbar("Error", "Token tidak ditemukan, silakan login ulang");
      return;
    }

    getProduk();
    getKategori();
  }

  @override
  void onClose() {
    namaController.dispose();
    hargaController.dispose();
    stokController.dispose();
    super.onClose();
  }

  // get produk from api
  Future<void> getProduk() async {
    try {
      isLoading(true);

      var response = await http.get(
        Uri.parse("$baseUrl/produk"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print("RESPONSE PRODUK: ${response.body}");

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['data'] != null) {
          produkList.value = data['data'];
        } else {
          produkList.clear();
        }
      } else {
        Get.snackbar("Error", "Gagal ambil produk (${response.statusCode})");
      }
    } catch (e) {
      print("ERROR GET PRODUK: $e");
      Get.snackbar("Error", "Terjadi kesalahan koneksi");
    } finally {
      isLoading(false);
    }
  }

  // get kategori from api
  Future<void> getKategori() async {
    try {
      var response = await http.get(
        Uri.parse("$baseUrl/kategori"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      print("RESPONSE KATEGORI: ${response.body}");

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        if (data['data'] != null) {
          kategoriList.value = data['data'];
        } else {
          kategoriList.clear();
        }
      } else {
        Get.snackbar("Error", "Gagal ambil kategori");
      }
    } catch (e) {
      print("ERROR GET KATEGORI: $e");
      Get.snackbar("Error", "Koneksi gagal");
    }
  }

  // tambah produk
  Future<void> tambahProduk() async {
    if (namaController.text.isEmpty ||
        hargaController.text.isEmpty ||
        stokController.text.isEmpty ||
        selectedKategori.value.isEmpty) {
      Get.snackbar("Error", "Semua field wajib diisi");
      return;
    }

    try {
      isLoading(true);

      var response = await http.post(
        Uri.parse("$baseUrl/produk"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
        body: {
          "nama_produk": namaController.text,
          "harga": hargaController.text,
          "stok": stokController.text,
          "kategori_id": selectedKategori.value,
        },
      );

      print("RESPONSE TAMBAH: ${response.body}");

      var data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar("Success", "Produk berhasil ditambahkan");

        // reset form
        namaController.clear();
        hargaController.clear();
        stokController.clear();
        selectedKategori.value = "";

        getProduk();
      } else {
        Get.snackbar("Error", data['message'] ?? "Gagal tambah produk");
      }
    } catch (e) {
      print("ERROR TAMBAH: $e");
      Get.snackbar("Error", "Tidak bisa konek ke server");
    } finally {
      isLoading(false);
    }
  }
}
