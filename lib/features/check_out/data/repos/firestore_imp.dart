import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hungry/core/models/product_model/product.dart';
import 'package:hungry/features/check_out/data/repos/firestore_repo.dart';

class FirestoreImp implements FirestoreRepo {
  @override
  Future<void> sendDataToFireStore({
    required String email,
    required List<ProductModel> cartList,
    required double totalPrice,
  }) async {
    final ordersRef = FirebaseFirestore.instance.collection('orders');

    await ordersRef.add({
      'userEmail': email,
      'totalPrice': totalPrice,
      'date': Timestamp.now(),
      'items': cartList.map((item) => item.toJson()).toList(),
    });
  }
}
