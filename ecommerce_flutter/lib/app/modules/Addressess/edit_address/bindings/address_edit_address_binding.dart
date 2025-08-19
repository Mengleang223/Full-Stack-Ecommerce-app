import 'package:get/get.dart';

import '../controllers/address_edit_address_controller.dart';

class AddressEditAddressBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddressEditAddressController>(
      () => AddressEditAddressController(),
    );
  }
}
