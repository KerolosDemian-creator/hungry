import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/core/models/product_model/product.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_states.dart';

class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitialState());
  final List<ProductModel> cartList = [];

  void removeItemFromCartList(int id) {
    cartList.removeWhere((item) => item.id == id);
    updateCartList();
  }

  void clearCart() {
    cartList.clear();
    updateCartList();
  }

  void addItemToCartList(ProductModel cartItem) {
    cartList.add(cartItem);
    updateCartList();
  }

  void updateCartList() {
    emit(CartUpdatedState(cartList: cartList));
  }

  void toggleFavItem(ProductModel product) {
    if (cartList.any((item) => item.id == product.id)) {
      cartList.removeWhere((item) => item.id == product.id);
    } else {
      cartList.add(product);
    }

    emit(CartUpdatedState(cartList: List.from(cartList)));
  }

  void increaseQuantity(int id) {
    final index = cartList.indexWhere((item) => item.id == id);
    cartList[index].quantity++;
    updateCartList();
  }

  void decreaseQuantity(int id) {
    final index = cartList.indexWhere((item) => item.id == id);
    if (cartList[index].quantity > 1) {
      cartList[index].quantity--;
      updateCartList();
    } else {
      removeItemFromCartList(id);
      updateCartList();
    }
  }

  double totalPrice() {
    double total = 0;
    for (ProductModel item in cartList) {
      total += item.price * item.quantity;
    }
    return total;
  }
}
