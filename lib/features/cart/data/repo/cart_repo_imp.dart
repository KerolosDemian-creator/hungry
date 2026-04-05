import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hungry/features/cart/data/repo/cart_repo.dart';

class CartRepoImp implements CartRepo {
  final _firestore = FirebaseFirestore.instance;
  @override
  Future<void> addOrder({
    required String name,
    required String imageUrl,
    required double price,
    required int quantity,
    required,
  }) async {
    await _firestore.collection('orders').add({
      'name': name,
      'imageUrl': imageUrl,
      'price': price,
      'quantity': quantity,
      'createdAt': Timestamp.now(),
    });
  }
}
