import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:app_canteen/app/modules/auth/controllers/auth_controller.dart';

class DashboardView extends GetView<DashboardController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Get.find<AuthController>().logout();
            },
          )
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 400), // biar ga melebar
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Obx(() => Text(
                      "Halo, ${controller.username.value}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )),

                SizedBox(height: 20),

                // MENU GRID
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    children: [
                      menuCard(Icons.fastfood, "Produk"),
                      menuCard(Icons.shopping_cart, "Pesanan"),
                      menuCard(Icons.category, "Kategori"),
                      menuCard(Icons.person, "Profile"),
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

  Widget menuCard(IconData icon, String title) {
    return Material(
      color: Colors.orange.shade100,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          if (title == "Profile") {
            Get.toNamed('/profile'); // ✅ pindah halaman
          } else {
            Get.snackbar("Menu", "$title diklik");
          }
        },
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 35, color: Colors.orange),
              SizedBox(height: 8),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }
}
