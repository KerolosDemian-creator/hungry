import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/auth/presentation/views/widgets/sign_up_body.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SignUpBody(),
    );
  }
}
