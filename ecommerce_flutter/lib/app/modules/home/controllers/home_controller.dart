import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../routes/app_pages.dart';
import '../../cart/bindings/cart_binding.dart';
import '../../cart/views/cart_view.dart';
import '../../product/bindings/product_binding.dart';
import '../../product/views/product_view.dart';
import '../../profile/bindings/profile_binding.dart';
import '../../profile/views/profile_view.dart';
import '../../search-product/bindings/search_product_binding.dart';
import '../../search-product/views/search_product_view.dart';

class HomeController extends GetxController {

  var curentIndex = 0.obs;
  final page = <String>[
    Routes.HOME,
    Routes.SEARCH_PRODUCT,
    Routes.CART,
    Routes.PROFILE
  ];

  void changePage(int index){
    if(curentIndex.value == index){return;}
    curentIndex.value = index;
    Get.toNamed(page[index],id: 1);
  }

  Route? onGenerateRoute(RouteSettings settings) {
    if(settings.name == Routes.PRODUCT){
      return GetPageRoute(
        settings : settings,
        page: () => ProductView(),
        binding: ProductBinding(),
      );
    }

    if(settings.name== Routes.SEARCH_PRODUCT){
      return GetPageRoute(
        settings: settings,
        page: () => SearchProductView(),
        binding: SearchProductBinding(),
        fullscreenDialog: true,
      );
    }
    if(settings.name == Routes.CART){
      return GetPageRoute(
        settings: settings,
        page: () => CartView(),
        binding: CartBinding(),
      );
    }
    if(settings.name == Routes.PROFILE){
      return GetPageRoute(
        settings: settings,
        page: () => ProfileView(),
        binding: ProfileBinding(),
      );
    }
    return null;
  }
}
