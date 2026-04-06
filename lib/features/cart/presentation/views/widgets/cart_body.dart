import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/core/utils/total_price_row.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_states.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_product_item.dart';
import 'package:hungry/features/check_out/presentation/views/check_out_view.dart';

class CartBody extends StatelessWidget {
  const CartBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartStates>(
      builder: (context, state) {
        final products = context.read<CartCubit>().cartList;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 20.h)),

              if (products.isEmpty)
                SliverFillRemaining(
                  child: Center(
                    child: Text(
                      'Your cart is empty',
                      style: Styles.styleInter18.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

              if (products.isNotEmpty) ...[
                SliverList.separated(
                  itemBuilder: (context, index) => CartProductItem(
                    id: products[index].id,
                    image: products[index].image,
                    name: products[index].name,
                  ),
                  separatorBuilder: (context, index) => SizedBox(height: 25.h),
                  itemCount: products.length,
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                SliverToBoxAdapter(
                  child: TotalPriceRow(
                    textButton: 'Checkout',
                    ontab: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CheckOutView()),
                      );
                    },
                    totalPrice: context.read<CartCubit>().totalPrice(),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
              ],
            ],
          ),
        );
      },
    );
  }
}
