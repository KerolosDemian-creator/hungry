import 'package:hungry/core/models/product_model/product.dart';

abstract class FirestoreRepo {
  Future<void> sendDataToFireStore({
    required String email,
    required List<ProductModel> cartList,
    required double totalPrice,
  });
}
