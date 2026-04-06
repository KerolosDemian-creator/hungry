import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/models/product_model/product.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_cubit.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.productName,
    required this.productImage,
    required this.productRating,
    required this.productPrice,
    required this.id,
  });
  final String productName;
  final String productImage;
  final double productRating;
  final int id;
  final double productPrice;

  @override
  Widget build(BuildContext context) {
    final isFav = context.watch<CartCubit>().cartList.any(
      (item) => item.id == id,
    );
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(horizontal: 1),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(height: 6.h),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
              IconButton(
                onPressed: () {
                  context.read<CartCubit>().toggleFavItem(
                    ProductModel(
                      id: id,
                      name: productName,
                      description: '',
                      image: productImage,
                      rating: productRating,
                      price: productPrice,
                      quantity: 1,
                    ),
                  );
                },
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Color(0xff6A6A6A),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
