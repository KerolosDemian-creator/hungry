import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  int quantity;
  final String name;
  final String description;
  final String image;
  final double rating;
  final double price;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.rating,
    required this.price,
    this.quantity = 1,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    image: json['image'],
    rating: double.tryParse(json['rating'].toString())!,
    price: double.tryParse(json['price'].toString())!,
    quantity: json['quantity'] ?? 1,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'image': image,
    'rating': rating,
    'price': price,
    'quantity': quantity,
  };

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    image,
    rating,
    price,
    quantity,
  ];
}
