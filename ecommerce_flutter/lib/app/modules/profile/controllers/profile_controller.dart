import 'package:ecommerce_flutter/app/routes/app_pages.dart';
import 'package:ecommerce_flutter/app/services/Storage_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../data/provider/api_provider.dart';

class ProfileController extends GetxController {
  final _api = Get.find<APIprovider>();

  void logout() async {
    try {
      final response = await _api.logout();
      if (response == 200) {
        Get.offAllNamed(Routes.SIGN_IN);
        await StorageService.delete(key: 'token');
      }
      throw Exception('Failed to logout: ${response.data['message']}');
    } on Exception catch (e) {
      Get.defaultDialog(
        title: 'Error',
        middleText: 'Failed to logout: $e',
        confirm: CupertinoButton(
          child: Text("OK"),
          onPressed: () {
            Get.back();
          },
        ),
      );
    }
  }
}
