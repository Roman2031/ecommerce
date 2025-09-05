import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:openfashion/components/custom_appbar.dart';
import 'package:openfashion/components/custom_botton.dart';
import 'package:openfashion/components/custom_text.dart';
import 'package:openfashion/screens/final_checkout.dart';
import 'package:openfashion/screens/payment_method.dart';
import 'package:openfashion/screens/shipping_adress.dart';

import '../components/custom_container.dart';

class PlaceOrdar extends StatefulWidget {
  const PlaceOrdar({
    super.key,
    required this.image,
    required this.name,
    required this.des,
    required this.qty,
    required this.price,
    required this.total,
  });
  final String image, name, des;
  final int qty, price, total;

  @override
  State<PlaceOrdar> createState() => _PlaceOrdarState();
}

class _PlaceOrdarState extends State<PlaceOrdar> {
  dynamic _saveaddress;
  dynamic _savecard;

  void _openaddress() async {
    final addressdata = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ShippingAdress()),
    );
    if (addressdata != null) {
      setState(() {
        _saveaddress = addressdata;
      });
    }
  }

  void _opencard() async {
    final carddata = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PaymentMethod()),
    );
    if (carddata != null) {
      setState(() {
        _savecard = carddata;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(isblackk: false),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: CustomText(
                        text: 'Checkout'.toUpperCase(),
                        size: 18,
                        color: Colors.black,
                      ),
                    ),
                    Gap(8),
                    Center(
                      child: SvgPicture.asset('assets/icons/8.svg', width: 120),
                    ),
                    Gap(20),
                    CustomText(
                      text: 'Shipping adress'.toUpperCase(),
                      color: Colors.black38,
                    ),

                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: _saveaddress != null
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text:
                                          '${_saveaddress['first'] + _saveaddress['last']}'
                                              .toUpperCase(),

                                      color: Colors.black,
                                      size: 18,
                                    ),
                                    Gap(10),
                                    CustomText(
                                      text: _saveaddress['address'],
                                      size: 14,
                                      color: Colors.black38,
                                    ),
                                    Gap(10),
                                    CustomText(
                                      text: _saveaddress['city'],
                                      size: 14,
                                      color: Colors.black38,
                                    ),
                                    Gap(10),
                                    CustomText(
                                      text: '(${_saveaddress['phone']})',
                                      size: 14,
                                      color: Colors.black38,
                                    ),
                                    Gap(10),
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.black54,
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'Please Inter User Name',

                                      color: Colors.black38,
                                      size: 14,
                                    ),
                                    Gap(10),
                                    CustomText(
                                      text: 'Please Inter Address',
                                      size: 14,
                                      color: Colors.black38,
                                    ),
                                    Gap(10),
                                    CustomText(
                                      text: 'Please Inter City',
                                      size: 14,
                                      color: Colors.black38,
                                    ),
                                    Gap(10),
                                    CustomText(
                                      text: 'Please Inter Phone',
                                      size: 14,
                                      color: Colors.black38,
                                    ),
                                    Gap(10),
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.black54,
                                ),
                              ],
                            ),
                    ),
                    Gap(15),
                    GestureDetector(
                      onTap: () {
                        _openaddress();
                      },
                      child: CustomContainer(
                        icon: 'assets/icons/Plus.svg',
                        text: 'Add shipping adress',
                      ),
                    ),
                    Gap(30),
                    CustomText(
                      text: 'Shipping Method'.toUpperCase(),
                      color: Colors.black38,
                    ),
                    Gap(15),
                    CustomContainer(
                      icon: 'assets/icons/Down.svg',
                      text: 'Pickup at store',
                      hinttext: 'free',
                    ),
                    Gap(30),
                    CustomText(
                      text: 'Payment method'.toUpperCase(),
                      color: Colors.black38,
                    ),
                    Gap(15),
                    GestureDetector(
                      onTap: () {
                        _opencard();
                      },
                      child: CustomContainer(
                        icon: 'assets/icons/Down.svg',
                        text: 'select payment method',
                      ),
                    ),
                    Gap(78),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(text: 'Total', color: Colors.black),
                        CustomText(
                          text: '\$${widget.total}',
                          color: Colors.red.shade300,
                        ),
                      ],
                    ),
                    Gap(20),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: 'Place order'.toUpperCase(),
                  icon: 'assets/icons/shopping bag.svg',
                  onTap: () {
                    print('clicked');
                    _saveaddress == null || _savecard == null
                        ? showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Error'),
                              content: Text(
                                  'Please add shipping address and payment method'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('OK'),
                                ),
                              ],
                            ),
                          )
                        :
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FinalCheckout(
                          username: _saveaddress['first'],
                          address: _saveaddress['address'],
                          city: _saveaddress['city'],
                          phone: _saveaddress['phone'],

                          desproduct: widget.des,
                          imageproduct: widget.image,
                          nameproduct: widget.name,
                          priceproduct: widget.price,
                          qtyproduct:widget.qty,
                          totalproduct:  widget.qty*widget.price, numbercarde: _savecard['number'],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
