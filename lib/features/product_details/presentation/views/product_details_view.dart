import 'package:flutter/material.dart';
import 'package:hungry/core/utils/custom_app_bar/custom_app_bar.dart';
import 'package:hungry/features/product_details/presentation/views/widgets/product_datails_body.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ProductDatailsBody(),
      appBar: CustomAppBar(),
    );
  }
}
