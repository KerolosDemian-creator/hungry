import 'package:hungry/core/models/product_model/product.dart';

abstract class GetAllProductsStates {}

class GetAllProductsInitialState extends GetAllProductsStates {}

class GetAllProductsLoadingState extends GetAllProductsStates {}

class GetAllProductsFailureState extends GetAllProductsStates {
  final String errMessage;

  GetAllProductsFailureState({required this.errMessage});
}

class GetAllProductsSuccessState extends GetAllProductsStates {
  final List<ProductModel> products;

  GetAllProductsSuccessState({required this.products});
}
