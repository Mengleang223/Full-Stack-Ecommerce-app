import 'package:get/get.dart';


import '../modules/Addressess/add_address/bindings/address_add_address_binding.dart';
import '../modules/Addressess/add_address/views/address_add_address_view.dart';
import '../modules/Addressess/address/bindings/address_address_binding.dart';
import '../modules/Addressess/address/views/address_address_view.dart';
import '../modules/Addressess/edit_address/bindings/address_edit_address_binding.dart';
import '../modules/Addressess/edit_address/views/address_edit_address_view.dart';


import '../modules/cart/bindings/cart_binding.dart';
import '../modules/cart/views/cart_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/product/bindings/product_binding.dart';
import '../modules/product/views/product_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/search-product/bindings/search_product_binding.dart';
import '../modules/search-product/views/search_product_view.dart';
import '../modules/signIn/views/sign_in_view.dart';
import '../modules/signUp/views/sign_up_view.dart';
import '../view/auth_wrapper.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  // static const INITIAL = Routes.HOME;
  static const INITIAL = '/authWrapper';

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_IN,
      page: () => SignInView(),
    ),
    //AuthWrapper
    GetPage(
      name: "/authWrapper",
      page: () => AuthWrapper(),
      // binding: SignInBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => SignUpView(),
    ),
    GetPage(
      name: _Paths.PRODUCT,
      page: () => const ProductView(),
      binding: ProductBinding(),
    ),

    GetPage(
      name: _Paths.CART,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH_PRODUCT,
      page: () => const SearchProductView(),
      binding: SearchProductBinding(),
    ),


    GetPage(
      name: _Paths.ADDRESS_ADDRESS,
      page: () => const AddressView(),
      binding: AddressBinding(),
    ),
    GetPage(
      name: _Paths.ADDRESS_ADD_ADDRESS,
      page: () => const  AddressesAddAddressView(),
      binding: AddressAddAddressBinding(),
    ),
    GetPage(
      name: _Paths.ADDRESS_EDIT_ADDRESS,
      page: () => const AddressEditAddressView(),
      binding: AddressEditAddressBinding(),
    ),


  ];
}

