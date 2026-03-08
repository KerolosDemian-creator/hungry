import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';

class HomeGridView extends StatelessWidget {
  const HomeGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: .77,
          crossAxisSpacing: .9,
          mainAxisSpacing: .9,
        ),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  SizedBox(height: 12.h),
                  Image.asset('assets/home_assets/card_burger_img.png'),
                  SizedBox(height: 12.h),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      'Cheeseburger',
                      style: Styles.styleRoboto16.copyWith(
                        color: Color(0xff3C2F2F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
