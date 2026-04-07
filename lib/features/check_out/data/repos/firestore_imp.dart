import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hungry/core/models/product_model/product.dart';
import 'package:hungry/features/check_out/data/repos/firestore_repo.dart';

class FirestoreImp implements FirestoreRepo {
  @override
  Future<void> sendDataToFireStore(
    String id,
    List<ProductModel> cartList,
  ) async {
    final batch = FirebaseFirestore.instance.batch();
    final cartRef = FirebaseFirestore.instance
        .collection('orders')
        .doc(id)
        .collection('items');
    for (ProductModel product in cartList) {
      final docRef = cartRef.doc(product.id.toString());
      batch.set(docRef, product.toJson());
    }
    await batch.commit();
  }
}
