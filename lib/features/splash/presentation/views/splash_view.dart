import 'package:flutter/material.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/splash/presentation/views/widgets/splash_body.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: kPrimaryColor, body: SplashBody());
  }
}
