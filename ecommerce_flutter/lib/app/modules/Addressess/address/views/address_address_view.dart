
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../controllers/address_address_controller.dart';



class AddressView extends GetView<AddressController> {
  const AddressView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text('Address'), centerTitle: true,actions: [IconButton(
          onPressed: (){
            Get.toNamed(Routes.ADDRESS_ADD_ADDRESS);
          },
          icon: Icon(Icons.add))],),
      body: Obx(
            () =>
        controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
            : controller.addresses.isEmpty
            ? Center(child: Text('No address found'))
            : ListView.builder(
          itemCount: controller.addresses.length,
          itemBuilder: (context, index) {
            final address = controller.addresses[index];
            return ListTile(
              title: Text(address.line1 ?? ''),
              subtitle: Text('${address.city},${address.state}'),
              trailing: IconButton(
                icon: Icon(Icons.edit),
                onPressed: () {
                  Get.toNamed('/edit-addresses', arguments: address);
                },
              ),

            );
          },
        ),
      ),
    );
  }
}
