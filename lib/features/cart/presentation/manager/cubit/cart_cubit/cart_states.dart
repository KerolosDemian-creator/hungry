import 'package:hungry/core/models/product_model/product.dart';

abstract class CartStates {}

class CartInitialState extends CartStates {}

class CartUpdatedState extends CartStates {
  final List<ProductModel> cartList;

  CartUpdatedState({required this.cartList});
}
