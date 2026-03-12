import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';

class PlusAndMinusButton extends StatelessWidget {
  const PlusAndMinusButton({
    super.key,
    required this.containerIcon,
    required this.ontap,
  });
  final IconData containerIcon;
  final GestureTapCallback ontap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        width: 39.h,
        height: 43.w,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(containerIcon, color: Colors.white),
      ),
    );
  }
}
