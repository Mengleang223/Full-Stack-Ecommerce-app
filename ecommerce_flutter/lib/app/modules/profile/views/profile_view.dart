import 'package:ecommerce_flutter/app/routes/app_pages.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/profile_controller.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProfileView'),
          centerTitle: true,
          actions: [
            IconButton(onPressed: (){
              controller.logout();
            }, icon: Icon(Icons.logout))
          ],
          ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(radius: 50),
          Text("Guest User"),
          SizedBox(height: 20),
          ListTile(
            onTap: () {
              Get.toNamed('/addresses');
            },
            title: Text("Address"),
            subtitle: Text("Not sent"),
            trailing: Icon(Icons.arrow_forward_ios),
          ),
        ],
      ),
    );
  }
}
