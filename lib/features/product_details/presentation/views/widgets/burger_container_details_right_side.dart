import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';

import 'package:hungry/features/product_details/presentation/views/widgets/custom_slider.dart';

class BurgerContainerDetailsRightSide extends StatelessWidget {
  const BurgerContainerDetailsRightSide({super.key});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: TextStyle(height: 1.6),
                children: [
                  TextSpan(
                    text: 'Customize',
                    style: Styles.styleRoboto16.copyWith(
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: ' Your Burger to Your Tastes. Ultimate Experience',
                    style: Styles.styleRoboto14.copyWith(color: Colors.black),
                  ),
                ],
              ),
            ),
            Text(
              'Spice',
              style: Styles.styleRoboto14.copyWith(
                fontWeight: FontWeight.w500,
                color: kBrownColor,
              ),
            ),
            CustomSlider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('🥶'), Text('🌶️')],
            ),
          ],
        ),
      ),
    );
  }
}
