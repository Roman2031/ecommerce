import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:openfashion/components/custom_text.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.icon,
    required this.text,
    this.hinttext = "",
  });
  final String icon, text, hinttext;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            CustomText(text: text, color: Colors.black54),

            Gap(10),
            CustomText(text: hinttext.toUpperCase(), color: Colors.black38),
            GestureDetector(onTap: () {}, child: SvgPicture.asset(icon)),
          ],
        ),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Color(0xffF9F9F9),
      ),
    );
  }
}
