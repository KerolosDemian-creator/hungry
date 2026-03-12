import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_states.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_custom_button.dart';
import 'package:hungry/features/cart/presentation/views/widgets/plus_and_minus_button.dart';

class CartProductItemRightSide extends StatelessWidget {
  CartProductItemRightSide({super.key});
  int orderCount = 1;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartStates>(
      builder: (context, state) {
        if (state is CartUpdatedState) {
          orderCount = state.number;
        }
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              spacing: 30.w,
              children: [
                PlusAndMinusButton(
                  containerIcon: Icons.add,
                  ontap: () {
                    context.read<CartCubit>().cartIncrement(orderCount);
                  },
                ),
                Text(
                  '$orderCount',
                  style: Styles.styleInter18.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                PlusAndMinusButton(
                  containerIcon: Icons.remove,
                  ontap: () {
                    context.read<CartCubit>().cartDecrement(orderCount);
                  },
                ),
              ],
            ),
            SizedBox(height: 40.h),
            CartCustomButton(),
          ],
        );
      },
    );
  }
}
