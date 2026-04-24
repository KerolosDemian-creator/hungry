import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/action_button.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/core/utils/custom_app_bar/custom_app_bar.dart';
import 'package:hungry/core/utils/total_price_row.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_state.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/firestore_cubit/firestore_cubit.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/firestore_cubit/firestore_states.dart';
import 'package:hungry/features/check_out/presentation/views/widgets/check_out_body.dart';

class CheckOutView extends StatelessWidget {
  const CheckOutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: CheckOutBody(),
      bottomNavigationBar: BlocConsumer<FirestoreCubit, FirestoreStates>(
        listener: (context, state) {
          if (state is FirestoreSuccessState) {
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
                          'Your payment was successful',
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
          }

          if (state is FirestoreFailureState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errMessage)));
          }
        },

        builder: (context, state) {
          return SafeArea(
            child: TotalPriceRow(
              textButton: state is FirestoreLoadingState
                  ? 'Loading...'
                  : 'Pay Now',
              ontab: state is FirestoreLoadingState
                  ? () {}
                  : () {
                      final authState = context.read<AuthCubit>().state;

                      if (authState is AuthSuccess) {
                        context.read<FirestoreCubit>().sendDataToFireStore(
                          email: authState.user.email,
                          cartList: context.read<CartCubit>().cartList,
                          totalPrice: context.read<CartCubit>().totalPrice(),
                        );

                        context.read<CartCubit>().clearCart();
                      }
                    },
              totalPrice: context.read<CartCubit>().totalPrice(),
            ),
          );
        },
      ),
    );
  }
}
