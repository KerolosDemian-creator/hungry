import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/cart/presentation/manager/cubit/cart_states.dart';

class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitailState());

  void cartIncrement(int number) {
    emit(CartUpdatedState(number: number + 1));
  }

  void cartDecrement(int number) {
    if (number > 0) {
      emit(CartUpdatedState(number: number - 1));
    }
  }
}
