import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';

class CartProductItemLeftSide extends StatelessWidget {
  const CartProductItemLeftSide({
    super.key,
    required this.image,
    required this.name,
  });
  final String image;
  final String name;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 90.h,
          width: 110.w,
          child: Image.network(image, fit: BoxFit.fill),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: SizedBox(
            width: 140.w,
            child: Text(
              name,
              style: Styles.styleRoboto16,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        // Padding(
        //   padding: const EdgeInsets.only(left: 12),
        //   child: Text(
        //     'Veggie Burger',
        //     style: Styles.styleRoboto16.copyWith(fontWeight: FontWeight.w400),
        //   ),
        // ),
      ],
    );
  }
}
