import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_states.dart';
import 'package:hungry/features/auth/presentation/views/widgets/auth_button.dart';
import 'package:hungry/features/auth/presentation/views/widgets/form_field.dart';
import 'package:hungry/features/home/presentation/views/home_view.dart';
import 'package:hungry/features/root/presentation/views/root_view.dart';

class SignUpBody extends StatelessWidget {
  SignUpBody({super.key});
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthStates>(
      listener: (context, state) {
        if (state is InValidAuthState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.erMessage)));
        }
        if (state is ValidAuthState) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) {
                return BlocProvider.value(
                  value: context.read<AuthCubit>(),
                  child: RootView(),
                );
              },
            ),
          );
        }
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: 150.h),

              Assets.hungryImg,
              SizedBox(height: 75.h),

              Form(
                key: formKey,
                child: Column(
                  children: [
                    AuthFormField(
                      text: 'Name',
                      controller: nameController,
                      formValidator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Name is required";
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),

                    AuthFormField(
                      text: 'Email',
                      controller: emailController,
                      formValidator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Email is required";
                        }
                        if (!value.contains('@gmail.com')) {
                          return "InValid Email";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),

                    AuthFormField(
                      text: 'Password',
                      controller: passwordController,
                      formValidator: (value) {
                        if (value == null || value.isEmpty) {
                          return "password is required";
                        }
                        if (value.length < 6) {
                          return "InValid password";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.h),

                    AuthFormField(
                      text: 'Confirm Password',
                      controller: confirmPasswordController,
                      formValidator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Confirm Password is required';
                        }
                        if (value != passwordController.text) {
                          return 'Confirm Password not match Password';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 32.h),

                    InkWell(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          context.read<AuthCubit>().signUp(
                            nameController.text,
                            emailController.text,
                            passwordController.text,
                            confirmPasswordController.text,
                          );
                        }
                      },
                      child: AuthButton(buttonText: 'Sign Up'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
