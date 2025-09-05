import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:openfashion/components/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key, this.icon='', required this.text, required this.onTap,  this.color=Colors.black,  this.colortext=Colors.white,

  });
  final String icon;
  final String text;
  final Color color;
  final Color colortext;

  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap ,
      child: Container(

        height: 60,

        color: color,

        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(icon),
            Gap(20),
            Center(child: CustomText(text: text.toUpperCase(),color:colortext ,))
      
          ],
          
        ),
      ),
    );
  }
}