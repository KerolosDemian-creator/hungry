import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_cubit.dart';
import 'package:hungry/features/auth/presentation/manager/auth/auth_state.dart';
import 'package:hungry/features/auth/presentation/views/widgets/auth_button.dart';
import 'package:hungry/features/auth/presentation/views/widgets/form_field.dart';
import 'package:hungry/features/home/presentation/views/home_view.dart';

class LoginBody extends StatelessWidget {
  LoginBody({super.key});
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) {
                return HomeView();
              },
            ),
          );
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errMessage)));
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return Center(child: CircularProgressIndicator());
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: 150.h),
                Assets.hungryImg,
                SizedBox(height: 75.h),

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

                SizedBox(height: 32.h),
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
                InkWell(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      context.read<AuthCubit>().signIn(
                        password: passwordController.text,
                        email: emailController.text.trim(),
                      );
                    }
                  },
                  child: AuthButton(buttonText: 'Login'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
