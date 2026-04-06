import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileActionButton extends StatelessWidget {
  const ProfileActionButton({
    super.key,
    required this.textButton,
    required this.icon,
    required this.containerColor,
    required this.borderColor,
  });
  final Text textButton;
  final Icon icon;
  final Color containerColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: containerColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          textButton,
          SizedBox(width: 8.w),
          icon,
        ],
      ),
    );
  }
}
