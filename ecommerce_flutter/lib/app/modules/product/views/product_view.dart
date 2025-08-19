import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../controllers/product_controller.dart';
import '../widgets/feature_product_reusable.dart';

class ProductView extends GetView<ProductController> {
  const ProductView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProductView'), centerTitle: true),
      body: Obx(
        () =>
            controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      FeatureProductUsable(controller: controller),
                      Expanded(
                        flex: 2,
                        child: RefreshIndicator(
                          onRefresh: () async {
                            controller.getProducts();
                          },

                          child: ListView.builder(
                            itemCount:
                                controller
                                    .product
                                    .value
                                    .groupedProducts
                                    ?.length ??
                                0,
                            itemBuilder: (context, index) {
                              final category =
                                  controller
                                      .product
                                      .value
                                      .groupedProducts![index];
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        category.categoryName ?? 'No Name',
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Spacer(),
                                      TextButton(
                                        onPressed: () {},
                                        child: Text("See All"),
                                      ),
                                    ],
                                  ),


                                  SizedBox(height: 10),
                                  SizedBox(
                                    height: 200,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemCount: category.products?.length ?? 0,
                                      itemBuilder: (context, index) {
                                        return Card(
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Expanded(
                                                  child: Image.network(
                                                    category
                                                        .products![index]
                                                        .image!,
                                                    height: 150,
                                                    //
                                                    // width: 150,
                                                    // height: 150,
                                                  ),
                                                ),
                                                Text(
                                                  category
                                                          .products?[index]
                                                          .name ??
                                                      "",
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "\$${category.products?[index].price ?? 0}"
                                                      "",
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.green,
                                                      ),
                                                    ),

                                                    IconButton(
                                                      onPressed: () {
                                                        Get.toNamed(
                                                          Routes.CART,
                                                        );
                                                      },
                                                      icon: Icon(
                                                        Icons.add_shopping_cart,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
      ),
    );
  }
}
