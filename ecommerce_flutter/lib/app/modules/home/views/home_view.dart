import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: Navigator(
        key: Get.nestedKey(1),
        initialRoute: '/product',
        onGenerateRoute: controller.onGenerateRoute,

      ),
      bottomNavigationBar: Obx((){
        return BottomNavigationBar(
            currentIndex: controller.curentIndex.value,
            onTap: controller.changePage ,

            type: BottomNavigationBarType.fixed,
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
              BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
            ]
        );
      })
    );
  }
}
