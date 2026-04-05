import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/cart/data/model/cart_item_model.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_cubit/cart_states.dart';

class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitialState());
  final List<CartItemModel> cartList = [];

  void removeItemFromCartList(int id) {
    cartList.removeWhere((item) => item.id == id);
    updateCartList();
  }

  void addItemToCartList(CartItemModel cartItem) {
    cartList.add(cartItem);
    updateCartList();
  }

  void updateCartList() {
    emit(CartUpdatedState(cartList: cartList));
  }

  void toggleFavItem(CartItemModel product) {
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
}
