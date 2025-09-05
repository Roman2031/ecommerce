import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:openfashion/components/custom_text.dart';

class ProductWidget extends StatefulWidget {
  final String image;
  final String name;
  final String des;
  final int price;
  final int qty;
  final Function(int) onchanged;

  const ProductWidget({
    super.key,
    required this.image,
    required this.name,
    required this.des,
    required this.price, required this.onchanged, required this.qty,
  });

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {

  late int number ;
  @override
  void initState() {
 number=1;
 number=widget.qty;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 145,

      child: Row(
        children: [
          Image.asset(widget.image),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10),
                  CustomText(
                    text: widget.name.toUpperCase(),
                    color: Colors.black,
                  ),
                  Gap(10),
                  CustomText(text: widget.des, size: 14, color: Colors.grey),
                  Gap(10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (number > 1) {
                              number--;
                             widget.onchanged(number);
                            }

                          });
                        },
                        child: Container(
                          child: SvgPicture.asset('assets/icons/minas.svg'),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black26),
                            shape: BoxShape.circle,
                          ),
                          padding: EdgeInsets.all(4),
                        ),
                      ),
                      Gap(10),
                      Text(number.toString()),
                      Gap(10),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            number++;
                            widget.onchanged(number);

                          });
                        },
                        child: Container(
                          padding: EdgeInsets.all(4),
                          child: SvgPicture.asset('assets/icons/Plus.svg'),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black26),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  CustomText(
                    text: '\$${widget.price}',
                    color: Colors.red.shade300,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
