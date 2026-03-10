import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/action_button.dart';
import 'package:hungry/core/utils/assets.dart';

class TotalPriceRow extends StatelessWidget {
  const TotalPriceRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, left: 15, right: 15, bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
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
                      text: '18.19',
                      style: Styles.styleReemKufiInk32.copyWith(
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          ActionButton(buttonText: 'Add To Cart'),
        ],
      ),
    );
  }
}
