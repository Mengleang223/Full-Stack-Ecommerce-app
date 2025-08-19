import 'package:dio/dio.dart';
import 'package:ecommerce_flutter/app/data/model/address_req.model.dart';
import 'package:ecommerce_flutter/app/data/provider/api_provider.dart';
import 'package:get/get.dart';

import '../../../../data/model/address.model.dart';

class AddressAddAddressController extends GetxController {
@override

  final _api = Get.find<APIprovider>();
  RxBool isLoading = false.obs;
  
  void saveAddress(AddressRequest address) async{
    try{

      final response = await _api.addAddress(address: address);
      if(response.statusCode == 200){
       Get.snackbar('Success','Address added successfully');
       Get.back(result: true);

      }
    }on DioException catch(e){
      Get.defaultDialog(
        title: 'Erorr',
        middleText: e.toString(),
        onConfirm: (){
          Get.back();
        }
      );
    }finally{
      isLoading.value = false;
    }
  }


}
