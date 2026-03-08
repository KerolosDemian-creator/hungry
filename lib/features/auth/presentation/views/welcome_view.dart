import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/auth/presentation/views/widgets/welcome_body.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: kPrimaryColor, body: WelcomeBody());
  }
}
