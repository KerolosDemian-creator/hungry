import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/auth/presentation/views/widgets/login_body.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: kPrimaryColor, body: LoginBody());
  }
}
