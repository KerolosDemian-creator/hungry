import 'package:flutter/material.dart';
import 'package:hungry/core/utils/assets.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.text,
    required this.containerColor,
    required this.textColor,
  });
  final String text;
  final Color containerColor;
  final Color textColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(text, style: Styles.styleInter16.copyWith(color: textColor)),
    );
  }
}
