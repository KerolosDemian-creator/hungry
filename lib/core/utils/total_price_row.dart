import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/action_button.dart';
import 'package:hungry/core/utils/assets.dart';

class TotalPriceRow extends StatelessWidget {
  const TotalPriceRow({
    super.key,
    required this.textButton,
    required this.ontab,
    required this.totalPrice,
  });
  final String textButton;
  final double totalPrice;
  final GestureTapCallback? ontab;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        width: double.infinity,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Total',
                  style: Styles.styleRoboto18.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                // SizedBox(height: 5.h),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '\$',
                        style: Styles.styleReemKufiInk32.copyWith(
                          color: kPrimaryColor,
                        ),
                      ),
                      TextSpan(
                        text: totalPrice.toStringAsFixed(2),
                        style: Styles.styleReemKufiInk32.copyWith(
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: GestureDetector(
                onTap: ontab,
                child: ActionButton(buttonText: textButton),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
