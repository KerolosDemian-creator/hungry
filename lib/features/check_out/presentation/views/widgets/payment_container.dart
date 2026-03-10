import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/payment_method/payment_cubit.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/payment_method/payment_states.dart';

class PaymentContainer extends StatelessWidget {
  const PaymentContainer({
    super.key,
    required this.containerColor,

    required this.leadingImage,
    required this.radioValue,
    required this.detailsColumn,
  });
  final Color containerColor;
  final Image leadingImage;
  final String radioValue;
  final Widget detailsColumn;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentCubit, PaymentStates>(
      builder: (context, state) {
        String selecdedMethod = 'Cash';
        if (state is PaymentUpDatedState) {
          selecdedMethod = state.paymentMethod;
        }
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          height: 80.h,
          decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(height: 50.h, child: leadingImage),
                  SizedBox(width: 20.w),
                  detailsColumn,
                ],
              ),
              Radio<String>(
                value: radioValue,
                groupValue: selecdedMethod,
                activeColor: Colors.white,
                onChanged: (value) {
                  context.read<PaymentCubit>().getPaymentMethod(value!);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
