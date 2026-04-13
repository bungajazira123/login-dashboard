import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/routes/app_pages.dart';

class PesananController extends GetxController {
  var pesananList = <Map<String, dynamic>>[].obs; // keranjang belanja
  var pesananSelesai =
      <Map<String, dynamic>>[].obs; // pesanan yang sudah checkout

  @override
  void onInit() {
    super.onInit();
    print("PesananController INIT"); // debug
  }

  void tambahPesanan(Map<String, dynamic> produk) {
    // cek apakah produk sudah ada di pesanan
    var existingIndex = pesananList.indexWhere(
      (item) => item['nama_produk'] == produk['nama_produk'],
    );

    if (existingIndex != -1) {
      // tambah jumlah
      pesananList[existingIndex]['jumlah'] += 1;
      pesananList[existingIndex]['total'] = pesananList[existingIndex]
              ['harga'] *
          pesananList[existingIndex]['jumlah'];
      pesananList.refresh();
    } else {
      pesananList.add({
        "nama_produk": produk['nama_produk'],
        "harga": produk['harga'],
        "jumlah": 1,
        "total": produk['harga'],
        "status": "pending",
      });
    }

    print("ISI PESANAN: $pesananList"); // debug
  }

  void kurangiJumlah(int index) {
    if (pesananList[index]['jumlah'] > 1) {
      pesananList[index]['jumlah'] -= 1;
      pesananList[index]['total'] =
          pesananList[index]['harga'] * pesananList[index]['jumlah'];
      pesananList.refresh();
    }
  }

  void tambahJumlah(int index) {
    pesananList[index]['jumlah'] += 1;
    pesananList[index]['total'] =
        pesananList[index]['harga'] * pesananList[index]['jumlah'];
    pesananList.refresh();
  }

  void hapusPesanan(int index) {
    pesananList.removeAt(index);
  }

  int get totalSemua {
    return pesananList.fold(0, (sum, item) => sum + (item['total'] as int));
  }

  void clearPesanan() {
    pesananList.clear();
  }

  void placeOrder({
    required String alamat,
    required String paymentMethod,
  }) {
    if (pesananList.isEmpty) {
      Get.snackbar(
        "Pesanan kosong",
        "Tambahkan produk sebelum checkout",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch}';

    for (var item in pesananList) {
      item['status'] = 'selesai';
      item['alamat'] = alamat;
      item['payment_method'] = paymentMethod;
      pesananSelesai.add(item);
    }

    print("PESANAN SELESAI: $pesananSelesai");

    pesananList.clear();

    Get.offAllNamed(Routes.ORDER_SUCCESS, arguments: {
      'orderId': orderId,
    });
  }
}
