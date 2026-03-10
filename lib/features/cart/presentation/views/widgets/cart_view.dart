import 'package:flutter/material.dart';
import 'package:hungry/core/utils/custom_app_bar/custom_app_bar.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_body.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: CartBody(),
      resizeToAvoidBottomInset: false,
    );
  }
}
