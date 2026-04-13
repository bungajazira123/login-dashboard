import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/modules/kategori/controllers/kategori_controller.dart';
import 'package:app_canteen/app/widgets/animated_placeholder.dart';

class KategoriView extends GetView<KategoriController> {
  const KategoriView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kategori Produk"),
        backgroundColor: Colors.orange,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Row(
              children: [
                // kategori 
                Container(
                  width: 110,
                  color: Colors.grey[200],
                  child: ListView.builder(
                    itemCount: controller.kategoriList.length,
                    itemBuilder: (context, i) {
                      var k = controller.kategoriList[i];

                      return Obx(() {
                        bool aktif =
                            controller.selectedKategoriId.value == k['id'];

                        return InkWell(
                          onTap: () {
                            controller.pilihKategori(k['id']); 
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            color: aktif ? Colors.white : Colors.grey[200],
                            child: Text(
                              k['nama_kategori'],
                              style: TextStyle(
                                fontWeight:
                                    aktif ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      });
                    },
                  ),
                ),

                // produk
                Expanded(
                  child: Obx(() {
                    return GridView.builder(
                      padding: const EdgeInsets.all(10),
                      itemCount: controller.filteredProduk.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 0.75,
                      ),
                      itemBuilder: (context, i) {
                        var p = controller.filteredProduk[i];

                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12),
                                ),
                                child: AnimatedPlaceholder(
                                  height: 110,
                                  width: double.infinity,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12),
                                  ),
                                ),
                              ),

                              // detail
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p['nama_produk'],
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Rp ${p['harga']}",
                                      style: const TextStyle(
                                        color: Colors.orange,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    );
                  }),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
