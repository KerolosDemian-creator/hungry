import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/total_price_row.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_product_item.dart';
import 'package:hungry/features/check_out/presentation/views/check_out_view.dart';

class CartBody extends StatelessWidget {
  const CartBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 12.h),
            CartProductItem(),
            SizedBox(height: 25.h),
            CartProductItem(),
            SizedBox(height: 25.h),

            CartProductItem(),
            CartProductItem(),
            CartProductItem(),
            CartProductItem(),
            TotalPriceRow(
              textButton: 'Checkout',
              ontab: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CheckOutView()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
