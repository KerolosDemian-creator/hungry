import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/constants.dart';

class CustomHomeAppbar extends StatelessWidget {
  const CustomHomeAppbar({super.key, required this.profileImage});
  final String profileImage;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ClipRRect(
          child: SizedBox(
            width: 216,
            child: SvgPicture.asset(
              'assets/splash_assets/Hungry_.svg',
              color: kPrimaryColor,
            ),
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(profileImage),
        ),
      ],
    );
  }
}
