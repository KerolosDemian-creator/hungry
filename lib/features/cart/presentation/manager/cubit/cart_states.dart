class CartStates {}

class CartInitailState extends CartStates {}

class CartUpdatedState extends CartStates {
  final int number;

  CartUpdatedState({required this.number});
}
