import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:app_canteen/app/modules/kategori/controllers/kategori_controller.dart';
import 'package:app_canteen/app/modules/auth/controllers/auth_controller.dart';
import 'package:app_canteen/app/modules/pesanan/controllers/pesanan_controller.dart';
import 'package:app_canteen/app/routes/app_pages.dart';
import 'package:app_canteen/app/widgets/animated_placeholder.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(KategoriController(), permanent: false);
    final kategoriC = Get.find<KategoriController>();

    return Scaffold(
      backgroundColor: Colors.grey[100],

      // app bar
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title: const Text("Canteen App"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Get.find<AuthController>().logout();
            },
          )
        ],
      ),

      // body
      body: Obx(() {
        if (kategoriC.isLoading.value) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text("Loading data..."),
              ],
            ),
          );
        }

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(32),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Selamat datang, ${controller.username.value}!",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    "Temukan menu favoritmu hari ini",
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Obx(() {
                            return TextField(
                              onChanged: (value) =>
                                  kategoriC.updateSearch(value),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.search),
                                hintText: "Cari makanan...",
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                  horizontal: 14,
                                ),
                                suffixIcon:
                                    kategoriC.searchQuery.value.isNotEmpty
                                        ? IconButton(
                                            icon: const Icon(Icons.clear),
                                            onPressed: () =>
                                                kategoriC.clearSearch(),
                                          )
                                        : null,
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          "Kategori",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 140,
                          child: Obx(() {
                            return ListView.separated(
                              padding: const EdgeInsets.only(bottom: 8),
                              scrollDirection: Axis.horizontal,
                              itemCount: kategoriC.kategoriList.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 10),
                              itemBuilder: (context, index) {
                                var k = kategoriC.kategoriList[index];
                                return kategoriItemApi(
                                  k['id'] ?? 0,
                                  k['nama_kategori'] ?? "-",
                                );
                              },
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Produk Populer",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Obx(() {
                          if (kategoriC.filteredProduk.isEmpty) {
                            return Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade100,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    "Produk tidak ada atau gagal dimuat",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Total produk: ${kategoriC.produkList.length}, Terpilih kategori: ${kategoriC.selectedKategoriId.value}",
                                  style: const TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            );
                          }
                          return SizedBox(
                            height: 220,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: kategoriC.filteredProduk.length,
                              itemBuilder: (context, i) {
                                var p = kategoriC.filteredProduk[i];

                                return Padding(
                                  padding: const EdgeInsets.only(right: 12),
                                  child: produkCardApi(
                                    p['nama_produk'] ?? "-",
                                    (p['harga'] ?? 0).toString(),
                                    p['foto'] ?? "",
                                  ),
                                );
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),

      // button  navbar
      bottomNavigationBar: Obx(() {
        final pesananC = Get.find<PesananController>();
        return BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            controller.changeTab(index);

            switch (index) {
              case 0:
                Get.offAllNamed(Routes.DASHBOARD);
                break;
              case 1:
                Get.toNamed(Routes.PRODUK);
                break;
              case 2:
                Get.toNamed(Routes.PESANAN);
                break;
              case 3:
                Get.toNamed(Routes.PROFILE);
                break;
            }
          },
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Beranda",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.fastfood),
              label: "Produk",
            ),
            BottomNavigationBarItem(
              icon: pesananC.pesananList.isNotEmpty
                  ? Badge(
                      label: Text(pesananC.pesananList.length.toString()),
                      child: const Icon(Icons.history),
                    )
                  : const Icon(Icons.history),
              label: "Pesanan",
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profil",
            ),
          ],
        );
      }),
    );
  }

  // kategori

  Widget kategoriItemApi(int id, String title) {
    final kategoriC = Get.find<KategoriController>();

    bool isActive = kategoriC.selectedKategoriId.value == id;

    return GestureDetector(
      onTap: () => kategoriC.pilihKategori(id),
      child: Container(
        width: 100,
        decoration: BoxDecoration(
         
          color: isActive
              ? Colors.orange.shade100 
              : Colors.orange.shade100, 
          borderRadius: BorderRadius.circular(18),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.fastfood,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // produk
  Widget produkCardApi(String title, String harga, String foto) {
    final kategoriC = Get.find<KategoriController>();

    return GestureDetector(
      onTap: () {
        // navigasi ke halaman produk
        Get.toNamed(Routes.PRODUK);
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              // navigasi ke halaman produk
              Get.toNamed(Routes.PRODUK);
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    kategoriC.getImage(foto),
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const SizedBox(
                        height: 100,
                        width: double.infinity,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => AnimatedPlaceholder(
                      height: 100,
                      width: double.infinity,
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(12)),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text("Rp $harga",
                          style: const TextStyle(color: Colors.orange)),
                      const SizedBox(height: 5),
                      Row(
                        children: const [
                          Icon(Icons.touch_app, size: 12, color: Colors.grey),
                          SizedBox(width: 2),
                          Text(
                            "Tap untuk pesan",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
