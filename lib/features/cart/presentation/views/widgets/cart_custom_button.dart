import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';

class CartCustomButton extends StatelessWidget {
  const CartCustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 154.w,
      height: 43.h,
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(child: Text('Remove', style: Styles.styleInter18)),
    );
  }
}
