import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';
import 'package:hungry/features/check_out/presentation/views/widgets/order_summary_details.dart';
import 'package:hungry/core/utils/payment_container.dart';

class CheckOutBody extends StatelessWidget {
  const CheckOutBody({super.key});
  @override
  Widget build(BuildContext context) {
    final orderPrice = context.read<CartCubit>().totalPrice().toStringAsFixed(
      2,
    );
    final taxesPrice = (context.read<CartCubit>().totalPrice() * 0.08)
        .toStringAsFixed(2);
    final deliveryFees = (context.read<CartCubit>().totalPrice() * 0.15)
        .toStringAsFixed(2);
    final totalPrice =
        (context.read<CartCubit>().totalPrice() +
                double.parse(taxesPrice) +
                double.parse(deliveryFees))
            .toStringAsFixed(2);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15.h),
            Text(
              'Order summary',
              style: Styles.stylePoppins20.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  OrderSummaryDetails(
                    orderOptionTitle: 'Order',
                    orderPrice: '\$$orderPrice',
                    orderSummaryDetailsStyle: null,
                    orderPricesStyle: null,
                  ),
                  SizedBox(height: 10.h),

                  OrderSummaryDetails(
                    orderOptionTitle: 'Taxes',
                    orderPrice: '\$$taxesPrice',
                    orderSummaryDetailsStyle: null,
                    orderPricesStyle: null,
                  ),
                  SizedBox(height: 10.h),

                  OrderSummaryDetails(
                    orderOptionTitle: 'Delivery fees',
                    orderPrice: '\$$deliveryFees',
                    orderSummaryDetailsStyle: null,
                    orderPricesStyle: null,
                  ),
                  SizedBox(height: 10.h),

                  Divider(height: 1, thickness: .5),
                  SizedBox(height: 25.h),

                  OrderSummaryDetails(
                    orderOptionTitle: 'Total:',
                    orderPrice: '\$$totalPrice',
                    orderSummaryDetailsStyle: Styles.styleRoboto18.copyWith(
                      fontWeight: FontWeight.w600,
                      color: kBrownColor,
                    ),
                    orderPricesStyle: Styles.styleReemKufiInk18.copyWith(
                      fontWeight: FontWeight.w700,
                      color: kBrownColor,
                    ),
                  ),
                  SizedBox(height: 20.h),

                  OrderSummaryDetails(
                    orderOptionTitle: 'Estimated delivery time:',
                    orderPrice: '15 - 30 mins',
                    orderSummaryDetailsStyle: Styles.styleRoboto14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: kBrownColor,
                    ),
                    orderPricesStyle: Styles.styleRoboto14.copyWith(
                      fontWeight: FontWeight.w600,
                      color: kBrownColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25.h),

            Text(
              'Payment methods',
              style: Styles.stylePoppins20.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 25.h),
            PaymentContainer(
              leadingImage: Image.asset('assets/check_out_assets/dollar.png'),

              detailsColumn: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Cash on Delivery',
                    style: Styles.styleRoboto20.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              containerColor: kBrownColor,
              radioValue: 'Cash',
            ),
            SizedBox(height: 25.h),

            PaymentContainer(
              leadingImage: Image.asset(
                'assets/check_out_assets/visa_179457.png',
              ),

              detailsColumn: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Debit card',
                    style: Styles.styleRoboto14.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '3566 **** **** 0505',
                    style: Styles.styleRoboto14.copyWith(
                      fontWeight: FontWeight.w500,
                      color: kGreyColor,
                    ),
                  ),
                ],
              ),
              containerColor: const Color(0xFF0F34AD),
              radioValue: 'Visa',
            ),

            SizedBox(height: 15.h),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SvgPicture.asset('assets/check_out_assets/save_icon.svg'),
                  SizedBox(width: 5.w),
                  Text('Save card details for future payments'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
