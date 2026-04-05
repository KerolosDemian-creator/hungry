import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';

class CartCustomButton extends StatelessWidget {
  const CartCustomButton({super.key, required this.ontap});
  final VoidCallback ontap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        width: 154.w,
        height: 43.h,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(child: Text('Remove', style: Styles.styleInter18)),
      ),
    );
  }
}
