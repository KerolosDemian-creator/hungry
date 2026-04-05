import 'package:hungry/features/cart/data/model/cart_item_model.dart';

abstract class CartStates {}

class CartInitialState extends CartStates {}

class CartUpdatedState extends CartStates {
  final List<CartItemModel> cartList;

  CartUpdatedState({required this.cartList});
}
