import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';

import 'package:openfashion/components/app_color.dart';
import 'package:openfashion/components/custom_appbar.dart';
import 'package:openfashion/components/custom_text.dart';
import 'package:openfashion/models/cover_model.dart';
import 'package:openfashion/models/product_model.dart';
import 'package:openfashion/screens/checkout.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(isblackk: true),
      backgroundColor: AppColor.primary,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 50,
            bottom: 450,
            right: 50,

            child: Image.asset('assets/logo/10.png'),
          ),
          Positioned(
            top: 55,
            left: 100,
            bottom: 0,
            right: 100,

            child: Column(
              children: [
                Image.asset('assets/text/October.png'),
                Gap(20),
                Image.asset('assets/text/Collection.png'),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Gap(150),
                  Positioned(
                    top: 55,
                    left: 10,
                    bottom: 0,
                    right: 10,

                    child: Image.asset('assets/product/image 20.png'),
                  ),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(vertical: 10),
                    itemCount: ProductModel.product.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.50,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 0,
                    ),
                    itemBuilder: (context, index) {
                      final item = ProductModel.product[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckOut(
                                image: item.image,
                                name: item.name,
                                des: item.description,
                                price: item.price,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(item.image),
                            Gap(10),
                            CustomText(text: item.name),
                            Gap(3),
                            CustomText(
                              text: item.description,
                              size: 14,
                              color: Colors.grey,
                            ),
                            Gap(3),
                            CustomText(
                              text: '\$${item.price}',
                              color: Colors.red.shade300,
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  Image.asset('assets/text/Titile.png'),
                  Gap(30),
                  SizedBox(
                    height: 450,
                    child: ListView.builder(
                      itemCount: CoverModel.cover.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final item = CoverModel.cover[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                item.image,
                                height: 300,
                                fit: BoxFit.contain,
                              ),
                              Gap(15),
                              CustomText(
                                text: item.name.toUpperCase(),
                                size: 19,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Icon(Ionicons.logo_twitter, color: Colors.white),
                      Gap(15),
                      Icon(Ionicons.logo_instagram, color: Colors.white),
                      Gap(15),

                      Icon(Ionicons.logo_facebook, color: Colors.white),
                    ],
                  ),
                  Gap(20),
                  SvgPicture.asset('assets/icons/8.svg', width: 170),
                  Gap(20),

                  CustomText(
                    text:
                        'support@openui.design \n         +60 825 876         \n 08:00 - 22:00 - Everyday',
                    max: 3,
                    height: 2,
                  ),

                  Gap(20),
                  SvgPicture.asset('assets/icons/8.svg', width: 170),
                  Gap(20),
                  CustomText(text: 'About           Contact           Blog'),
                  Gap(55),
                  CustomText(text: 'Copyright© OpenUI All Rights Reserved.'),
                  Gap(20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
