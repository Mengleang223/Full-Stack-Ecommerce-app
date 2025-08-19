import 'package:ecommerce_flutter/app/data/provider/api_provider.dart';
import 'package:get/get.dart';

import 'package:get/get.dart';

import '../controller/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(APIprovider(), permanent: true);
    Get.put(AuthController(), permanent: true);

  }
}
