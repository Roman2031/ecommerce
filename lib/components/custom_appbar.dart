import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:openfashion/components/app_color.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({Key? key, required this.isblackk}) : super(key: key);
  final bool isblackk;
  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    bool isblack = isblackk;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: AppBar(
        forceMaterialTransparency: true,
        title: Image.asset(
          isblack ? 'assets/logo/Logo.png' : 'assets/logo/Logo1.png',
          height: 32,
          width: 78,
        ),
        centerTitle: true,
        backgroundColor: isblack ? AppColor.primary : Colors.white,
        leading: SvgPicture.asset(
          'assets/icons/Menu.svg',
          color: isblack ? Colors.white : AppColor.primary,
          width: 24,
          height: 24,
        ),
        leadingWidth: 24,
        actions: [
          SvgPicture.asset(
            'assets/icons/Search (1).svg',
            color: isblack ? Colors.white : AppColor.primary,
          ),
          Gap(12),
          SvgPicture.asset(
            'assets/icons/shopping bag.svg',
            color: isblack ? Colors.white : AppColor.primary,
          ),
        ],
      ),
    );
  }
}
