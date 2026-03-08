import 'package:flutter/material.dart';
import 'package:hungry/core/utils/assets.dart';

class CustomHelloUserText extends StatelessWidget {
  const CustomHelloUserText({super.key, required this.userName});
  final String userName;
  @override
  Widget build(BuildContext context) {
    return Text(
      'Hello, $userName',

      style: Styles.stylePoppins18.copyWith(color: const Color(0xff6A6A6A)),
    );
  }
}
