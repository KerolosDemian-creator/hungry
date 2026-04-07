import 'package:hungry/core/models/product_model/product.dart';

abstract class FirestoreRepo {
  Future<void> sendDataToFireStore(String id, List<ProductModel> cartList);
}
