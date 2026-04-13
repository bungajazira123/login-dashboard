import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/modules/produk/controllers/produk_controller.dart';
import 'package:app_canteen/app/modules/pesanan/controllers/pesanan_controller.dart';
import 'package:app_canteen/app/routes/app_pages.dart';
import 'package:app_canteen/app/widgets/animated_placeholder.dart';

class ProdukView extends GetView<ProdukController> {
  const ProdukView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.produkList.isEmpty) {
          return const Center(child: Text("Belum ada produk"));
        }

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: controller.produkList.length,
              itemBuilder: (context, i) {
                var p = controller.produkList[i];

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 4))
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(22),
                        ),
                        child: buildImage(
                          p['foto'],
                          width: 120,
                          height: 130,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 14,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p['nama_produk'] ?? "-",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "Rp ${p['harga'] ?? 0}",
                                style: const TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    final pesananC =
                                        Get.isRegistered<PesananController>()
                                            ? Get.find<PesananController>()
                                            : Get.put(PesananController());

                                    pesananC.tambahPesanan(p);

                                    Get.snackbar(
                                      "Berhasil!",
                                      "${p['nama_produk']} ditambahkan ke pesanan",
                                      backgroundColor: Colors.green,
                                      colorText: Colors.white,
                                      duration: const Duration(seconds: 2),
                                    );

                                    Get.toNamed(Routes.PESANAN);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.orange,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                  ),
                                  child: const Text("Pesan"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }

  // fungsi gambar
  Widget buildImage(dynamic foto, {double height = 130, double width = 120}) {
    if (foto == null || foto.toString().isEmpty) {
      return placeholderImage(height: height, width: width);
    }

    String fotoStr = foto.toString();
    if (fotoStr.startsWith('assets/')) {
      return Image.asset(
        fotoStr,
        height: height,
        width: width,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            placeholderImage(height: height, width: width),
      );
    }

    if (fotoStr.startsWith('http')) {
      return Image.network(
        fotoStr,
        height: height,
        width: width,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return SizedBox(
            height: height,
            width: width,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
        errorBuilder: (_, __, ___) =>
            placeholderImage(height: height, width: width),
      );
    }

    String baseUrl = kIsWeb
        ? "http://127.0.0.1:8000"
        : defaultTargetPlatform == TargetPlatform.android
            ? "http://10.0.2.2:8000"
            : "http://127.0.0.1:8000";
    String url = "$baseUrl/storage/produk/$fotoStr";

    return Image.network(
      url,
      height: height,
      width: width,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return SizedBox(
          height: height,
          width: width,
          child: const Center(child: CircularProgressIndicator()),
        );
      },
      errorBuilder: (_, __, ___) =>
          placeholderImage(height: height, width: width),
    );
  }

  // placholder gambar
  Widget placeholderImage(
      {double height = 130, double width = double.infinity}) {
    return AnimatedPlaceholder(
      height: height,
      width: width,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(18),
      ),
    );
  }
}
