import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/views/welcome_view.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        (context),
        MaterialPageRoute(builder: (context) => WelcomeView()),
      );
    });
    return Center(
      child: Column(
        children: [
          SizedBox(height: 250.h),
          Assets.hungryImg,
          Spacer(),
          Image.asset('assets/splash_assets/image 1.png'),
        ],
      ),
    );
  }
}
