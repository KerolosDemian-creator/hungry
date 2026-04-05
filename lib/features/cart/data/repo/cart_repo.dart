abstract class CartRepo {
  Future<void> addOrder({
    required String name,
    required String imageUrl,
    required double price,
    required int quantity,
  });
}
