import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/core/utils/form_field.dart';
import 'package:hungry/core/utils/payment_container.dart';

class ProfileBody extends StatelessWidget {
  ProfileBody({super.key});
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: 25.h),
              Container(
                padding: EdgeInsets.all(2),
                width: 126.w,
                height: 126.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/profile_img.png',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 35.h),
              AuthFormField(
                text: 'Name',
                controller: nameController,
                formValidator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Name is required';
                  }
                  return null;
                },
              ),
              SizedBox(height: 25.h),

              AuthFormField(
                text: 'Email',
                controller: emailController,
                formValidator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email is required';
                  }
                  return null;
                },
              ),
              SizedBox(height: 25.h),
              AuthFormField(
                text: 'Password',
                controller: passwordController,
                formValidator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password is required';
                  }
                  return null;
                },
              ),
              SizedBox(height: 25.h),

              Divider(
                color: Colors.white,
                thickness: 1,
                endIndent: 30,
                indent: 30,
              ),
              SizedBox(height: 25.h),

              PaymentContainer(
                leadingImage: Image.asset(
                  'assets/check_out_assets/visa_179457.png',
                ),

                detailsColumn: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Debit card',
                      style: Styles.styleRoboto14.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '3566 **** **** 0505',
                      style: Styles.styleRoboto14.copyWith(
                        fontWeight: FontWeight.w500,
                        color: kGreyColor,
                      ),
                    ),
                  ],
                ),
                containerColor: const Color(0xFF0F34AD),
                radioValue: 'Visa',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
