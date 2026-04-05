import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';

import 'package:hungry/features/cart/presentation/views/widgets/cart_custom_button.dart';
import 'package:hungry/features/cart/presentation/views/widgets/plus_and_minus_button.dart';

class CartProductItemRightSide extends StatelessWidget {
  const CartProductItemRightSide({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          spacing: 30.w,
          children: [
            PlusAndMinusButton(
              containerIcon: Icons.add,
              ontap: () {
                context.read<CartCubit>().increaseQuantity(id);
              },
            ),
            Text(
              context
                  .watch<CartCubit>()
                  .cartList
                  .firstWhere((item) => item.id == id)
                  .quantity
                  .toString(),
              style: Styles.styleInter18.copyWith(
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            PlusAndMinusButton(
              containerIcon: Icons.remove,
              ontap: () {
                context.read<CartCubit>().decreaseQuantity(id);
              },
            ),
          ],
        ),
        SizedBox(height: 40.h),
        CartCustomButton(
          ontap: () {
            context.read<CartCubit>().removeItemFromCartList(id);
          },
        ),
      ],
    );
  }
}
