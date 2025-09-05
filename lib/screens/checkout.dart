import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:openfashion/components/custom_appbar.dart';
import 'package:openfashion/components/custom_botton.dart';
import 'package:openfashion/components/custom_text.dart';
import 'package:openfashion/components/product_widget.dart';
import 'package:openfashion/screens/place_ordar.dart';

class CheckOut extends StatefulWidget {
  const CheckOut({
    super.key,
    required this.image,
    required this.name,
    required this.des,
    required this.price,
  });
  final String image;
  final String name;
  final String des;
  final int price;

  @override
  State<CheckOut> createState() => _CheckOutState();
}

class _CheckOutState extends State<CheckOut> {
  int selectqty = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(isblackk: false),
      body: Column(
        children: [
          // باقي المحتوى جوه بادنج
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Center(
                    child: CustomText(
                      text: 'Checkout'.toUpperCase(),
                      size: 18,
                      color: Colors.black,
                    ),
                  ),
                  Gap(8),
                  SvgPicture.asset('assets/icons/8.svg', width: 120),
                  Gap(20),
                  ProductWidget(
                    qty:selectqty ,
                    image: widget.image,
                    name: widget.name,
                    des: widget.des,
                    price: widget.price,
                    onchanged: (v) {
                      setState(() {
                        selectqty = v;
                      });
                    },
                  ),
                  Gap(10),
                  Divider(),
                  Gap(10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        SvgPicture.asset('assets/icons/Voucher.svg'),
                        Gap(10),
                        CustomText(text: 'Add promo code', color: Colors.black),
                      ],
                    ),
                  ),
                  Gap(10),
                  Divider(),
                  Gap(10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/icons/Door to Door Delivery.svg',
                        ),
                        Gap(10),
                        CustomText(text: 'Delivery', color: Colors.black),
                        Spacer(),
                        CustomText(text: 'Free', color: Colors.black45),
                      ],
                    ),
                  ),
                  Gap(10),
                  Divider(),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(text: 'Est. Total', color: Colors.black),
                      CustomText(
                        text: '\$${selectqty * widget.price}',
                        color: Colors.red.shade300,
                      ),
                    ],
                  ),
                  Gap(20),
                ],
              ),
            ),
          ),

          // الزرار في الآخر ياخد عرض الشاشة بالكامل
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: 'Checkout',
              icon: 'assets/icons/shopping bag.svg',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaceOrdar(
                      image: widget.image,
                      name: widget.name,
                      des: widget.des,
                      price: widget.price,
                      qty: selectqty,
                      total: selectqty * widget.price,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
