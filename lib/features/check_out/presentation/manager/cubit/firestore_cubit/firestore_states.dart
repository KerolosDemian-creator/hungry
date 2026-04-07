import 'package:hungry/core/models/product_model/product.dart';

class FirestoreStates {}

class FirestoreInitialState extends FirestoreStates {}

class FirestoreLoadingState extends FirestoreStates {}

class FirestoreSuccessState extends FirestoreStates {
  final List<ProductModel> cartList;
  FirestoreSuccessState({required this.cartList});
}

class FirestoreFailureState extends FirestoreStates {
  final String errMessage;

  FirestoreFailureState(this.errMessage);
}
