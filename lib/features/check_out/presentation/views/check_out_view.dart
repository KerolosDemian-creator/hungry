import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/action_button.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/core/utils/custom_app_bar/custom_app_bar.dart';
import 'package:hungry/core/utils/total_price_row.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';
import 'package:hungry/features/check_out/presentation/views/widgets/check_out_body.dart';

class CheckOutView extends StatelessWidget {
  const CheckOutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: CheckOutBody(),
      bottomNavigationBar: SafeArea(
        child: TotalPriceRow(
          textButton: 'Pay Now',
          ontab: () {
            showAdaptiveDialog(
              context: context,
              builder: (_) {
                return Dialog(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 60, vertical: 25),
                    height: 400.h,
                    width: 340.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: kPrimaryColor,
                          child: SvgPicture.asset(
                            'assets/check_out_assets/check_icon.svg',
                          ),
                        ),
                        SizedBox(height: 25.h),
                        Text('Success !', style: Styles.stylePoppins30),
                        Text(
                          'Your payment was successful.A receipt for this purchase has been sent to your email.',
                          maxLines: 4,
                          style: Styles.styleRoboto14.copyWith(
                            color: kGreyColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 50.h),

                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: ActionButton(buttonText: 'Go Back'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          totalPrice: context.read<CartCubit>().totalPrice(),
        ),
      ),
    );
  }
}
