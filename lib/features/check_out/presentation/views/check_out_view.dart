import 'package:flutter/material.dart';
import 'package:hungry/core/utils/custom_app_bar/custom_app_bar.dart';
import 'package:hungry/core/utils/total_price_row.dart';
import 'package:hungry/features/check_out/presentation/views/widgets/check_out_body.dart';

class CheckOutView extends StatelessWidget {
  const CheckOutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: CheckOutBody(),
      bottomNavigationBar: SafeArea(
        child: TotalPriceRow(textButton: 'Pay Now', ontab: () {}),
      ),
    );
  }
}
