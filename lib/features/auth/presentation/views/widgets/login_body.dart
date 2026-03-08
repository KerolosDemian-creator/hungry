import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/views/widgets/auth_button.dart';
import 'package:hungry/features/auth/presentation/views/widgets/form_field.dart';

class LoginBody extends StatelessWidget {
  LoginBody({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(height: 150.h),
          Assets.hungryImg,
          SizedBox(height: 75.h),

          AuthFormField(
            text: 'Email',
            controller: emailController,
            formValidator: (String? p1) {},
          ),

          SizedBox(height: 32.h),
          AuthFormField(
            text: 'Password',
            controller: passwordController,
            formValidator: (String? p1) {},
          ),
          SizedBox(height: 25.h),
          AuthButton(buttonText: 'Login'),
        ],
      ),
    );
  }
}
