import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({super.key, required this.buttonText});
  final String buttonText;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          buttonText,
          style: Styles.styleInter18.copyWith(color: kPrimaryColor),
        ),
      ),
    );
  }
}
