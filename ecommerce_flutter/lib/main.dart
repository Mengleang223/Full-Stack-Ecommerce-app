import 'package:ecommerce_flutter/app/bindings/auth_binging.dart';
import 'package:ecommerce_flutter/app/view/auth_wrapper.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'app/routes/app_pages.dart';

void main() {
  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL,
      initialBinding: AuthBinding(),
      getPages: AppPages.routes,
    ),
  );
}
