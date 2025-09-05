import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:openfashion/components/custom_appbar.dart';
import 'package:openfashion/components/custom_botton.dart';

import '../components/custom_text.dart';
import '../components/product_widget.dart';

class FinalCheckout extends StatefulWidget {
  const FinalCheckout({
    super.key,
    required this.imageproduct,
    required this.nameproduct,
    required this.desproduct,
    required this.qtyproduct,
    required this.priceproduct,
    required this.totalproduct,
    required this.username,
    required this.address,
    required this.city,
    required this.phone,
    required this.numbercarde,
  });

  final String imageproduct,
      nameproduct,
      desproduct,
      username,
      address,
      city,
      numbercarde,
      phone;
  final int qtyproduct, priceproduct, totalproduct;

  @override
  State<FinalCheckout> createState() => _FinalCheckoutState();
}

class _FinalCheckoutState extends State<FinalCheckout> {
  late int selectqty;

  @override
  void initState() {
    super.initState();
    selectqty = widget.qtyproduct;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(isblackk: false),
      body: Column(
        children: [
          Padding(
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

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.username,

                          color: Colors.black38,
                          size: 14,
                        ),
                        Gap(10),
                        CustomText(
                          text: widget.address,
                          size: 14,
                          color: Colors.black38,
                        ),
                        Gap(10),
                        CustomText(
                          text: widget.city,
                          size: 14,
                          color: Colors.black38,
                        ),
                        Gap(10),
                        CustomText(
                          text: widget.phone,
                          size: 14,
                          color: Colors.black38,
                        ),
                        Gap(10),
                      ],
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.black54),
                  ],
                ),

                Gap(20),
                Divider(color: Colors.black26),
                Gap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset('assets/icons/MasterCard.svg'),
                    CustomText(
                      text: 'Master Card ending ',
                      color: Colors.black,
                    ),
                    CustomText(
                      text: '•••• ${widget.numbercarde.toString().length - 2}',
                      color: Colors.black,
                    ),
                    Icon(Icons.arrow_forward_ios, color: Colors.black54),
                  ],
                ),
                Gap(20),
                Divider(color: Colors.black26),
                Gap(10),
                ProductWidget(
                  image: widget.imageproduct,
                  name: widget.nameproduct,
                  des: widget.desproduct,
                  price: widget.priceproduct,
                  onchanged: (v) {
                    setState(() {
                      selectqty = v;
                    });
                  },
                  qty: widget.qtyproduct,
                ),
                Gap(130),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(text: 'Total', color: Colors.black),
                    CustomText(
                      text: '\$${selectqty * widget.priceproduct}',
                      color: Colors.red.shade300,
                    ),
                  ],
                ),
                Gap(19),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: 'Checkout'.toUpperCase(),
              icon: 'assets/icons/shopping bag.svg',
              onTap: () {
                showDialog(
                  barrierDismissible: false,

                  context: context,
                  builder: (context) {
                    return Dialog(
                      child: Container(
                        height: 450,
                        color: Colors.white,

                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Align(alignment: Alignment.topRight,
                                child: GestureDetector(onTap: () {
                                  Navigator.pop(context);
                                },
                                    child: Icon(Icons.close_rounded,)),

                              ),
                            ),
                            Gap(10),
                            CustomText(
                              text: 'Payment success'.toUpperCase(),
                              color: Colors.black,
                              size: 18,
                            ),
                            Gap(30),
                            SvgPicture.asset('assets/dialog/Vector.svg'),

                            Gap(35),

                            CustomText(
                              text: 'Your payment was success',
                              color: Colors.black,
                              size: 18,
                            ),
                            Gap(10),
                            CustomText(
                              text: 'Payment ID  15263541',
                              color: Colors.black,
                              size: 15,
                            ),
                            Gap(20),
                            SvgPicture.asset('assets/icons/8.svg'),
                            Gap(20),
                            CustomText(
                              text: 'Rate your purchase',
                              color: Colors.black,
                              size: 18,
                            ),
                            Gap(10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/dialog/Disappointed.svg',
                                ),
                                Gap(15),
                                SvgPicture.asset('assets/dialog/Happy.svg'),
                                Gap(15),
                                SvgPicture.asset('assets/dialog/In Love.svg'),
                              ],
                            ),
                            Gap(28),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: CustomButton(
                                      text: 'Submit',
                                      onTap: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                  Gap(10),
                                  Expanded(
                           child: CustomButton(
                                      text: 'Cancel'.toUpperCase(),color: Colors.white,
                                      colortext: Colors.black,

                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
