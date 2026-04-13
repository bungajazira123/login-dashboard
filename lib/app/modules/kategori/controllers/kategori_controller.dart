import 'dart:convert';
import 'package:flutter/foundation.dart'
show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class KategoriController extends GetxController {
  final box = GetStorage();

  var isLoading = false.obs;

  var kategoriList = <Map<String, dynamic>>[].obs;
  var produkList = <Map<String, dynamic>>[].obs;
  var searchQuery = "".obs;

  var selectedKategoriId = 0.obs;

  final String baseUrl = "http://127.0.0.1:8000/api";
  final String baseImageUrl = kIsWeb
      ? "http://127.0.0.1:8000"
      : defaultTargetPlatform == TargetPlatform.android
          ? "http://10.0.2.2:8000"
          : "http://127.0.0.1:8000";

  String? get token => box.read("token");

  @override
  void onInit() {
    super.onInit();

    print(" KategoriController.onInit() called");
    print(" Token from storage: $token");
    print(" Initial kategoriList: ${kategoriList.length} items");
    print(" Initial produkList: ${produkList.length} items");

    if (token == null || token!.isEmpty) {
      print("TOKEN NOT FOUND or EMPTY - Skipping data fetch");
      return;
    }

    print("TOKEN FOUND - Starting data fetch");
    fetchData();
  }

  void fetchData() async {
    isLoading.value = true;

    try {
      await getKategori();
      await getProduk();
    } catch (e) {
      print("ERROR FETCH DATA: $e");
    } finally {
      isLoading.value = false;
    }
  }

  int? _parseKategoriId(dynamic id) {
    if (id == null) return null;
    if (id is int) return id;
    if (id is double) return id.toInt();
    if (id is String) return int.tryParse(id);
    if (id is Map && id.containsKey('id')) return _parseKategoriId(id['id']);
    return null;
  }

  // ================= KATEGORI =================
  Future<void> getKategori() async {
    try {
      print("Fetching kategori from: $baseUrl/kategori");

      final res = await http.get(
        Uri.parse("$baseUrl/kategori"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ).timeout(const Duration(seconds: 10), onTimeout: () {
        throw Exception("Timeout: Kategori request took too long");
      });

      print("KATEGORI RESPONSE (${res.statusCode}): ${res.body}");

      if (res.statusCode != 200) {
        print("ERROR KATEGORI: Status ${res.statusCode}");
        kategoriList.value = [];
        return;
      }

      final data = jsonDecode(res.body);

      if (data is List) {
        kategoriList.value = List<Map<String, dynamic>>.from(data);
      } else if (data is Map && data.containsKey('data')) {
        var kategoriData = data['data'];
        if (kategoriData is List) {
          kategoriList.value = List<Map<String, dynamic>>.from(kategoriData);
        } else {
          kategoriList.value = [];
        }
      } else {
        kategoriList.value = [];
      }

      if (kategoriList.isNotEmpty) {
        selectedKategoriId.value =
            _parseKategoriId(kategoriList.first['id']) ?? 0;
      }

      print(
          "KATEGORI LOADED: ${kategoriList.length} items, selected: ${selectedKategoriId.value}");
      kategoriList.refresh();
    } catch (e) {
      print(" ERROR KATEGORI: $e");
      kategoriList.value = [];
    }
  }

  // produk
  Future<void> getProduk() async {
    try {
      print("Fetching produk from: $baseUrl/produk");

      final res = await http.get(
        Uri.parse("$baseUrl/produk"),
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      ).timeout(const Duration(seconds: 10), onTimeout: () {
        throw Exception("Timeout: Produk request took too long");
      });

      print("PRODUK RESPONSE (${res.statusCode}): ${res.body}");

      if (res.statusCode != 200) {
        print("ERROR PRODUK: Status ${res.statusCode}");
        produkList.value = [];
        return;
      }

      final data = jsonDecode(res.body);

      if (data is List) {
        produkList.value = List<Map<String, dynamic>>.from(data);
      } else if (data is Map && data.containsKey('data')) {
        var produkData = data['data'];
        if (produkData is List) {
          produkList.value = List<Map<String, dynamic>>.from(produkData);
        } else {
          produkList.value = [];
        }
      } else {
        produkList.value = [];
      }

      print("PRODUK LOADED: ${produkList.length} items");
      produkList.refresh();
    } catch (e) {
      print("ERROR PRODUK: $e");
      produkList.value = [];
    }
  }

  // filter produk berdasarkan kategori
  List<Map<String, dynamic>> get filteredProduk {
    var result = produkList.toList();

    // Filter berdasarkan kategori
    if (selectedKategoriId.value != 0) {
      result = result.where((p) {
        return _parseKategoriId(p['kategori_id']) == selectedKategoriId.value;
      }).toList();
    }

    // Filter berdasarkan search query
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      result = result.where((p) {
        final namaProduk = (p['nama_produk'] ?? "").toString().toLowerCase();
        final deskripsi = (p['deskripsi'] ?? "").toString().toLowerCase();
        return namaProduk.contains(query) || deskripsi.contains(query);
      }).toList();
    }

    return result;
  }

  // search produk
  void updateSearch(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchQuery.value = "";
  }

  // kategori
  void pilihKategori(dynamic id) {
    selectedKategoriId.value = _parseKategoriId(id) ?? 0;
  }

  // gambar produk
  String getImage(String foto) {
    if (foto.isEmpty) {
      return "https://via.placeholder.com/150";
    }
    if (foto.startsWith('http')) {
      return foto;
    }
    return "$baseImageUrl/storage/produk/$foto";
  }
}
