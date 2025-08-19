import 'package:get/get.dart';

import '../controllers/address_add_address_controller.dart';

class AddressAddAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressAddAddressController>(
      () => AddressAddAddressController(),
    );
  }
}
