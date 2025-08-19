import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../controllers/product_controller.dart';

class FeatureProductUsable extends StatelessWidget {
  FeatureProductUsable({super.key, required this.controller});

  final ProductController controller;
  final PageController pageController = PageController(viewportFraction: 0.8);
  final RxInt currentIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: Get.height * 0.2,
              autoPlay: true,
              padEnds: false,
              // scrollDirection: Axis.horizontal,
              viewportFraction: 1,
              onPageChanged: (index, reason) {
                currentIndex.value = index;
              },
            ),
            items:
                controller.product.value.featuredProducts!.map((i) {
                  print("Image URL: ${i.image}");
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white,
                          boxShadow: [],
                        ),

                        child: Row(
                          children: [
                            Text(
                              i.name ?? 'No Name',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Image.network(
                                i.image!,
                                fit: BoxFit.cover,
                                width: MediaQuery.of(context).size.width,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }).toList(),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSmoothIndicator(
                activeIndex: currentIndex.value,
                count:  controller.product.value.groupedProducts!.length,
                axisDirection: Axis.horizontal,
                effect:  WormEffect(
                    spacing:  8.0,
                    radius:  4.0,
                    dotWidth:  24.0,
                    dotHeight:  16.0,
                    paintStyle:  PaintingStyle.stroke,
                    strokeWidth:  1.5,
                    dotColor:  Colors.grey,
                    activeDotColor:  Colors.indigo
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
