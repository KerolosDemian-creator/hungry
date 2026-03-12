import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.productName,
    required this.productImage,
    required this.productRating,
  });
  final String productName;
  final String productImage;
  final double productRating;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h),
            Center(
              child: SizedBox(
                height: 120.h,
                width: 120.w,
                child: Image.network(productImage, fit: BoxFit.contain),
              ),
            ),
            Text(
              productName,
              style: Styles.styleRoboto16.copyWith(color: Color(0xff3C2F2F)),
              maxLines: 2,
            ),
            Row(
              children: [
                Icon(Icons.star, color: Color(0xffFF9633)),
                SizedBox(width: 4.w),
                Text(
                  '$productRating',
                  style: Styles.styleRoboto16.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
