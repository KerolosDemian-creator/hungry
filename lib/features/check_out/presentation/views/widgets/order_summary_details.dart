import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';

class OrderSummaryDetails extends StatelessWidget {
  const OrderSummaryDetails({
    super.key,
    required this.orderOptionTitle,
    required this.orderPrice,
    required this.orderSummaryDetailsStyle,
    required this.orderPricesStyle,
  });
  final String orderOptionTitle;
  final String orderPrice;
  final TextStyle? orderSummaryDetailsStyle;
  final TextStyle? orderPricesStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          orderOptionTitle,
          style:
              orderSummaryDetailsStyle ??
              Styles.styleRoboto18.copyWith(
                fontWeight: FontWeight.w400,
                color: kGreyColor,
              ),
        ),
        Text(orderPrice, style: orderPricesStyle ?? Styles.styleReemKufiInk18),
      ],
    );
  }
}
