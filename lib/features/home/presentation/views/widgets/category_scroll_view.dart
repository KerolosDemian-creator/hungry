import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/home/presentation/views/widgets/category_item.dart';

class CategoryScrollView extends StatelessWidget {
  const CategoryScrollView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          
          CategoryItem(
            text: 'All',
            containerColor: kPrimaryColor,
            textColor: const Color(0xffF5F5F5),
          ),
          SizedBox(width: 15.w),
          CategoryItem(
            text: 'Combos',
            containerColor: const Color(0xffF3F4F6),
            textColor: const Color(0xff6A6A6A),
          ),
          SizedBox(width: 15.w),
          CategoryItem(
            text: 'Sliders',
            containerColor: const Color(0xffF3F4F6),
            textColor: const Color(0xff6A6A6A),
          ),
          SizedBox(width: 15.w),
          CategoryItem(
            text: 'Classic',
            containerColor: const Color(0xffF3F4F6),
            textColor: const Color(0xff6A6A6A),
          ),
        ],
      ),
    );
  }
}
