import 'package:get/get.dart';

import '../../../../data/model/address.model.dart';
import '../../../../data/provider/api_provider.dart';


class AddressController extends GetxController {
  final _api = Get.find<APIprovider>();
  RxList<Address> addresses = <Address>[].obs;

  RxBool isLoading = false.obs;


  Future<void> getAddresses() async {


    try {
      isLoading.value = true;

      final response = await _api.getAddresses();

      if (response.statusCode == 200) {
        addresses.value =
            (response.data as List).map((e) => Address.fromJson(e)).toList();
      }
      else{
        Get.snackbar('Error', 'Something went wrong');
      }
    } on Exception catch (e) {
      Get.defaultDialog(title: 'Error',middleText: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
  @override
  void onInit() {
    // TODO: implement onInit
    getAddresses();
    super.onInit();
  }
}
