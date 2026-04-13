import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_canteen/app/modules/profile/controllers/profile_controller.dart';
import 'package:app_canteen/app/modules/auth/controllers/auth_controller.dart';

class ProfileView extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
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
          constraints: BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                // foto / icon
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.orange.shade100,
                  child: Icon(Icons.person, size: 40, color: Colors.orange),
                ),

                SizedBox(height: 20),

                // nama
                Obx(() => Text(
                      controller.name.value,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )),

                SizedBox(height: 10),

                // email
                Obx(() => Text(
                      controller.email.value,
                      style: TextStyle(color: Colors.grey),
                    )),

                SizedBox(height: 30),

                // informasi user
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Informasi User"),
                      SizedBox(height: 10),
                      Obx(() => Text("Nama: ${controller.name.value}")),
                      Obx(() => Text("Email: ${controller.email.value}")),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // logout button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.find<AuthController>().logout();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    child: Text("Logout"),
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
