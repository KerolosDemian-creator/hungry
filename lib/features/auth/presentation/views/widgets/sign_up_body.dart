import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_state.dart';
import 'package:hungry/features/auth/presentation/views/widgets/auth_button.dart';
import 'package:hungry/features/auth/presentation/views/widgets/form_field.dart';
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
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
        if (state is AuthSuccess) {
          print("SUCCESS 🔥");

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => RootView(), // ✅
            ),
          );
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return Center(child: CircularProgressIndicator());
        }
        return SingleChildScrollView(
          child: Padding(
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
                          if (!value.contains('@') || !value.contains('.')) {
                            return "Invalid Email";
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
                          print("Tapped");

                          if (formKey.currentState!.validate()) {
                            context.read<AuthCubit>().signUp(
                              name: nameController.text,
                              email: emailController.text.trim(),
                              password: passwordController.text,
                              confirmPassword: confirmPasswordController.text,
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
          ),
        );
      },
    );
  }
}
