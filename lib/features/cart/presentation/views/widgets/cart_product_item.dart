import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_product_item_left_side.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_product_item_right_side.dart';

class CartProductItem extends StatelessWidget {
  const CartProductItem({
    super.key,
    required this.id,
    required this.image,
    required this.name,
  });
  final int id;
  final String image;
  final String name;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      height: 185.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            spreadRadius: 1,
            offset: Offset(1, 2),
            color: Colors.grey.shade300,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CartProductItemLeftSide(image: image, name: name),
          Expanded(child: CartProductItemRightSide(id: id)),
        ],
      ),
    );
  }
}
