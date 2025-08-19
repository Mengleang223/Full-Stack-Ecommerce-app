import 'package:dio/dio.dart';
import 'package:ecommerce_flutter/app/data/provider/api_provider.dart';
import 'package:get/get.dart';

import '../../../data/model/prouct.model.dart';

class ProductController extends GetxController {

  final _api = Get.find<APIprovider>();
  Rx<Product> product = Product().obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    getProducts();
  }

  void getProducts() async {
    try{
      isLoading(true);
      final response = await _api.getProducts();
      if(response.statusCode !=200){
        throw Exception('Failed to load products');
      }
      final data = response.data;
      product.value = Product.fromJson(data);




    }on Exception catch(e){
      Get.snackbar('Error', e.toString());
    }
    finally{
      isLoading(false);
    }
  }


}
