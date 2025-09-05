import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.size = 16,
    this.Weight = FontWeight.w400,
    this.color = Colors.white,  this.height=1,  this.max=1,
  });
  final String text;
  final double size;
  final double height;
  final int max;

  final FontWeight Weight;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: max,
      overflow: TextOverflow. ellipsis,

      text,
      style: TextStyle(
        fontSize: size,
        fontWeight: Weight,
        fontFamily: 'TenorSans',
        color: color,
        height: height

      ),
    );
  }
}
