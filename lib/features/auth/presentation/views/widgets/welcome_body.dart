import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/views/login_view.dart';
import 'package:hungry/features/auth/presentation/views/sign_up_view.dart';
import 'package:hungry/features/auth/presentation/views/widgets/auth_button.dart';

class WelcomeBody extends StatelessWidget {
  const WelcomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(height: 200.h),
          Assets.hungryImg,
          SizedBox(height: 75.h),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginView()),
              );
            },
            child: AuthButton(buttonText: 'Login'),
          ),
          SizedBox(height: 25.h),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SignUpView()),
              );
            },
            child: AuthButton(buttonText: 'SignUp'),
          ),
        ],
      ),
    );
  }
}
