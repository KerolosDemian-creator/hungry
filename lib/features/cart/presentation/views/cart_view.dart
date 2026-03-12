import 'package:flutter/material.dart';
import 'package:hungry/core/utils/assets.dart';
import 'package:hungry/features/cart/presentation/views/widgets/cart_body.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Text('My Cart', style: Styles.stylePoppins25),
        centerTitle: true,
      ),
      body: CartBody(),
      resizeToAvoidBottomInset: false,
    );
  }
}
