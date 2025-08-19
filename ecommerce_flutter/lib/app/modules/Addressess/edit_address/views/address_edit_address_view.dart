import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/address_edit_address_controller.dart';

class AddressEditAddressView extends GetView<AddressEditAddressController> {
  const AddressEditAddressView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddressEditAddressView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AddressEditAddressView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
